# Lua Hotfix 说明（1.62）

> 快照：2026-12-26。当前生效文件：`downloads/hotfix/version2_1.62.lua`（`configIndex.version2_1.62` = `58bf0adc82682853`，90,424 B）。
>
> 选择机制：客户端按 `1.62.0` 取主次版本 `1.62`，从 `configIndex` 的 `version2_1.62` 加载；`get_cf_info.version2`（`82553c3f84ce75e6`）只是没有版本专用项时的 fallback。详见 [configs.md](configs.md)。

## 判定口径

- 每个 `install` 条目有 `ver_list` / `version_min` / `version_max` / `apiids` 条件；只有命中当前版本和渠道才会执行。
- 本文与 1.62.0 反编译 dump（`~/mini/mn-data/dump/decompiled`）交叉核对：目标类/方法是否存在、基础实现是否已包含同等逻辑。
- “有效”指对 1.62.x 客户端会实际覆盖代码；活动类热更在活动结束后自然失效。
- 不把“注释里写了某 bug”当作仍然有效；以当前代码和条件为准。

## 1.62 生效条目（共 6 条）

| # | 位置 | 条件 | 覆盖目标 | 作用 | 1.62 实际状态 |
| ---: | --- | --- | --- | --- | --- |
| 1 | `:4-15` | `ver_list="all"` | `BPMissionCfg:GetNeedShowMissionIdList` | 旧版“悦享卡任务弹窗”修复：让 BP 任务弹窗列表为空 | **无操作**：1.62 dump 中没有 `BPMissionCfg` / `GetNeedShowMissionIdList`，`if` 条件不成立 |
| 2 | `:16-505` | `all`，1.61.0–1.62.99 | `RoomUIMgr:RoomUIFrameCenter_OnEvent`；`RoomChatMessageFormatter:Format`、`filterContent` | 房间聊天/敏感词过滤加固：限制 `chatextend` 长度、安全解析 JSON、系统短语解码、legacy HALL 快照、`filteredContent`、敏感词蒙太奇过滤、仅上报自己的消息 | **有效，但会降级评分过滤**：覆盖 1.62 基础 `Format`/`filterContent`；热更版 `filterContent` 只有两个参数，丢失 `options.withScore` 的 `CommonFilterStringAndScore` 分支 |
| 3 | `:506-1234` | `all`，1.62.0–1.62.99 | `RoomUIMgr:RequestRoomHandhold`；`PlayerExpressionManager:CanSendActionInvite`、`SetInviteActId`、`ResetChosePlayer`、`RotatePlayerView`、`MoveToAccepterPos`、`UpdatePlayerNavigator`、`UnregisterWorldSchedulers`；`MainInterfaceCtrl:SetActionJoinBtnStatus`、`Reset`；`NewFriendMgr:IsAbilityAction` | 房间牵手邀请限制、双人动作寻路/朝向、同玩能力动作加入按钮过滤 | **有效**：1.62 基础实现有牵手方法，但缺少“双方未牵手/同队退出/跟随/骑乘/变形/距离”等新增限制与寻路修正 |
| 4 | `:1235-1290` | `all`，1.62.0–1.62.99 | `act_149_CamelliaMainView:GetHandleNodes`、`act_149_CamelliaMainCtrl:SetActConfig`、`act_149_CamelliaBuyGiftModel:GetIncomingParam` | 山茶花活动 UI 适配：隐藏两侧阴影、背景等比铺满、左上角收集提示、购券参数透传 | **活动期间有效**：Act_149 结束后无实际作用 |
| 5 | `:1291-1389` | `all`，1.62.0–1.62.99 | `HomePageView:ShowNewbieGuideOLDPLAYERTOWNTIPS`、`MiniSeasonSystemMgr:CheckMSNewbieGuide` | 恢复首页老玩家小镇引导触发范围；迷你季引导不再依赖小镇引导标记 39；保留玩家正在进行的引导步骤 | **有效（依赖功能开关/引导状态）**；迷你季/引导下线后失效 |
| 6 | `:1390-1954` | `all`，1.62.0–1.62.99 | `UGCResourceCopyTaskMgr:CanCopyResource`、`ModPacksDataManager:CheckResourceEditPermission` | 允许资源包/Mod 中的特效、材质被编辑/复制；按作者、Mod 依赖、云端身份、本地未发布 Mod 等重新判定权限 | **有效**：对应“资源包无法编辑特效材质”修复 |

### 条目 2：聊天与敏感词过滤

- 入口：`RoomUIMgr:RoomUIFrameCenter_OnEvent("GE_UPDATE_CHATMSG", context)`。
- 关键处理：`chatextend` 仅接受字符串且不超过 10 KiB；`JSON:decode` 失败不崩溃；`&10`/数字系统短语还原；`filterContent` 与 `SensitiveMontageFilter_CheckAndCacheRoomChat` 重写；保留 HALL legacy snapshot；只有本人消息触发上报/埋点。
- **评分过滤降级**：1.62 基础 `Format` 调用 `self:filterContent(content, shouldFilter, options.withScore == true)`，基础 `filterContent` 在 `withScore` 时使用 `CommonFilterStringAndScore`；热更版 `filterContent` 只接收两个参数，只调用 `CommonFilterString`，因此 `withScore` 分支失效。这是兼容 1.61 的旧实现，在 1.62 上属于行为回归/过时点。
- 时效：`version_min=1.61.0`、`version_max=1.62.99`，1.63 不再套用；注释里的飞书链接是问题单，不是版本依据。

### 条目 3：牵手/双人动作

- 牵手邀请：同队点击提示退出；发起者/目标已在牵手队伍则拒绝；地图未开放、跟随中、骑乘、变形、社交动作/跟随开关关闭、目标无效、距离超过 6 格均拒绝；18 秒超时；平台/牵手服务缺失时安全返回。
- 双人动作：邀请前检查目标牵手状态；开火车额外检查发起方；寻路分两段绕开障碍、按落点朝向、修正配置偏移过小导致的零位移；落位后清理水平残余速度；退房时清理绕路点与定时器。
- 同玩按钮：`MainInterfaceCtrl:SetActionJoinBtnStatus` 过滤“加入/退出同款动作/跟随动作”按钮；触发器牵手时用本地动作图标兜底。
- 模块保护：目标分支缺少 `handhold.lua` / `handhold_platform.lua` 时只跳过牵手功能，不影响其他房间 UI。

### 条目 4：山茶花 Act_149

- 隐藏主界面两侧阴影节点 `n19`/`n18`；把 `m2_Center` 的提示文本绑定到 `widgets.tip_txt`；背景 `bg_loader` 跟随根节点宽度并 `SCALE_NO_BORDER`。
- 收集提示从 `UpLeft.tip_txt` 单独读取，避免和抽奖折扣提示混用。
- 购券弹窗从 `super.GetIncomingParam` 读取打开时的缺券数与充值回调。
- 时效：活动结束后代码仍在，但界面不再打开，等于无作用。

### 条目 5：首页小镇引导与迷你季

- `ShowNewbieGuideOLDPLAYERTOWNTIPS`：若玩家停在小镇引导第 5 步且小镇引导未完成，保持当前步骤；若小镇入口开启、引导完成、开关开启、无创角引导、且老玩家提示未完成，跳到第 7 步；否则结束引导。
- `CheckMSNewbieGuide`：等待迷你季数据；检查首页引导是否结束；处理回归奖励弹窗/系列弹窗/进入季大厅；完成后写迷你季引导标记；数据/活动时间窗不满足则跳过。
- 时效：依赖 `NewbieGuideManager` 标记、迷你季数据和开关；活动/引导改版后可能失去意义。

### 条目 6：特效/材质资源编辑权限

- `CanCopyResource`：只处理 `MATERIAL` / `EFFECT`；地图自身资源作者为 0（服务端尚未回填）时放行；作者等于自己放行；否则按 Mod 类型（资源包、自己创建的 Mod、可编辑、开放资源）判定。相比 1.62 基础实现，移除了对“外来资源包”的一刀切拒绝，使特效/材质可被复制编辑。
- `CheckResourceEditPermission`：解析地图资源、Mod 资源、依赖 Mod、云端资源身份（`sResId`/`iPackVer`/`sGoodsId`/`sResUrl`）、本地未发布 Mod 作者；`forCopy` 与普通编辑分开判定；对非特效/材质的外来包仍保持限制。
- 时效：属于 1.62 修复；后续版本若重写资源权限模型，需重新核对。

## 其他 hotfix 文件（当前不生效）

| 文件 | 大小 | 内容 | 状态 |
| --- | ---: | --- | --- |
| `version2_1.61` | 4,656,743 B | 915 条 `ver_list` 条目（913 个带 `install`），大量 1.21–1.61 历史修复 | 仅 1.61.x 选择；1.62 不加载 |
| `version2_1.63` | 472 B | 1 个 `install`，与条目 1 相同的 `BPMissionCfg` 空实现 | 1.63 占位；对 1.62 不生效 |
| `version2`（fallback） | 4,722,813 B | 919 条 `ver_list` 条目（917 个带 `install`） | 只有 `configIndex` 缺少 `version2_<x.y>` 时才使用；当前 1.62 不使用 |
| `version2_sec` | 6,297,098 B | `version2` 的安全/校验变体 | 未在启动逻辑中直接检索到引用 |
| `version.patch` | — | `version` 配置里的 `patch` 数组；当前只有 `ver_list="0.37.10"`、`apiids="45"`、`fn=d6b210...` | 对 1.62.0 / apiid 110 不匹配；`ns_hotfix.check_patch` 不会下载 |

## 已过时/不应再作为有效说明

- 条目 1 的注释日期是 2023-06-28，目标类在 1.62 已不存在：**保留在文件中，但实际无操作**。
- `version2_1.61` / fallback `version2` 里的历史条目不能当成 1.62 的行为说明；它们只对对应版本或 fallback 场景有意义。
- 活动类条目（Act_149、迷你季、回归等）以活动时间为准，活动结束后即使代码仍在也不再产生效果。
- 本文基于 1.62.0 dump 与 2026-12-26 的 `configIndex`；若 `version2_1.62` md5 变化，应重新核对差异。
