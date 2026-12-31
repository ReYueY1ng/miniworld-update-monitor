# MiniWorld 更新监控

GitHub: https://github.com/ReYueY1ng/miniworld-update-monitor

监控《迷你世界》PC 客户端的四类官方更新，只读取清单与接口元数据，**不下载、不保存游戏本体和 pkg**（只缓存配置与 Lua 热更文件）。

## 文档

- [docs/hotfixes.md](docs/hotfixes.md)：当前生效 Lua 热更 `version2_1.62` 的逐条作用、覆盖目标与过时项
- [docs/configs.md](docs/configs.md)：94 个稳定配置说明（附 [CSV](docs/config-index.csv)）
- [docs/visual-configs.md](docs/visual-configs.md)：403 个 visual config 说明（附 [CSV](docs/visual-index.csv)）

## 监控的四类更新

| 通道 | 数据来源 | 判断方式 |
| --- | --- | --- |
| 游戏本体 | `operate.mini1.cn/loadset/loadresget64.php` → `serverBQ64.zip` → `serverver64.dat`（长度派生 XOR 解密）；`md5filesdata64.dat`；`mnweb.mini1.cn/game/version.json`；`app_update/check_app_ver` | `CurVer64` 与已装 `gameconfig.ini` 对比；逐文件清单与本地 `versions/<ver>/miniworldLauncher` 的 DLL md5 对比；`version.json` 的 `version/version_init` 与已装版本/app_ver 对比 |
| pkg | `mwu-api-pre.mini1.cn/patch/app_update/v2/check`（使用游戏机 `GameApp.log` 里已签名的请求 URL） | 响应中的 `pkg`（整包）与 `patch`（`patch_*.pkg`）的 `file_ver/file_size/file_md5` 与已装 `pkg_assets/*.pkg` 文件头 `u32[0]`、大小及上次快照对比 |
| hotfix（Lua 侧） | `get_cf_info` 的 `configIndex` 索引（决定每个版本用哪个 `version2_<x.y>` 官方 Lua 热更文件，`ns_hotfix.check_version2`）；`version` 配置里的 `patch` 数组（`ns_hotfix.check_patch`，下载 `url+fn` 索引与 Lua 补丁文件） | 按当前版本选 `configIndex` 的 `version2_<major.minor>`（如 `1.62.0` → `version2_1.62`），缺失时回退 `get_cf_info.version2`；md5 与上次快照对比并按 md5 缓存解析结果。`version.patch` 按 `ver_list`/`apiids`/版本区间筛选当前版本匹配项，对比条目与索引内容 |
| 配置 | `shequ.mini1.cn:8081/miniw/php_cmd?act=get_cf_info`（使用 `~/mini/MNClient/session.json` 的 s1 签名）与 `configIndex` 引用的 visual config | 全量配置 md5 表与上次快照对比（忽略轮换的 `_speed_zip_`、`configIndex`，以及归 hotfix 通道的 `version2`/`version2_sec`）；`configIndex` 里的 ~403 个 visual config 按名下载 |

## 运行

```bash
python3 ~/mini/miniworld-update-monitor/monitor.py
python3 ~/mini/miniworld-update-monitor/monitor.py --json > report.json
python3 ~/mini/miniworld-update-monitor/monitor.py --no-state
```

本地默认状态文件是 `state.local.json`（含签名 URL，已 gitignore）。GitHub Actions 使用公开的 `state.json`（不含签名 URL/token）和 `baseline.json`：

```bash
python3 monitor.py --game-host off --baseline baseline.json --state state.json --state-public
```

已装基线 `baseline.json` 保存 `version/app_ver/curver64/launcher_dlls/pkg_assets`，用于没有游戏安装目录的环境（CI）；本机更新游戏后需要手动重新生成。

常用参数：

- `--game-host instabox-app-testing`：从该机器只读采集已装基线（`gameconfig.ini`、`pkg_assets` 文件头、`GameApp.log` 里最近一次热更请求的完整签名 URL）。`off` 关闭 ssh。
- `--signed-url-app URL` / `--signed-url-patch URL`：手动提供已签名热更请求 URL（`token` 与请求参数绑定，不能单独替换 token）。
- `--app-ver N`：覆盖已装 `app_ver`（默认从 `GameApp.log` 解析）。
- `--state PATH`、`--no-state`：状态文件位置 / 不读写状态。
- `--state-public`：状态不写签名 URL、token 与 last_run，可提交公开仓库。
- `--baseline PATH`：已装基线 JSON（CI 用）。
- `--download-dir PATH`、`--no-download`：Lua hotfix 与配置下载目录 / 关闭下载。
- `--fail-on-update`：检测到更新时退出码 2（默认 0；出错退出码 1）。

## 下载（除游戏本体和 pkg 外全部下载）

默认开启；`--no-download` 只监控不下载，`--download-dir PATH` 改目录（默认 `downloads/`）。

- **配置**：`get_cf_info` 中所有 16 位 md5 项按**名称**保存为 `downloads/config/<名称>.lua`（`_speed_zip_` 这类 zip 内容存为 `.zip`）；`configIndex` 引用的 ~403 个 visual config 按名称保存为 `downloads/visual/<名称>.lua`。名称→md5/路径/大小的映射在对应目录的 `index.json`。下载后校验完整 md5 以 16 位 md5 开头；已存在且校验通过的同名文件跳过（缓存）。
  - `configIndex` 与 `_speed_zip_` 的 md5 会在多个后端间轮换，文件仍下载到 `downloads/config/`，但不写入索引/提交（`.gitignore`），避免每 6 小时产生无意义 diff；`configIndex` 每轮实时拉取用于 hotfix 选择。
- **Lua hotfix**：按 `configIndex` 选中的 `version2_<major.minor>` 保存为 `downloads/hotfix/<名称>.lua`（本机 1.62.0 → `downloads/hotfix/version2_1.62.lua`）；`version.patch` 有匹配条目时下载 `downloads/hotfix/version_patch/<fn>/index.json` 与各 `<m>` 补丁文件；索引在 `downloads/hotfix/index.json`。
- **不下载**：游戏本体（启动器补丁 zip、7z、DLL）与 pkg（整包及 `patch_*.pkg`）；`serverBQ64.zip`、`md5filesdata64.dat` 等清单只在内存中读取，不落盘。
- `downloads/` 会随仓库一起提交（适合放到 GitHub 看 diff）；`state.json` 含已签名请求 URL（带 token），已列入 `.gitignore`，不要提交。

## GitHub Actions

`.github/workflows/monitor.yml` 每 6 小时跑一次（`0 */6 * * *`），也支持手动 `workflow_dispatch`：

1. 运行 `monitor.py --game-host off --baseline baseline.json --state state.json --state-public`；
2. 有下载变化时提交并 push `downloads/`；
3. 检测到游戏版本变化（`state.json` 与上次不同，或远端 `version_init` / `CurVer64` 与已装 `baseline.json` 不同）时创建 GitHub Release，tag 形如 `v1.62.10`，**不上传文件**，只写更新 URL；已有同名 release 则跳过；
4. 成功后才提交 `state.json`，失败则下次自动重试。

需要在仓库 Settings → Secrets and variables → Actions 配置：

- `MNCLIENT_SESSION_JSON`：`~/mini/MNClient/session.json` 的完整内容（`uin/s2/s2t/device_id/api_id`）。
- 或分别配置 `MINI_UIN`、`MINI_S2`、`MINI_S2T`、`MINI_DEVICE_ID`。

`get_cf_info` 需要有效登录态；session 过期后需要更新 secret。没有游戏机 ssh 时 `pkg` 通道会跳过（签名请求无法在 runner 上生成），Lua hotfix 与配置通道正常。

当前已自动创建 `v1.62.10` release（无附件，仅更新 URL）。

## 不保存游戏本体和 pkg

- `serverBQ64.zip`、`serverver64.dat`、`md5filesdata64.dat`、`version.json`、热更接口 JSON、`get_cf_info` 都在内存中处理，不落盘。
- 不请求任何 pkg、patch zip、`firstpatch*.7z` 或游戏 DLL。
- 仅 Lua hotfix 与配置文件落盘到 `downloads/`（按名称保存）；状态文件 `state.json`（0600）只保存版本号、哈希、上次快照与已签名请求 URL 等小型元数据。

## 基线说明

- 本地基线：`~/mini/mn-data/versions/` 中最高版本目录（当前 `1.62.0`），读取 launcher DLL md5 与 `pkg_assets/*.pkg` 的 16 字节文件头。
- 已装基线：`ssh instabox-app-testing` 读取 `miniworldgameguan110/gameconfig.ini`、`miniworddata110/pkg_assets` 文件头，以及 `GameApp.log` 中最近的 `app_ver` 和已签名热更 URL。ssh 不可达时使用上次状态里的签名 URL。
- 签名 URL 会校验 `app_ver`、`uin` 和各 pkg 的 `pkg_ver` 是否与当前已装基线一致；不一致会跳过 pkg/hotfix 并提示原因（在游戏机跑一次客户端即可生成新请求）。
- `version.json` 的 `1.62.10 (81418)` 是登录器给出的客户端版本提示；判定游戏本体是否更新时同时参考启动器 `CurVer64` 和逐文件清单。
- hotfix 通道只统计 Lua 侧：`configIndex.lua` 是 visual config 索引，同时用 `version2_<major.minor>` 选出当前版本生效的官方 Lua 热更（`cfgdownloadmgr.lua:3046` `SplitVersion2`）；`1.62.0` 选中 `version2_1.62` = `58bf0adc82682853`（90,424 B，6 条 `install` 全适用），`get_cf_info` 的 `version2 = 82553c3f84ce75e6`（4.72 MB）只是未命中时的 fallback。
