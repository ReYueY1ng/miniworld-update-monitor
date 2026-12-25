#!/usr/bin/env python3
"""MiniWorld 官方更新监控（游戏本体 / pkg / hotfix / 配置）。

只读取更新清单与接口元数据（全部在内存中处理），不下载、不落盘游戏本体与 pkg。
状态文件只保存版本号、哈希和已签名请求等小型元数据。
"""
from __future__ import annotations

import argparse
import base64
import concurrent.futures
import hashlib
import io
import json
import os
import re
import ssl
import struct
import subprocess
import sys
import time
import urllib.parse
import urllib.request
import zipfile
import zlib
from datetime import datetime, timedelta, timezone
from pathlib import Path

UA = "MiniWorldUpdateMonitor/1.0"
CTX = ssl.create_default_context()

DEFAULTS = {
    "apiid": 110,
    "loadresget64": "http://operate.mini1.cn/loadset/loadresget64.php?apiid=110",
    "updatever": "http://operate.mini1.cn/loadset/updatever.php?apiid=110",
    "version_json": "https://mnweb.mini1.cn/game/version.json",
    "versions_dir": str(Path.home() / "mini" / "mn-data" / "versions"),
    "mnclient_session": str(Path.home() / "mini" / "MNClient" / "session.json"),
    "mnclient_http": "https://shequ.mini1.cn:8081/",
    "game_host": "instabox-app-testing",
    "game_dir": "/data/home/.wine/drive_c/users/user/AppData/Roaming/miniworldgameguan110",
    "data_dir": "/data/home/.wine/drive_c/users/user/AppData/Roaming/miniworddata110",
    "state_file": str(Path(__file__).resolve().parent / "state.local.json"),
    "download_dir": str(Path(__file__).resolve().parent / "downloads"),
    "timeout": 20,
}

PKG_TYPES = ("common_res", "core_res", "dx_res", "game_script", "game_script32")
IGNORED_CONFIG_KEYS = {"_speed_zip_", "configIndex", "version2", "version2_sec"}
VOLATILE_DOWNLOAD_KEYS = {"_speed_zip_", "configIndex"}
CONFIG_EXTS = (".lua", ".zip", ".gz", ".bin")


def http_get(url: str, timeout: int = 20, retries: int = 2) -> bytes:
    last = None
    for _ in range(retries + 1):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=timeout, context=CTX) as r:
                return r.read()
        except Exception as e:  # noqa: BLE001
            last = e
            time.sleep(0.4)
    raise RuntimeError(f"GET 失败 {url}: {last}")


def http_get_text(url: str, timeout: int = 20) -> str:
    return http_get(url, timeout=timeout).decode("utf-8", "replace")


def http_head_size(url: str, timeout: int = 10):
    try:
        req = urllib.request.Request(url, method="HEAD", headers={"User-Agent": UA})
        with urllib.request.urlopen(req, timeout=timeout, context=CTX) as r:
            n = r.headers.get("Content-Length")
            return int(n) if n and n.isdigit() else None
    except Exception:  # noqa: BLE001
        return None


def download_to(url: str, dest: Path, expected_md5: str | None = None, timeout: int = 30) -> dict:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.is_file() and dest.stat().st_size > 0:
        h = hashlib.md5()
        with open(dest, "rb") as f:
            for chunk in iter(lambda: f.read(1024 * 1024), b""):
                h.update(chunk)
        digest = h.hexdigest()
        if not expected_md5 or digest.startswith(expected_md5):
            return {"status": "cached", "size": dest.stat().st_size, "md5": digest}
    part = dest.with_name(dest.name + ".part")
    h = hashlib.md5()
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    try:
        with urllib.request.urlopen(req, timeout=timeout, context=CTX) as r, open(part, "wb") as f:
            while True:
                chunk = r.read(256 * 1024)
                if not chunk:
                    break
                f.write(chunk)
                h.update(chunk)
        digest = h.hexdigest()
        if expected_md5 and not digest.startswith(expected_md5):
            raise RuntimeError(f"md5 不匹配: 期望 {expected_md5}, 实际 {digest}")
        part.replace(dest)
        return {"status": "downloaded", "size": dest.stat().st_size, "md5": digest}
    finally:
        if part.exists():
            try:
                part.unlink()
            except OSError:
                pass


def config_ext(data: bytes) -> str:
    if data[:4] == b"PK\x03\x04":
        return ".zip"
    if data[:2] == b"\x1f\x8b":
        return ".gz"
    if b"\x00" in data[:4096]:
        return ".bin"
    return ".lua"


def parse_config_index(text: str) -> dict:
    entries = {}
    for m in re.finditer(
        r"(?:\[['\"]([^'\"]+)['\"]\]|([A-Za-z_][A-Za-z0-9_]*))\s*=\s*['\"]([0-9a-f]{16})['\"]",
        text,
    ):
        entries[m.group(1) or m.group(2)] = m.group(3)
    return entries


def pick_version2_name(config_index: dict, client_version: str) -> str | None:
    m = re.match(r"^(\d+)\.(\d+)", client_version or "")
    if not m:
        return None
    exact = f"version2_{m.group(1)}.{m.group(2)}"
    if exact in config_index:
        return exact
    cur = (int(m.group(1)), int(m.group(2)), 0)
    parsed = {}
    for key in config_index:
        km = re.match(r"^version2_(\d+)\.(\d+)$", key)
        if km:
            parsed[key] = (int(km.group(1)), int(km.group(2)), 0)
    if not parsed:
        return None
    min_key, min_ver = min(parsed.items(), key=lambda x: x[1])
    max_key, max_ver = max(parsed.items(), key=lambda x: x[1])
    if max_ver <= cur:
        return max_key
    if cur <= min_ver:
        return min_key
    return None


def download_named_configs(items: list, subdir: str, cdn: str, download_dir: Path, timeout: int) -> dict:
    if not cdn:
        raise RuntimeError("缺少 cdn")
    ddir = download_dir / subdir

    def work(item):
        name, md5 = item
        safe = re.sub(r"[^A-Za-z0-9._-]", "_", name)
        try:
            for ext in CONFIG_EXTS:
                cand = ddir / (safe + ext)
                if cand.is_file() and cand.stat().st_size > 0 and md5_file(cand).startswith(md5):
                    return name, {
                        "md5": md5,
                        "path": str(cand.relative_to(download_dir)),
                        "size": cand.stat().st_size,
                        "status": "cached",
                    }
            data = http_get(f"{cdn}/{md5}", timeout=timeout)
            digest = hashlib.md5(data).hexdigest()
            if not digest.startswith(md5):
                raise RuntimeError(f"md5 不匹配: 期望 {md5}, 实际 {digest}")
            dest = ddir / (safe + config_ext(data))
            ddir.mkdir(parents=True, exist_ok=True)
            for ext in CONFIG_EXTS:
                old = ddir / (safe + ext)
                if old.is_file() and old != dest:
                    old.unlink()
            dest.write_bytes(data)
            return name, {
                "md5": md5,
                "path": str(dest.relative_to(download_dir)),
                "size": len(data),
                "status": "downloaded",
            }
        except Exception as e:  # noqa: BLE001
            return name, {"md5": md5, "status": "failed", "error": str(e)}

    results = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as pool:
        for name, res in pool.map(work, sorted(items)):
            results[name] = res
    counts = {"downloaded": 0, "cached": 0, "failed": 0}
    total_bytes = 0
    for res in results.values():
        counts[res["status"]] += 1
    persisted = {
        name: res
        for name, res in results.items()
        if res["status"] != "failed" and name not in VOLATILE_DOWNLOAD_KEYS
    }
    for res in persisted.values():
        total_bytes += res.get("size") or 0
    index = {
        "cdn": cdn,
        "subdir": subdir,
        "file_count": len(persisted),
        "unique_md5": len({res["md5"] for res in persisted.values()}),
        "total_bytes": total_bytes,
        "files": {
            name: {"md5": r["md5"], "path": r["path"], "size": r.get("size")}
            for name, r in persisted.items()
        },
    }
    ddir.mkdir(parents=True, exist_ok=True)
    (ddir / "index.json").write_text(json.dumps(index, ensure_ascii=False, indent=2))
    out = dict(index)
    out["counts"] = counts
    out["downloaded_file_count"] = len([r for r in results.values() if r["status"] != "failed"])
    return out


def download_version_patch(download_dir: Path, entries: list[dict], timeout: int) -> list[dict]:
    out = []
    for entry in entries:
        fn = entry.get("fn")
        base = download_dir / "hotfix" / "version_patch" / str(fn)
        item = {"fn": fn, "url": entry.get("url"), "files": []}
        try:
            idx = download_to(entry["url"] + fn, base / "index.json", expected_md5=fn, timeout=timeout)
            item["index"] = idx
            idx_json = json.loads((base / "index.json").read_text())
            for f in idx_json.get("data") or []:
                m = f.get("m")
                if not m:
                    continue
                res = download_to(entry["url"] + m, base / m, expected_md5=m, timeout=timeout)
                item["files"].append({"d": f.get("d"), "m": m, "s": f.get("s"), **res})
        except Exception as e:  # noqa: BLE001
            item["error"] = str(e)
        out.append(item)
    return out


def md5_file(path: Path) -> str:
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def md5_str(s: str) -> str:
    return hashlib.md5(s.encode()).hexdigest()


def parse_lua_table(text: str) -> dict:
    """解析 {"k"="v", ...} / {["k"]="v"} 形式（get_cf_info 返回 Lua 表）。"""
    out: dict[str, str] = {}
    pat = re.compile(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*("(?:[^"\\]|\\.)*"|[^,}\]]+)')
    for m in pat.finditer(text):
        k = json.loads('"' + m.group(1) + '"')
        raw = m.group(2).strip()
        if raw.startswith('"'):
            try:
                v = json.loads(raw)
            except Exception:  # noqa: BLE001
                v = raw.strip('"')
        else:
            v = raw
        out[k] = v
    return out


def semver_key(name: str):
    return tuple(int(x) for x in re.findall(r"\d+", name))


def _strip_quotes(value) -> str:
    return str(value).strip().strip('"').strip("'")


def _ver_tuple(value) -> tuple:
    try:
        return tuple(int(x) for x in _strip_quotes(value).split("."))
    except Exception:  # noqa: BLE001
        return (0,)


def lua_condition_matches(cond: dict, version: str, apiid) -> bool:
    vl = _strip_quotes(cond.get("ver_list", ""))
    toks = vl.split()
    if "all" not in toks and version not in toks:
        return False
    if cond.get("version_min") and _ver_tuple(version) < _ver_tuple(cond["version_min"]):
        return False
    if cond.get("version_max") and _ver_tuple(version) > _ver_tuple(cond["version_max"]):
        return False
    if cond.get("apiids") and str(apiid) not in [x.strip() for x in _strip_quotes(cond["apiids"]).split(",")]:
        return False
    if cond.get("apiids_no") and str(apiid) in [x.strip() for x in _strip_quotes(cond["apiids_no"]).split(",")]:
        return False
    return True


def parse_version2_entries(text: str) -> list[dict]:
    lines = text.splitlines()
    entries = []
    for i, line in enumerate(lines):
        if not re.match(r"^\s*install(_ai)?\s*=\s*function", line):
            continue
        j = i - 1
        while j >= 0 and not re.match(r"^\s*\{\s*$", lines[j]) and i - j < 40:
            j -= 1
        if j < 0:
            continue
        cond = {"_kind": "install_ai" if "install_ai" in line else "install"}
        for ln in lines[j + 1 : i]:
            m = re.match(r"^\s*([A-Za-z_][\w]*)\s*=\s*(.+?),?\s*$", ln)
            if m:
                cond[m.group(1)] = m.group(2).strip()
        entries.append(cond)
    return entries


def extract_lua_table_block(text: str, name: str) -> str:
    m = re.search(rf"\b{re.escape(name)}\s*=\s*\{{", text)
    if not m:
        return ""
    start = m.end() - 1
    depth = 0
    quote = None
    comment = False
    i = start
    while i < len(text):
        ch = text[i]
        if comment:
            if ch == "\n":
                comment = False
            i += 1
            continue
        if quote:
            if ch == "\\":
                i += 2
                continue
            if ch == quote:
                quote = None
            i += 1
            continue
        if ch == "-" and i + 1 < len(text) and text[i + 1] == "-":
            comment = True
            i += 2
            continue
        if ch in "\"'":
            quote = ch
            i += 1
            continue
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                return text[start : i + 1]
        i += 1
    return text[start:]


def parse_version_patch_entries(text: str) -> list[dict]:
    block = extract_lua_table_block(text, "patch")
    entries = []
    for m in re.finditer(r"\{([^{}]*)\}", block):
        body = re.sub(r"--[^\n]*", "", m.group(1))
        fields = {}
        for km in re.finditer(r"([A-Za-z_][\w]*)\s*=\s*(\"[^\"]*\"|'[^']*'|[^,\s]+)", body):
            fields[km.group(1)] = _strip_quotes(km.group(2))
        if "ver_list" in fields and "fn" in fields:
            entries.append(fields)
    return entries


def decrypt_serverver(data: bytes) -> bytes:
    out = bytearray(data)
    n = len(data)
    seed = n + 4
    key = bytes([(255 ^ (seed >> (8 * i))) & 0xFF for i in range(4)] * 2)
    for b in range((n + 3) // 8):
        for j in range(8):
            i = b * 8 + j
            if i < n:
                out[i] ^= key[j]
    return bytes(out)


def parse_serverver(text: str) -> dict:
    def opt(name: str):
        m = re.search(rf"^{name}\s*=\s*(.+?)\s*$", text, re.M)
        return m.group(1).strip() if m else None

    updates = []
    for m in re.finditer(r"Object\s+FILE\s*\{(.*?)\}", text, re.S):
        block = m.group(1)
        sm = re.search(r"SRC\s*=\s*([^\s]+)", block)
        if not sm:
            continue
        src = sm.group(1)
        cm = re.search(r"CRC32\s*=\s*(\d+)", block)
        updates.append({"src": src, "crc32": int(cm.group(1)) if cm else None})

    latest_target = None
    for u in updates:
        m = re.search(r"minigame(?:64)?-(.+?)-to-(.+?)-patch\.zip", u["src"])
        if m:
            tgt = m.group(2)
            if latest_target is None or semver_key(tgt) > semver_key(latest_target):
                latest_target = tgt

    names = re.findall(r"^\s*NAME\s*=\s*([^\s]+)", text, re.M)
    return {
        "curver": opt("CurVer"),
        "mainfiles_crc32": int(opt("MAINFILESCRC32") or 0) or None,
        "first_patch": opt("FIRST_PATCH_BQ"),
        "first_patch_crc32": int(opt("FIRST_PATCH_BQ_CRC32") or 0) or None,
        "first_patch_ver": opt("FIRST_PATCH_BQ_VER"),
        "patch_count": len(updates),
        "latest_patch_target": latest_target,
        "last_patch": updates[-1] if updates else None,
        "gameprog_names": names,
    }


def parse_md5_records(data: bytes) -> list[dict]:
    recs = []
    for off in range(0, len(data) - 75, 76):
        r = data[off : off + 76]
        if r[32:33] != b"\0" or r[65:66] != b"\0":
            continue
        name = r[:32].decode("ascii", "ignore")
        digest = r[33:65].decode("ascii", "ignore")
        if not re.fullmatch(r"[0-9a-fA-F]{32}", name) or not re.fullmatch(r"[0-9a-fA-F]{32}", digest):
            continue
        recs.append(
            {
                "name": name,
                "md5": digest,
                "kind": chr(r[66]),
                "size": struct.unpack("<I", r[68:72])[0],
            }
        )
    return recs


def manifest_digest(records: list[dict]) -> str:
    blob = "\n".join(f"{r['name']}:{r['md5']}:{r['size']}" for r in sorted(records, key=lambda x: x["name"]))
    return hashlib.sha256(blob.encode()).hexdigest()


def fetch_body(cfg: dict, log) -> dict:
    apiid = cfg["apiid"]
    bases_raw = http_get_text(cfg["loadresget64"].replace("apiid=110", f"apiid={apiid}")).strip()
    bases = [b.strip().rstrip("/") for b in bases_raw.split(",") if b.strip()]
    if not bases:
        raise RuntimeError(f"loadresget64 未返回下载地址: {bases_raw!r}")
    base = bases[0]
    log(f"  下载根: {base}")

    gray = None
    try:
        gray = json.loads(http_get_text(cfg["updatever"].replace("apiid=110", f"apiid={apiid}")))
    except Exception as e:  # noqa: BLE001
        log(f"  updatever 读取失败: {e}")

    rand = str(int(time.time() * 1000) % 10000000)
    zip_bytes = http_get(f"{base}/serverBQ64.zip?version={rand}")
    with zipfile.ZipFile(io.BytesIO(zip_bytes)) as zf:
        dat_name = next((n for n in zf.namelist() if n.endswith("serverver64.dat")), None)
        if not dat_name:
            raise RuntimeError(f"serverBQ64.zip 中没有 serverver64.dat: {zf.namelist()}")
        dat = decrypt_serverver(zf.read(dat_name))
    sv = parse_serverver(dat.decode("gbk", "replace"))

    manifest = None
    try:
        raw = http_get(f"{base}/md5filesdata64.dat?version={rand}")
        crc = zlib.crc32(raw) & 0xFFFFFFFF
        ok = sv["mainfiles_crc32"] is None or crc == sv["mainfiles_crc32"]
        recs = parse_md5_records(raw)
        manifest = {
            "size": len(raw),
            "crc32": crc,
            "crc_ok": ok,
            "count": len(recs),
            "digest": manifest_digest(recs),
            "records": recs,
        }
    except Exception as e:  # noqa: BLE001
        log(f"  md5filesdata64.dat 读取失败: {e}")

    vjson = None
    try:
        vjson = json.loads(http_get_text(cfg["version_json"]))
    except Exception as e:  # noqa: BLE001
        log(f"  version.json 读取失败: {e}")

    return {"bases": bases, "gray": gray, "serverver": sv, "manifest": manifest, "version_json": vjson}


REMOTE_PROBE = r'''
import json, os, re, struct
out = {}
game_dir = "%s"
data_dir = "%s"
cfg = {}
try:
    txt = open(os.path.join(game_dir, "gameconfig.ini"), "rb").read().decode("utf-8", "ignore")
    for line in txt.splitlines():
        if "=" in line:
            k, v = line.split("=", 1)
            cfg[k.strip()] = v.strip()
except Exception as e:
    out["gameconfig_error"] = str(e)
out["gameconfig"] = {k: cfg.get(k) for k in ("CurVer64", "CurVer", "ENABLE_64BIT_GRAY")}

pkgs = {}
try:
    pdir = os.path.join(data_dir, "pkg_assets")
    for fn in sorted(os.listdir(pdir)):
        if not fn.endswith(".pkg"):
            continue
        p = os.path.join(pdir, fn)
        if not os.path.isfile(p):
            continue
        with open(p, "rb") as f:
            head = f.read(4)
        ver = struct.unpack("<I", head)[0] if len(head) == 4 else 0
        pkgs[fn[:-4]] = {"ver": ver, "size": os.path.getsize(p)}
except Exception as e:
    out["pkg_assets_error"] = str(e)
out["pkg_assets"] = pkgs

signed = {}
app_ver = None
try:
    p = os.path.join(game_dir, "GameApp.log")
    with open(p, "rb") as f:
        f.seek(0, 2)
        size = f.tell()
        f.seek(max(0, size - 4 * 1024 * 1024))
        txt = f.read().decode("utf-8", "ignore")
    ms = re.findall(r"https://mwu-api-pre\.mini1\.cn/app_update/check_app_ver\?[^\s\"']+", txt)
    if ms:
        signed["app"] = ms[-1]
    ms = re.findall(r"https://mwu-api-pre\.mini1\.cn/patch/app_update/v2/check\?[^\s\"']+", txt)
    if ms:
        signed["patch"] = ms[-1]
    ms = re.findall(r"[?&]app_ver=(\d+)", txt)
    if ms:
        app_ver = int(ms[-1])
except Exception as e:
    out["log_error"] = str(e)
out["signed_urls"] = signed
out["app_ver"] = app_ver
print(json.dumps(out))
'''


def probe_game_host(cfg: dict, log):
    host = cfg.get("game_host") or ""
    if host.lower() in ("", "off", "none"):
        return None
    script = REMOTE_PROBE % (cfg["game_dir"], cfg["data_dir"])
    try:
        p = subprocess.run(
            ["ssh", "-o", "BatchMode=yes", "-o", "ConnectTimeout=8", host, "python3 -"],
            input=script,
            text=True,
            capture_output=True,
            timeout=45,
        )
        if p.returncode != 0:
            log(f"  远端基线探测失败({host}): {p.stderr.strip()[:160]}")
            return None
        return json.loads(p.stdout.strip().splitlines()[-1])
    except Exception as e:  # noqa: BLE001
        log(f"  远端基线探测失败({host}): {e}")
        return None


def local_baseline(cfg: dict):
    root = Path(cfg["versions_dir"])
    if not root.is_dir():
        return None
    dirs = [p for p in root.iterdir() if p.is_dir() and re.fullmatch(r"\d+(?:\.\d+)+", p.name)]
    if not dirs:
        return None
    latest = max(dirs, key=lambda p: semver_key(p.name))
    launcher = latest / "miniworldLauncher"
    dlls = {}
    if launcher.is_dir():
        for f in sorted(launcher.iterdir()):
            if f.is_file() and not f.name.endswith(".i64"):
                dlls[f.name] = {"size": f.stat().st_size, "md5": md5_file(f)}
    pkgs = {}
    pdir = latest / "pkg_assets"
    if pdir.is_dir():
        for f in sorted(pdir.iterdir()):
            if f.suffix == ".pkg" and f.is_file():
                with open(f, "rb") as fh:
                    head = fh.read(4)
                pkgs[f.stem] = {
                    "ver": struct.unpack("<I", head)[0] if len(head) == 4 else None,
                    "size": f.stat().st_size,
                }
    return {"version": latest.name, "dir": str(latest), "launcher_dlls": dlls, "pkg_assets": pkgs}


def compare_manifest(records: list[dict], gameprog_names: list[str], local_dlls: dict) -> dict:
    local_by_hash = {md5_str(fn): fn for fn in local_dlls}
    name_map = {md5_str(n): n for n in gameprog_names}
    matched, changed, missing = 0, [], []
    for r in records:
        real = name_map.get(r["name"]) or local_by_hash.get(r["name"])
        if not real:
            continue
        if real in local_dlls:
            matched += 1
            loc = local_dlls[real]
            if loc["md5"] != r["md5"] or loc["size"] != r["size"]:
                changed.append(
                    {
                        "file": real,
                        "local_md5": loc["md5"],
                        "remote_md5": r["md5"],
                        "local_size": loc["size"],
                        "remote_size": r["size"],
                    }
                )
        else:
            missing.append(real)
    return {"matched": matched, "changed": changed, "missing_local": missing}


def fetch_hotfix(url: str, timeout: int) -> dict:
    d = json.loads(http_get_text(url, timeout=timeout))
    if d.get("code") != 0:
        raise RuntimeError(f"app_update/v2/check 返回 code={d.get('code')} msg={d.get('msg')}")
    return d.get("data", {}).get("pkg", {})


def fetch_check_app_ver(url: str, timeout: int) -> dict:
    d = json.loads(http_get_text(url, timeout=timeout))
    if d.get("code") != 0:
        raise RuntimeError(f"check_app_ver 返回 code={d.get('code')} msg={d.get('msg')}")
    return d.get("data") or {}


def decode_signed_request(url: str, kind: str) -> dict:
    u = urllib.parse.urlsplit(url)
    q = dict(urllib.parse.parse_qsl(u.query, keep_blank_values=True))
    info = {
        "url": url,
        "app_ver": int(q["app_ver"]) if q.get("app_ver", "").isdigit() else None,
        "uin": q.get("uin"),
        "channel": q.get("channel"),
    }
    if kind == "patch" and q.get("pkgs"):
        try:
            info["pkgs"] = json.loads(base64.b64decode(q["pkgs"]).decode())
        except Exception:  # noqa: BLE001
            info["pkgs"] = None
    return info


def load_session(cfg: dict) -> dict:
    raw = os.environ.get("MNCLIENT_SESSION_JSON")
    if raw:
        return json.loads(raw)
    uin = os.environ.get("MINI_UIN")
    s2 = os.environ.get("MINI_S2")
    s2t = os.environ.get("MINI_S2T")
    if uin and s2 and s2t:
        return {
            "uin": uin,
            "s2": s2,
            "s2t": s2t,
            "device_id": os.environ.get("MINI_DEVICE_ID", "MNClientDefault"),
            "api_id": int(os.environ.get("MINI_API_ID", cfg["apiid"])),
        }
    return json.loads(Path(cfg["mnclient_session"]).expanduser().read_text())


def fetch_config(cfg: dict, timeout: int) -> dict:
    session = load_session(cfg)
    uin = str(session["uin"])
    s2 = session["s2"]
    s2t = session["s2t"]
    device_id = session.get("device_id") or "MNClientDefault"
    now = str(int(time.time()))
    md5 = hashlib.md5((now + s2 + uin).encode()).hexdigest()
    params = {
        "act": "get_cf_info",
        "device_id": device_id,
        "uin": uin,
        "ver": "1.55.0",
        "apiid": str(cfg["apiid"]),
        "lang": "0",
        "country": "CN",
        "time": now,
        "md5": md5,
        "s2t": s2t,
    }
    url = cfg["mnclient_http"].rstrip("/") + "/miniw/php_cmd?" + urllib.parse.urlencode(params)
    raw = http_get_text(url, timeout=timeout).strip()
    if raw.startswith("{"):
        try:
            d = json.loads(raw)
        except Exception:  # noqa: BLE001
            d = parse_lua_table(raw)
    else:
        d = parse_lua_table(raw)
    if isinstance(d, dict) and ("code" in d or "msg" in d) and len(d) <= 4 and "version" not in d:
        raise RuntimeError(f"get_cf_info 返回错误: {d}")
    if not d:
        raise RuntimeError("get_cf_info 返回空结果")
    return {"uin": uin, "device_id": device_id, "map": d}


def load_state(path: Path) -> dict:
    if not path.is_file():
        return {}
    try:
        return json.loads(path.read_text())
    except Exception:  # noqa: BLE001
        return {}


def save_state(path: Path, state: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(state, ensure_ascii=False, indent=2))
    os.chmod(tmp, 0o600)
    tmp.replace(path)


def diff_maps(old: dict, new: dict) -> dict:
    old = old or {}
    added = {k: new[k] for k in new if k not in old}
    removed = {k: old[k] for k in old if k not in new}
    changed = {k: {"old": old[k], "new": new[k]} for k in new if k in old and old[k] != new[k]}
    return {"added": added, "removed": removed, "changed": changed}


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description="MiniWorld 官方更新监控（不保存游戏本体和 pkg）")
    ap.add_argument("--json", action="store_true", help="输出 JSON")
    ap.add_argument("--state", default=DEFAULTS["state_file"], help="状态文件路径")
    ap.add_argument("--no-state", action="store_true", help="不读写状态文件")
    ap.add_argument("--state-public", action="store_true", help="状态中不写入签名 URL、token 与 last_run（可公开提交）")
    ap.add_argument("--baseline", default=None, help="已装基线 JSON（version/app_ver/curver64/launcher_dlls/pkg_assets）")
    ap.add_argument("--download-dir", default=DEFAULTS["download_dir"], help="Lua hotfix 与配置下载目录")
    ap.add_argument("--no-download", action="store_true", help="只监控，不下载 Lua hotfix 与配置文件")
    ap.add_argument("--game-host", default=DEFAULTS["game_host"], help="读取已安装基线的机器（off 关闭）")
    ap.add_argument("--host", default=None, help="ssh 主机覆盖（等同 --game-host）")
    ap.add_argument("--signed-url-app", default=None, help="check_app_ver 完整已签名 URL 覆盖")
    ap.add_argument("--signed-url-patch", default=None, help="app_update/v2/check 完整已签名 URL 覆盖")
    ap.add_argument("--app-ver", type=int, default=None, help="已装客户端 app_ver 覆盖")
    ap.add_argument("--timeout", type=int, default=DEFAULTS["timeout"])
    ap.add_argument("--fail-on-update", action="store_true", help="检测到更新时退出码 2")
    ap.add_argument("-v", "--verbose", action="store_true")
    args = ap.parse_args(argv)

    cfg = dict(DEFAULTS)
    if args.game_host:
        cfg["game_host"] = args.game_host
    if args.host:
        cfg["game_host"] = args.host

    lines: list[str] = []

    def log(msg: str):
        if args.verbose and not args.json:
            lines.append(msg)

    state_path = Path(args.state).expanduser()
    state = {} if args.no_state else load_state(state_path)
    prev = state.get("snapshots", {})
    prev_signed = state.get("signed_urls", {})

    remote_base = probe_game_host(cfg, log)
    local_base = local_baseline(cfg)
    baseline = None
    if args.baseline:
        bp = Path(args.baseline).expanduser()
        if bp.is_file():
            baseline = json.loads(bp.read_text())

    installed = {"sources": []}
    if remote_base:
        installed["sources"].append(f"ssh:{cfg['game_host']}")
    if local_base:
        installed["sources"].append(f"versions:{local_base['version']}")
    if baseline:
        installed["sources"].append(f"baseline:{Path(args.baseline).name}")
    installed["curver64"] = (remote_base or {}).get("gameconfig", {}).get("CurVer64")
    installed["curver"] = (remote_base or {}).get("gameconfig", {}).get("CurVer")
    installed["app_ver"] = args.app_ver if args.app_ver is not None else (remote_base or {}).get("app_ver")
    installed["version"] = (local_base or {}).get("version")
    installed["launcher_dlls"] = (local_base or {}).get("launcher_dlls", {})
    installed["pkg_assets"] = {}
    if local_base:
        installed["pkg_assets"].update(local_base.get("pkg_assets", {}))
    if remote_base:
        for name, meta in (remote_base.get("pkg_assets") or {}).items():
            installed["pkg_assets"][name] = meta
    if baseline:
        for key in ("curver64", "curver", "app_ver", "version"):
            if installed.get(key) is None and baseline.get(key) is not None:
                installed[key] = baseline[key]
        if not installed["launcher_dlls"]:
            installed["launcher_dlls"] = baseline.get("launcher_dlls") or {}
        for name, meta in (baseline.get("pkg_assets") or {}).items():
            installed["pkg_assets"].setdefault(name, meta)

    signed_urls = dict(prev_signed)
    signed_urls.update((remote_base or {}).get("signed_urls") or {})
    if args.signed_url_app:
        signed_urls["app"] = args.signed_url_app
    if args.signed_url_patch:
        signed_urls["patch"] = args.signed_url_patch
    uin = None
    try:
        uin = str(load_session(cfg).get("uin") or "") or None
    except Exception:  # noqa: BLE001
        sess_path = Path(cfg["mnclient_session"]).expanduser()
        if sess_path.is_file():
            try:
                uin = str(json.loads(sess_path.read_text()).get("uin"))
            except Exception:  # noqa: BLE001
                pass
    if not uin and remote_base:
        uin = str((remote_base or {}).get("uin") or "") or None

    result: dict = {
        "checked_at": datetime.now().astimezone().isoformat(timespec="seconds"),
        "installed": {k: v for k, v in installed.items() if k != "launcher_dlls"},
        "errors": {},
        "channels": {},
        "updates": [],
    }
    new_snaps = dict(prev)

    body = {}
    try:
        raw = fetch_body(cfg, log)
        sv = raw["serverver"]
        manifest = raw["manifest"]
        vjson = raw["version_json"] or {}

        installed_curver = installed.get("curver64")
        launcher_changed = bool(installed_curver and sv["curver"] and installed_curver != sv["curver"])
        body_changes = []
        if launcher_changed:
            body_changes.append(f"启动器 CurVer64: 已装 {installed_curver} → 远端 {sv['curver']}")

        cmp_res = None
        if manifest and installed.get("launcher_dlls"):
            cmp_res = compare_manifest(manifest["records"], sv["gameprog_names"], installed["launcher_dlls"])
            if cmp_res["changed"]:
                body_changes.append(f"逐文件清单: {len(cmp_res['changed'])} 个本地文件与远端不一致")

        client_hint_changed = False
        if vjson:
            rver = vjson.get("version")
            rinit = vjson.get("version_init")
            iver = installed.get("app_ver")
            if iver is not None and rinit is not None and str(iver) != str(rinit):
                client_hint_changed = True
                body_changes.append(
                    f"客户端版本提示(version.json): 远端 {rver} ({rinit}) ≠ 已装 app_ver {iver}"
                )
            elif installed.get("version") and rver and installed["version"] != rver:
                client_hint_changed = True
                body_changes.append(f"客户端版本提示(version.json): 远端 {rver} ≠ 本地版本目录 {installed['version']}")

        cold = None
        cold_changed = False
        signed_app = signed_urls.get("app")
        app_ver = installed.get("app_ver")
        if signed_app and app_ver:
            try:
                info_app = decode_signed_request(signed_app, "app")
                if info_app["app_ver"] != int(app_ver):
                    log(f"  check_app_ver 跳过: 签名 URL 的 app_ver={info_app['app_ver']} ≠ 已装 {app_ver}")
                else:
                    cold = fetch_check_app_ver(signed_app, args.timeout)
                    if cold:
                        cold_changed = True
                        body_changes.append("ColdUpdate(check_app_ver) 返回了更新数据")
            except Exception as e:  # noqa: BLE001
                log(f"  check_app_ver: {e}")

        base = raw["bases"][0] if raw.get("bases") else None
        latest_patch = sv.get("last_patch") or {}
        body = {
            "curver64": sv["curver"],
            "patch_count": sv["patch_count"],
            "latest_patch_target": sv["latest_patch_target"],
            "first_patch": sv["first_patch"],
            "bases": raw.get("bases") or [],
            "latest_patch": latest_patch,
            "latest_patch_url": f"{base}/{latest_patch['src']}" if base and latest_patch.get("src") else None,
            "first_patch_url": f"{base}/{sv['first_patch']}" if base and sv.get("first_patch") else None,
            "md5filesdata_url": f"{base}/md5filesdata64.dat" if base else None,
            "version_json_url": cfg["version_json"],
            "manifest_crc32": manifest["crc32"] if manifest else None,
            "manifest_crc_ok": manifest["crc_ok"] if manifest else None,
            "manifest_count": manifest["count"] if manifest else None,
            "manifest_digest": manifest["digest"] if manifest else None,
            "local_compare": cmp_res,
            "client_version": vjson.get("version"),
            "client_version_init": vjson.get("version_init"),
            "cold_update": cold,
            "gray": raw.get("gray"),
            "install_changes": body_changes,
        }
        prev_body = prev.get("body") or {}
        state_diff = {}
        for key in ("curver64", "manifest_digest", "client_version", "client_version_init"):
            if prev_body and prev_body.get(key) != body.get(key):
                state_diff[key] = {"old": prev_body.get(key), "new": body.get(key)}
        body["state_diff"] = state_diff
        body["first_run"] = not bool(prev_body)
        is_update = bool(launcher_changed or client_hint_changed or (cmp_res and cmp_res["changed"]) or cold_changed or state_diff)
        body["status"] = "update" if is_update else "ok"
        if is_update:
            result["updates"].append({"channel": "body", "details": body_changes or [f"与上次记录不同: {list(state_diff)}"]})
        new_snaps["body"] = {k: body[k] for k in ("curver64", "manifest_digest", "client_version", "client_version_init")}
        result["channels"]["body"] = body
    except Exception as e:  # noqa: BLE001
        result["errors"]["body"] = str(e)
        result["channels"]["body"] = {"status": "error", "error": str(e)}

    pkg_baseline = {}
    for name in PKG_TYPES:
        meta = (installed.get("pkg_assets") or {}).get(name)
        if meta and meta.get("ver"):
            entry = dict(meta)
            pm = (installed.get("pkg_assets") or {}).get("patch_" + name)
            if pm and pm.get("ver"):
                entry["patch_ver"] = pm["ver"]
            pkg_baseline[name] = entry
    if not pkg_baseline:
        for name, meta in (prev.get("pkg") or {}).items():
            if meta.get("ver"):
                pkg_baseline[name] = {"ver": meta["ver"], "size": meta.get("size")}
    pkg_vers = {n: m["ver"] for n, m in pkg_baseline.items()}
    app_ver = installed.get("app_ver") or (prev.get("baselines") or {}).get("app_ver")
    patch_url = signed_urls.get("patch")
    pkg_section = {"status": "skipped", "items": {}, "patches": {}}
    skip_reason = None
    if not patch_url:
        skip_reason = "缺少已签名的 app_update/v2/check 请求（自动从游戏机 GameApp.log 采集）"
    elif not app_ver:
        skip_reason = "缺少已装 app_ver"
    elif not pkg_vers:
        skip_reason = "缺少 pkg 基线版本"

    if skip_reason is None:
        info_patch = decode_signed_request(patch_url, "patch")
        mismatches = []
        if info_patch["app_ver"] != int(app_ver):
            mismatches.append(f"app_ver {info_patch['app_ver']} ≠ 已装 {app_ver}")
        req_vers = {p.get("pkg_type"): p.get("pkg_ver") for p in (info_patch.get("pkgs") or [])}
        for name, ver in pkg_vers.items():
            if req_vers.get(name) is not None and int(req_vers[name]) != int(ver):
                mismatches.append(f"{name} pkg_ver {req_vers[name]} ≠ 本地 {ver}")
        if uin and info_patch.get("uin") and str(info_patch["uin"]) != str(uin):
            mismatches.append(f"uin {info_patch['uin']} ≠ 登录会话 {uin}")
        if mismatches:
            skip_reason = "签名请求与本地基线不一致: " + "; ".join(mismatches)

    if skip_reason is not None:
        pkg_section = {"status": "skipped", "reason": skip_reason, "items": {}, "patches": {}}
    else:
        try:
            data = fetch_hotfix(patch_url, args.timeout)
            remote_pkgs = data.get("pkgs") or {}
            pkg_diff = []
            for name, entry in remote_pkgs.items():
                pkg = entry.get("pkg") or {}
                patch = entry.get("patch") or {}
                base = pkg_baseline.get(name) or {}
                pkg_changed = False
                reasons = []
                if pkg.get("file_ver") is not None and base.get("ver") is not None and int(pkg["file_ver"]) != int(base["ver"]):
                    pkg_changed = True
                    reasons.append(f"file_ver {base.get('ver')} → {pkg.get('file_ver')}")
                if pkg.get("file_size") is not None and base.get("size") is not None and int(pkg["file_size"]) != int(base["size"]):
                    pkg_changed = True
                    reasons.append(f"size {base.get('size')} → {pkg.get('file_size')}")
                prev_pkg = (prev.get("pkg") or {}).get(name) or {}
                if prev_pkg.get("md5") and pkg.get("file_md5") and prev_pkg["md5"] != pkg["file_md5"]:
                    pkg_changed = True
                    reasons.append(f"md5 {prev_pkg['md5'][:8]} → {str(pkg.get('file_md5'))[:8]}")
                pkg_section["items"][name] = {
                    "remote": {
                        "ver": pkg.get("file_ver"),
                        "size": pkg.get("file_size"),
                        "md5": pkg.get("file_md5"),
                        "url": pkg.get("file_url"),
                    },
                    "installed": base or None,
                    "changed": pkg_changed,
                    "reasons": reasons,
                }
                if pkg_changed:
                    pkg_diff.append(f"{name}: " + "; ".join(reasons))
                if patch:
                    installed_patch = base.get("patch_ver")
                    patch_changed = installed_patch is None or int(installed_patch) != int(patch.get("file_ver") or -1)
                    prev_patch = (prev.get("pkg_patches") or {}).get(name) or {}
                    if prev_patch.get("ver") and patch.get("file_ver") and int(prev_patch["ver"]) != int(patch["file_ver"]):
                        patch_changed = True
                        patch_reason = f"file_ver {prev_patch['ver']} → {patch['file_ver']}"
                    else:
                        patch_reason = (
                            f"{patch.get('pre_ver')} → {patch.get('file_ver')} "
                            f"({patch.get('file_size')} B, md5 {str(patch.get('file_md5'))[:12]})"
                        )
                    pkg_section["patches"][name] = {
                        "pre_ver": patch.get("pre_ver"),
                        "ver": patch.get("file_ver"),
                        "size": patch.get("file_size"),
                        "md5": patch.get("file_md5"),
                        "url": patch.get("file_url"),
                        "installed_patch_ver": installed_patch,
                        "changed": bool(patch_changed),
                        "reason": patch_reason,
                    }
                    if patch_changed:
                        pkg_diff.append(f"{name} patch: {patch_reason}")
            pkg_section["status"] = "update" if pkg_diff else "ok"
            if pkg_diff:
                result["updates"].append({"channel": "pkg", "details": pkg_diff})
            new_snaps["pkg"] = {
                name: {
                    "ver": (it["remote"] or {}).get("ver"),
                    "size": (it["remote"] or {}).get("size"),
                    "md5": (it["remote"] or {}).get("md5"),
                }
                for name, it in pkg_section["items"].items()
            }
            new_snaps["pkg_patches"] = {
                name: {"ver": p.get("ver"), "pre_ver": p.get("pre_ver"), "size": p.get("size"), "md5": p.get("md5")}
                for name, p in pkg_section["patches"].items()
            }
        except Exception as e:  # noqa: BLE001
            result["errors"]["pkg"] = str(e)
            pkg_section = {"status": "error", "error": str(e), "items": {}, "patches": {}}

    config_section = {"status": "skipped"}
    try:
        cfg_raw = fetch_config(cfg, args.timeout)
        cmap = cfg_raw["map"]
        prev_cfg_all = ((prev.get("config") or {}).get("map")) or {}
        prev_cfg = {k: v for k, v in prev_cfg_all.items() if k not in IGNORED_CONFIG_KEYS}
        cur_cfg = {k: v for k, v in cmap.items() if k not in IGNORED_CONFIG_KEYS}
        diff = diff_maps(prev_cfg, cur_cfg)
        changed_keys = sorted(diff["changed"])
        added_keys = sorted(diff["added"])
        removed_keys = sorted(diff["removed"])
        core = {
            "version": cmap.get("version"),
            "version_sec": cmap.get("version_sec"),
            "configIndex": cmap.get("configIndex"),
            "cdn": cmap.get("cdn"),
            "key_count": len(cmap),
        }
        config_diff = bool(prev_cfg and (changed_keys or added_keys or removed_keys))
        config_section = {
            "status": "update" if config_diff else "ok",
            "first_run": not bool(prev_cfg),
            "key_count": len(cmap),
            "core": core,
            "diff": {
                "changed": {k: diff["changed"][k] for k in changed_keys},
                "added": {k: diff["added"][k] for k in added_keys},
                "removed": {k: diff["removed"][k] for k in removed_keys},
            },
            "map": cmap,
        }
        if prev_cfg and (changed_keys or added_keys or removed_keys):
            result["updates"].append(
                {
                    "channel": "config",
                    "details": [f"{k}: {diff['changed'][k]['old']} → {diff['changed'][k]['new']}" for k in changed_keys]
                    + [f"+{k}" for k in added_keys]
                    + [f"-{k}" for k in removed_keys],
                }
            )
        new_snaps["config"] = {"map": cur_cfg}
    except Exception as e:  # noqa: BLE001
        result["errors"]["config"] = str(e)
        config_section = {"status": "error", "error": str(e)}

    config_index_map = {}
    hotfix_selected = None
    hotfix_section = {"status": "ok", "lua_version2": None, "lua_patch": None}
    try:
        if config_section.get("status") == "error":
            raise RuntimeError(f"配置接口不可用: {config_section.get('error')}")
        cmap = config_section.get("map") or {}
        cdn = (cmap.get("cdn") or "").rstrip("/")
        client_version = installed.get("version") or ""
        prev_hotfix = prev.get("hotfix") or {}
        ci_md5 = cmap.get("configIndex")
        if cdn and ci_md5:
            try:
                ci_text = http_get_text(f"{cdn}/{ci_md5}", timeout=args.timeout)
                config_index_map = parse_config_index(ci_text)
            except Exception as e:  # noqa: BLE001
                log(f"  configIndex 解析失败: {e}")
        v2_candidates = {k: v for k, v in config_index_map.items() if k.startswith("version2_")}
        selected_name = pick_version2_name(config_index_map, client_version)
        if selected_name:
            selected_md5 = config_index_map[selected_name]
            selected_source = "configIndex"
        elif cmap.get("version2"):
            selected_name = "version2"
            selected_md5 = cmap["version2"]
            selected_source = "get_cf_info"
        else:
            selected_name = selected_md5 = selected_source = None
        prev_v2 = prev_hotfix.get("lua_version2") or {}
        v2_changed = bool(
            prev_v2.get("selected_name") and prev_v2.get("md5") and prev_v2.get("md5") != selected_md5
        )
        v2_size = http_head_size(f"{cdn}/{selected_md5}", timeout=min(args.timeout, 10)) if cdn and selected_md5 else None
        summary = None
        if cdn and selected_md5:
            if (
                prev_v2.get("selected_name") == selected_name
                and prev_v2.get("md5") == selected_md5
                and prev_v2.get("summary")
            ):
                summary = prev_v2.get("summary")
            elif client_version:
                try:
                    v2_text = http_get_text(f"{cdn}/{selected_md5}", timeout=args.timeout)
                    entries = parse_version2_entries(v2_text)
                    matched = [e for e in entries if lua_condition_matches(e, client_version, cfg["apiid"])]
                    summary = {
                        "entries": len(entries),
                        "matched": len(matched),
                        "install_ai": sum(1 for e in entries if e.get("_kind") == "install_ai"),
                    }
                except Exception as e:  # noqa: BLE001
                    log(f"  {selected_name} 解析失败: {e}")
        hotfix_selected = {
            "name": selected_name,
            "md5": selected_md5,
            "source": selected_source,
            "url": f"{cdn}/{selected_md5}" if cdn and selected_md5 else None,
        }
        lua_version2 = {
            "selected_name": selected_name,
            "md5": selected_md5,
            "source": selected_source,
            "md5_sec": cmap.get("version2_sec"),
            "fallback_md5": cmap.get("version2"),
            "candidates": v2_candidates,
            "size": v2_size,
            "summary": summary,
            "changed": v2_changed,
            "first_run": not bool(prev_hotfix),
        }

        patch_entries = []
        patch_summary = {"total": 0, "matched": 0}
        version_md5 = cmap.get("version")
        if cdn and version_md5:
            try:
                vtext = http_get_text(f"{cdn}/{version_md5}", timeout=args.timeout)
                all_patch = parse_version_patch_entries(vtext)
                matched_patch = [e for e in all_patch if lua_condition_matches(e, client_version, cfg["apiid"])]
                patch_summary = {"total": len(all_patch), "matched": len(matched_patch)}
                for e in matched_patch:
                    item = {k: e.get(k) for k in ("ver_list", "apiids", "apiids_no", "url", "fn", "down_type", "info_type") if e.get(k) is not None}
                    try:
                        idx_raw = http_get_text(e["url"] + e["fn"], timeout=min(args.timeout, 10))
                        idx_json = json.loads(idx_raw)
                        files = idx_json.get("data") or []
                        item["files_count"] = len(files)
                        item["files"] = [{"d": f.get("d"), "m": f.get("m"), "s": f.get("s")} for f in files]
                    except Exception as e:  # noqa: BLE001
                        item["index_error"] = str(e)
                    patch_entries.append(item)
            except Exception as e:  # noqa: BLE001
                patch_summary = {"error": str(e)}
                log(f"  version.patch 解析失败: {e}")
        prev_lp = prev_hotfix.get("lua_patch") or {}
        prev_entries = prev_lp.get("entries")
        lp_changed = bool(prev_hotfix and prev_entries is not None and prev_entries != patch_entries)
        lua_patch = {
            "entries": patch_entries,
            "summary": patch_summary,
            "changed": lp_changed,
            "first_run": not bool(prev_hotfix),
        }
        hotfix_section = {"status": "ok", "lua_version2": lua_version2, "lua_patch": lua_patch}
        details = []
        if v2_changed:
            details.append(f"Lua 官方热更({selected_name}): {prev_v2.get('md5')} → {selected_md5}")
        if lp_changed:
            details.append("version.patch Lua 补丁条目发生变化")
        if details:
            hotfix_section["status"] = "update"
            result["updates"].append({"channel": "hotfix", "details": details})
        new_snaps["hotfix"] = {
            "lua_version2": {
                "selected_name": selected_name,
                "md5": selected_md5,
                "source": selected_source,
                "size": v2_size,
                "summary": summary,
            },
            "lua_patch": {"entries": patch_entries, "summary": patch_summary},
        }
    except Exception as e:  # noqa: BLE001
        result["errors"]["hotfix"] = str(e)
        hotfix_section = {"status": "error", "error": str(e)}
    result["channels"]["pkg"] = pkg_section
    result["channels"]["hotfix"] = hotfix_section
    result["channels"]["config"] = config_section

    download_summary = None
    if not args.no_download:
        dl_dir = Path(args.download_dir).expanduser()
        download_summary = {"dir": str(dl_dir)}
        try:
            if config_section.get("status") == "error":
                download_summary["skipped"] = "配置接口不可用"
            else:
                cmap = config_section.get("map") or {}
                cdn = (cmap.get("cdn") or "").rstrip("/")
                cfg_items = [
                    (k, v)
                    for k, v in cmap.items()
                    if isinstance(v, str) and re.fullmatch(r"[0-9a-f]{16}", v)
                ]
                cfg_dl = download_named_configs(cfg_items, "config", cdn, dl_dir, args.timeout)
                download_summary["config"] = {
                    "file_count": cfg_dl.get("downloaded_file_count", cfg_dl["file_count"]),
                    "index_file_count": cfg_dl["file_count"],
                    "unique_md5": cfg_dl["unique_md5"],
                    "counts": cfg_dl["counts"],
                    "total_bytes": cfg_dl["total_bytes"],
                    "index": "config/index.json",
                }
                if config_index_map:
                    vis_dl = download_named_configs(list(config_index_map.items()), "visual", cdn, dl_dir, args.timeout)
                    download_summary["visual"] = {
                        "file_count": vis_dl["file_count"],
                        "unique_md5": vis_dl["unique_md5"],
                        "counts": vis_dl["counts"],
                        "total_bytes": vis_dl["total_bytes"],
                        "index": "visual/index.json",
                    }
                    if vis_dl["counts"]["failed"]:
                        result["errors"]["download_visual"] = f"{vis_dl['counts']['failed']} 个 visual config 下载失败"
                if hotfix_selected and hotfix_selected.get("url"):
                    hf_dir = dl_dir / "hotfix"
                    hf_dir.mkdir(parents=True, exist_ok=True)
                    dest = hf_dir / f"{hotfix_selected['name']}.lua"
                    res = download_to(
                        hotfix_selected["url"], dest, expected_md5=hotfix_selected["md5"], timeout=args.timeout
                    )
                    for old in hf_dir.glob("*.lua"):
                        if old != dest:
                            old.unlink()
                    download_summary["hotfix"] = {
                        "name": hotfix_selected["name"],
                        "md5": hotfix_selected["md5"],
                        "source": hotfix_selected["source"],
                        "path": str(dest.relative_to(dl_dir)),
                        "status": res["status"],
                        "size": res.get("size"),
                    }
                entries = (hotfix_section.get("lua_patch") or {}).get("entries") or []
                vp = download_version_patch(dl_dir, entries, args.timeout) if entries else []
                download_summary["version_patch"] = vp
                hf_sel = download_summary.get("hotfix") or {}
                vp_stable = [
                    {
                        "fn": item.get("fn"),
                        "url": item.get("url"),
                        "files": [
                            {"d": f.get("d"), "m": f.get("m"), "s": f.get("s")}
                            for f in item.get("files", [])
                        ],
                    }
                    for item in vp
                ]
                hf_index = {
                    "selected": {k: hf_sel.get(k) for k in ("name", "md5", "source", "path", "size") if hf_sel.get(k) is not None},
                    "config_index_version2": (hotfix_section.get("lua_version2") or {}).get("candidates") or {},
                    "fallback": (hotfix_section.get("lua_version2") or {}).get("fallback_md5"),
                    "version_patch": vp_stable,
                }
                hf_idx_path = dl_dir / "hotfix" / "index.json"
                hf_idx_path.parent.mkdir(parents=True, exist_ok=True)
                hf_idx_path.write_text(json.dumps(hf_index, ensure_ascii=False, indent=2))
                if cfg_dl["counts"]["failed"]:
                    result["errors"]["download_config"] = f"{cfg_dl['counts']['failed']} 个配置文件下载失败"
                vp_err = [x for x in vp if x.get("error")]
                if vp_err:
                    result["errors"]["download_hotfix"] = f"{len(vp_err)} 个 Lua 补丁下载失败"
        except Exception as e:  # noqa: BLE001
            result["errors"]["download"] = str(e)
    result["downloads"] = download_summary

    if not args.no_state:
        new_state = {
            "schema": 1,
            "last_run": result["checked_at"],
            "baselines": {"app_ver": app_ver, "version": installed.get("version"), "curver64": installed.get("curver64")},
            "signed_urls": {"app": signed_urls.get("app"), "patch": signed_urls.get("patch")},
            "snapshots": new_snaps,
        }
        if args.state_public:
            new_state.pop("last_run", None)
            new_state.pop("signed_urls", None)
        try:
            save_state(state_path, new_state)
        except Exception as e:  # noqa: BLE001
            result["errors"]["state"] = str(e)

    if args.json:
        print(json.dumps(result, ensure_ascii=False, indent=2))
    else:
        print(render_report(result, installed, cfg["apiid"]))

    if result["errors"]:
        return 1
    if args.fail_on_update and result["updates"]:
        return 2
    return 0


STATUS_ZH = {"ok": "无更新", "update": "有更新", "skipped": "已跳过", "error": "失败"}


def render_report(result: dict, installed: dict, cfg_apiid: int = 110) -> str:
    out: list[str] = []
    out.append(f"MiniWorld 更新监控 · {result['checked_at']}")
    src = ", ".join(installed.get("sources") or ["local"])
    base_parts = []
    if installed.get("version"):
        base_parts.append(f"版本目录 {installed['version']}")
    if installed.get("curver64"):
        base_parts.append(f"CurVer64 {installed['curver64']}")
    if installed.get("app_ver"):
        base_parts.append(f"app_ver {installed['app_ver']}")
    out.append(f"已装基线: {', '.join(base_parts) or '未知'}  [{src}]")
    out.append("")

    def st(ch):
        return STATUS_ZH.get(ch.get("status"), str(ch.get("status")))

    ch = result["channels"].get("body") or {}
    out.append(f"[游戏本体] {st(ch)}")
    if ch.get("status") == "error":
        out.append(f"  ! {ch.get('error')}")
    else:
        cmp_res = ch.get("local_compare")
        out.append(
            f"  · 启动器补丁链: 远端 CurVer64 {ch.get('curver64')}；补丁条目 {ch.get('patch_count')} 条，"
            f"最新目标 {ch.get('latest_patch_target')}；FIRST_PATCH {ch.get('first_patch')}"
        )
        if ch.get("manifest_count") is not None:
            ok = "校验通过" if ch.get("manifest_crc_ok") else "CRC 不匹配"
            extra = ""
            if cmp_res:
                extra = f"；本地 {cmp_res['matched']} 个文件与远端一致，{len(cmp_res['changed'])} 个变化"
            out.append(
                f"  · 逐文件清单: {ch.get('manifest_count')} 条，MAINFILESCRC32={ch.get('manifest_crc32')} {ok}{extra}"
            )
        if ch.get("client_version"):
            out.append(
                f"  · 客户端版本提示(version.json): {ch.get('client_version')} "
                f"(version_init {ch.get('client_version_init')})"
            )
        if ch.get("cold_update") is not None:
            out.append(f"  · ColdUpdate(check_app_ver): {json.dumps(ch['cold_update'], ensure_ascii=False)}")
        for c in ch.get("install_changes") or []:
            out.append(f"  ⬆ {c}")
        if ch.get("state_diff"):
            for k, v in ch["state_diff"].items():
                out.append(f"  · 相比上次: {k} {v['old']} → {v['new']}")
        elif ch.get("first_run"):
            out.append("  · 与上次记录: 首次记录")
        elif ch.get("status") != "error":
            out.append("  · 与上次记录: 无变化")

    ch = result["channels"].get("pkg") or {}
    out.append("")
    out.append(f"[pkg] {st(ch)}" + (f"（{ch.get('reason')}）" if ch.get("reason") else ""))
    if ch.get("status") == "error":
        out.append(f"  ! {ch.get('error')}")
    for name, it in (ch.get("items") or {}).items():
        rem = it.get("remote") or {}
        ins = it.get("installed") or {}
        mark = " ⬆" if it.get("changed") else ""
        out.append(
            f"  · {name}: 远端 file_ver {rem.get('ver')} / {rem.get('size')} B / md5 {str(rem.get('md5'))[:12]}"
            f"；已装 {ins.get('ver')} / {ins.get('size')} B{mark}"
        )
    patches = ch.get("patches") or {}
    if patches:
        changed = [n for n, p in patches.items() if p.get("changed")]
        out.append(f"  · patch 包(patch_*.pkg): {len(patches)} 个可用，{len(changed)} 个未安装/有变化")
        for name, p in patches.items():
            mark = " ⬆" if p.get("changed") else ""
            out.append(
                f"      {name}: {p.get('pre_ver')} → {p.get('ver')} "
                f"({p.get('size')} B, md5 {str(p.get('md5'))[:12]}){mark}"
            )

    ch = result["channels"].get("hotfix") or {}
    out.append("")
    hf_first = (ch.get("lua_version2") or {}).get("first_run")
    label = "已记录（基线）" if hf_first and ch.get("status") == "ok" else st(ch)
    out.append(f"[hotfix] {label}（Lua 侧）")
    if ch.get("status") == "error":
        out.append(f"  ! {ch.get('error')}")
    else:
        lua = ch.get("lua_version2") or {}
        if lua.get("md5"):
            size = f"，约 {lua['size']} B" if lua.get("size") else ""
            summary = lua.get("summary") or {}
            active = ""
            if summary:
                active = f"；{summary.get('entries')} 条中当前版本/渠道适用 {summary.get('matched')} 条"
            mark = " ⬆ 变化" if lua.get("changed") else ("（首次记录）" if lua.get("first_run") else "")
            name = lua.get("selected_name") or "version2"
            source = lua.get("source") or "?"
            out.append(f"  · 官方 Lua 热更: 选中 {name}（来源 {source}）md5 {lua['md5']}{size}{active}{mark}")
            cands = lua.get("candidates") or {}
            if cands:
                out.append("      configIndex 候选: " + ", ".join(f"{k}={v}" for k, v in sorted(cands.items())))
            if lua.get("fallback_md5") and lua.get("source") == "configIndex":
                out.append(f"      fallback version2 = {lua['fallback_md5']}")
        lp = ch.get("lua_patch") or {}
        summary = lp.get("summary") or {}
        entries = lp.get("entries") or []
        if summary.get("error"):
            out.append(f"  · version.patch Lua 补丁: 解析失败（{summary['error']}）")
        elif entries:
            mark = " ⬆ 变化" if lp.get("changed") else ("（首次记录）" if lp.get("first_run") else "")
            out.append(f"  · version.patch Lua 补丁: 匹配 {len(entries)} 条（共 {summary.get('total', 0)} 条）{mark}")
            for e in entries:
                extra = f"，{e.get('files_count')} 个文件" if e.get("files_count") is not None else ""
                out.append(f"      fn {e.get('fn')}{extra}")
        else:
            out.append(
                f"  · version.patch Lua 补丁: 无匹配当前版本 {installed.get('version') or '?'} / apiid {cfg_apiid} "
                f"的条目（共 {summary.get('total', 0)} 条）"
            )
        dl = result.get("downloads") or {}
        if dl.get("hotfix"):
            out.append(f"  · 已下载 {dl['hotfix']['name']} → {dl.get('dir')}/{dl['hotfix']['path']}")
        if dl.get("version_patch"):
            out.append(f"  · 已下载 version.patch → {dl.get('dir')}/hotfix/version_patch/")

    ch = result["channels"].get("config") or {}
    out.append("")
    label = "已记录（基线）" if ch.get("first_run") and ch.get("status") == "ok" else st(ch)
    out.append(f"[配置] {label}")
    if ch.get("status") == "error":
        out.append(f"  ! {ch.get('error')}")
    else:
        core = ch.get("core") or {}
        out.append(f"  · 配置项 {ch.get('key_count')} 个；version={core.get('version')} configIndex={core.get('configIndex')}")
        if ch.get("first_run"):
            out.append("  · 与上次记录: 首次运行，已记录完整 md5 基线")
        else:
            d = ch.get("diff") or {}
            if not (d.get("changed") or d.get("added") or d.get("removed")):
                out.append("  · 与上次记录: 无变化")
            else:
                for k, v in (d.get("changed") or {}).items():
                    out.append(f"  ⬆ {k}: {v['old']} → {v['new']}")
                for k, v in (d.get("added") or {}).items():
                    out.append(f"  + {k} = {v}")
                for k, v in (d.get("removed") or {}).items():
                    out.append(f"  - {k}")
        dl = (result.get("downloads") or {}).get("config")
        if dl:
            c = dl.get("counts") or {}
            note = ""
            if dl.get("index_file_count") and dl.get("index_file_count") != dl.get("file_count"):
                note = f"（索引 {dl['index_file_count']} 个；configIndex/_speed_zip_ 轮换不入库）"
            out.append(
                f"  · 已下载配置 {dl.get('file_count')} 个文件（新增 {c.get('downloaded', 0)} / 缓存 {c.get('cached', 0)} / 失败 {c.get('failed', 0)}，"
                f"共 {(dl.get('total_bytes') or 0) / 1024 / 1024:.1f} MB）{note}→ {result['downloads'].get('dir')}/config/"
            )
        vis = (result.get("downloads") or {}).get("visual")
        if vis:
            c = vis.get("counts") or {}
            out.append(
                f"  · 已下载 visual config(configIndex) {vis.get('file_count')} 个文件（新增 {c.get('downloaded', 0)} / 缓存 {c.get('cached', 0)} / 失败 {c.get('failed', 0)}，"
                f"共 {(vis.get('total_bytes') or 0) / 1024 / 1024:.1f} MB）→ {result['downloads'].get('dir')}/visual/"
            )

    if result.get("errors"):
        out.append("")
        for k, v in result["errors"].items():
            out.append(f"[错误] {k}: {v}")
    out.append("")
    out.append("汇总: " + ("检测到更新 → " + ", ".join(u["channel"] for u in result["updates"]) if result["updates"] else "没有检测到更新"))
    return "\n".join(x for x in out if x is not None)


if __name__ == "__main__":
    sys.exit(main())
