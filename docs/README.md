# 文档索引

数据快照：2026-12-26（config 下载于 2026-12-25；visual 于 2026-12-26 增量刷新）。客户端基线 1.62.0 / app_ver 81408 / CurVer64 3.2.6.8。

- [hotfixes.md](hotfixes.md)：当前生效的 Lua 热更 `version2_1.62` 逐条作用、覆盖目标、1.62 实际状态与过时项；其他 `version2_1.61/1.63`、fallback、`version.patch` 的说明。
- [configs.md](configs.md)：`get_cf_info` 的 94 个稳定配置说明；完整逐项数据在 [config-index.csv](config-index.csv)。
- [visual-configs.md](visual-configs.md)：`configIndex` 的 403 个 visual config；启动自动下载列表、分组、活动类说明与过时提示；完整逐项数据在 [visual-index.csv](visual-index.csv)。

## 口径

- 只描述当前快照；游戏/活动更新后需要重新核对。
- `client_refs` 是 1.62 反编译 Lua 中带引号名称的粗略引用计数，0 不代表未使用（很多配置由数据表/服务端/活动参数驱动）。
- “无操作/过时”以当前 1.62 dump 和 `configIndex` 的版本选择为准，不依据注释日期。
