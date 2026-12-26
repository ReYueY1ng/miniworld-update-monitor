# Visual Config 说明

快照：2026-12-26，来源 `configIndex`（`a1fb75c1b8d63f64` 轮换值之一），共 403 项。`configIndex` 是 visual config 索引，本身不在索引里；每个条目按名称从 CDN 下载。

`auto_load=yes` 表示 `CfgDownloadPlugVisual:InitAutoDownList` / 启动配置中自动下载；其余为按需加载。`client_refs` 是 1.62 反编译 Lua 中带引号名称的粗略引用次数，0 不代表未使用（很多由活动表/服务端驱动）。完整逐项清单见 [visual-index.csv](visual-index.csv)。

## 启动自动下载

| 名称 | 大小 | 用途 |
| --- | ---: | --- |
| `Act_PopView` | 13074 | 活动弹窗视图 |
| `ActivityTasks` | 525793 | 活动任务 |
| `ComPolicyTestABkeys` | 6783 | 合规策略 AB 测试键 |
| `CosmicConfig` | 47072 | 宇宙/货运开关 |
| `CreateRole` | 4634 | 创角 |
| `CreationCenter` | 51777 | 创作中心 |
| `DevPermissions` | 23 | 开发者权限 |
| `MapDesShare` | 157 | 地图描述分享 |
| `MapShareKey` | 163 | 地图分享口令 |
| `MultimediaAlbumTags` | 2043 | 相册标签 |
| `PreinstallRoomName` | 3721 | 预装房间名 |
| `ResV2GoodsTags` | 6131 | 资源商品标签 |
| `ReviewRelation` | 4255 | 审核关系 |
| `ReviewSet` | 25 | 审核规则 |
| `SocialPlay` | 10541 | 社交玩法 |
| `StreamerMapShare` | 4421 | 主播地图分享 |
| `UnFilterCfg` | 91 | 免过滤配置 |
| `account_system_client` | 5629 | 账号系统客户端 |
| `activity` | 149637 | 活动总表 |
| `app_feature` | 89 | 应用特性开关 |
| `cloud_file_config` | 286 | 云文件/备份 |
| `dy_data_share` | 7413 | 抖音数据分享 |
| `familyCfg` | 6147 | 家族 |
| `homepage` | 1272 | 首页 |
| `launch_page` | 18568 | 启动页 |
| `lobbyMapArchiveListCfg` | 2108 | 大厅地图存档列表 |
| `modelcreate_cfg` | 12319 | 模型创作 |
| `recharge_cps` | 63 | CPS 充值 |
| `reportSystem` | 308762 | 举报系统 |
| `socailHall` | 946 | 社交大厅 |
| `toolConfig` | 72485 | 工具/导入配置 |

## 分组概览

| 分组 | 数量 | 说明/代表 |
| --- | ---: | --- |
| 活动中心模板 | 104 | `ActCt_*` 活动中心界面模板 |
| 限时活动 | 95 | `Act_*` 限时活动界面/流程 |
| 系统/运营 | 88 | 其余系统/活动配置 |
| 商业化/商城 | 37 | `shop*`、`mall*`、渠道商城、充值/抽奖 |
| 社交/内容 | 32 | 好友、动态、排行、家族、举报、分享 |
| 创作/UGC | 20 | 创作中心、开发者、Mod、工具 |
| 账号/系统 | 20 | 账号、登录、实名、白名单、设置 |
| 家园 | 4 | 家园入口/按钮 |
| Lua hotfix | 3 | `version2_1.61/1.62/1.63`（详见 hotfixes.md） |

## 非活动类逐项说明

> 活动类（`Act_*` / `ActCt_*`）按活动 ID 组织，见下一节；这里列出其余所有 visual config。

| 名称 | 大小 | 分组 | refs | 顶层键/注释 | 用途（推断） |
| --- | ---: | --- | ---: | --- | --- |
| `AIsystem` | 17 | 系统/运营 | 1 | — | 系统/运营配置 |
| `ActivityCenter` | 23779 | 系统/运营 | 12 | ctrl_cfg,def_label,menu1,title_cfg,vertitle_cfg | 活动中心入口/菜单 |
| `ActivityCenterTask` | 187582 | 系统/运营 | 1 | task_conf | 活动中心任务 |
| `ActivityTasks` | 525793 | 系统/运营 | 2 | cfg | 活动任务 |
| `AdComponent` | 12396 | 系统/运营 | 5 | AdComponent | 广告组件 |
| `AppPushNoticeSetCfg` | 244 | 系统/运营 | 11 | main_cfg,cfg1,cfg2,cfg3,cfg4 | 推送通知设置 |
| `AppSafeGuard` | 122 | 系统/运营 | 2 | switch,version_min,photo_cfg | 应用安全防护 |
| `BPConfig` | 1379 | 系统/运营 | 0 | BPConfig | 战令配置 |
| `ComPolicyTestABkeys` | 6783 | 系统/运营 | 24 | list,CreationEnable,periodCnt,lastEdit,enableAssetsInterface | 合规策略 AB 测试键 |
| `ComebackSocial` | 67 | 社交/内容 | 1 | switch,version_min,ab_switch | 回归社交 |
| `CosmicConfig` | 47072 | 系统/运营 | 7 | freight_forbidpros,cosmic_switch,freight_switch | 宇宙/货运开关 |
| `CreateRole` | 4634 | 创作/UGC | 3 | switch,adventurer,random_avart,avart_all,name_switch | 创角 |
| `Create_Center_DevMileStone` | 2657 | 创作/UGC | 0 | list | 创作中心开发者里程碑 |
| `Create_Center_DevQuestionAnswer` | 12890 | 创作/UGC | 0 | list | 创作中心开发者问答 |
| `CreationCenter` | 51777 | 系统/运营 | 44 | level1Keys,level2Keys,list,list_new,list_1 | 创作中心 |
| `CreatorTaskLib` | 6556 | 创作/UGC | 1 | list | 创作者任务库 |
| `DevEmailConfig` | 4741 | 创作/UGC | 0 | email | 开发者邮件 |
| `DevMileStone` | 3133 | 创作/UGC | 2 | list | 开发者里程碑 |
| `DevPermissions` | 23 | 创作/UGC | 1 | — | 开发者权限 |
| `DevQuestionAnswer` | 14126 | 创作/UGC | 1 | list | 开发者问答 |
| `DynamicsTopicHotCfg` | 19724 | 社交/内容 | 0 | token,datas | 动态话题热榜 |
| `EntryToActivity` | 371 | 系统/运营 | 1 | content,rangeTime,minVersion,btnTitle,btnLink | 活动入口 |
| `ExperimentVersion` | 2165 | 账号/系统 | 0 | isOpen,min_ver,countdown,RecommendMapList | 实验版本 |
| `ExperimentVersionMap` | 578 | 账号/系统 | 0 | switch,totalList,smallList | 实验版本映射 |
| `FishingConfig` | 1489 | 系统/运营 | 0 | activitys | 钓鱼活动 |
| `FishingFakeRank` | 200036 | 社交/内容 | 0 | frequency_arr,fish_score,fake_group_list,fake_list | 钓鱼假排行 |
| `FriendDiaryCfg` | 6472 | 社交/内容 | 2 | interactionAbilityList,lvDaysColorArry | 好友日记 |
| `FriendInterAbilityList` | 1090 | 社交/内容 | 0 | list | 好友互动能力 |
| `FriendShipDeclaration` | 1265 | 社交/内容 | 1 | statusTag,likeTag | 友谊宣言 |
| `FriendSystem` | 6314 | 社交/内容 | 3 | partnerLevel_list,relationType_list,posUnlock_list,partnerSpecialUnlock,relationTitle_list | 好友系统 |
| `GH_ActMaps` | 5766 | 系统/运营 | 2 | configs | GH 活动地图 |
| `GameLobby` | 81142 | 账号/系统 | 4 | list,fullSwitch,level1Keys,level2Keys,level3Keys | 游戏大厅 |
| `GiftHallTabConfig` | 292 | 商业化/商城 | 1 | TabConfig | 礼包页签 |
| `HandbookConfig` | 10245 | 系统/运营 | 0 | tasks_cfg,collect_cfg | 图鉴/手册 |
| `InGame_IntertiveBtnConfig` | 82 | 系统/运营 | 2 | btn_showCfg | 局内互动按钮 |
| `MSSeriesPop` | 2638 | 系统/运营 | 1 | seriesCfg | 迷你季系列弹窗 |
| `MapDesShare` | 157 | 社交/内容 | 5 | Switch,ShareCodePrefix,UseLimit,btn_apiids_no | 地图描述分享 |
| `MapRecommendReason` | 799 | 系统/运营 | 1 | id_reason | 推荐理由 |
| `MapRewardByTime` | 376 | 系统/运营 | 0 | ctrl_cfg,main_cfg | 按时间地图奖励 |
| `MapShareKey` | 163 | 社交/内容 | 5 | Switch,ShareCodePrefix,UseLimit,btn_apiids_no | 地图分享口令 |
| `MiniWorks` | 9409 | 系统/运营 | 0 | cfg,level1Keys,noShowApiIds | 迷你工坊 |
| `MiniWorksFrame` | 165939 | 系统/运营 | 10 | list,archive_list,topic_list,roomList,groupList | 迷你工坊框架 |
| `ModAuditCfg` | 212 | 创作/UGC | 2 | ResAuditPassType,ResAuditPassSwitch,ResMachineAduitPass | Mod 审核 |
| `ModMarkCfg` | 9097 | 创作/UGC | 0 | MarkCfg,ExportSyncEmailList | Mod 标记 |
| `MultimediaAlbumTags` | 2043 | 系统/运营 | 5 | class_def,tags_com,tags_mediaType_3_2 | 相册标签 |
| `MultimediaSpreadCfg` | 1341 | 系统/运营 | 1 | spreadList | 多媒体传播 |
| `NationalCreateFestival` | 1520 | 创作/UGC | 0 | picsList,time,stageUrl,jumpInfo,activityIsOpen | 全民创作节 |
| `NewBieGuide1220` | 568 | 系统/运营 | 8 | guideMap,guideV2 | 新手引导 1220 |
| `NewbieGuide0628` | 2700 | 系统/运营 | 2 | swith_skip,list_mapType | 新手引导 0628 |
| `PartnerLevelPrivileges` | 1146 | 系统/运营 | 1 | privilege_list,privilege_rewad | 伙伴等级特权 |
| `PersonalCSRoomCfg` | 190 | 系统/运营 | 0 | white,black | 个人 CS 房间 |
| `PlayerCenter` | 216 | 系统/运营 | 9 | samedressSwitch,playcenterV2Switch,upload_head_click_switch | 个人中心 |
| `PreinstallRoomName` | 3721 | 系统/运营 | 2 | list | 预装房间名 |
| `PushMessage` | 1809 | 系统/运营 | 0 | strategycfg | 推送消息 |
| `RankSystemCfg` | 4886 | 社交/内容 | 2 | cfgs | 排行榜 |
| `ResV2GoodsTags` | 6131 | 系统/运营 | 5 | class_def,tags_rtype_9,tags_com,tags_rtype_25,tags_rtype_26 | 资源商品标签 |
| `ReviewItem` | 1961 | 系统/运营 | 0 | list | 审核条目 |
| `ReviewRelation` | 4255 | 系统/运营 | 1 | ReviewRelation | 审核关系 |
| `ReviewSet` | 25 | 系统/运营 | 1 | ReviewContent | 审核规则 |
| `SensitiveWordsReplace` | 230 | 系统/运营 | 3 | mood,dynamicscomment,articlecomment,mapcomment,maprecommendation | 敏感词替换 |
| `SettingItem` | 13185 | 账号/系统 | 3 | list | 设置项 |
| `ShareCode` | 36290 | 社交/内容 | 8 | singlecfg,keywordscfg,novice,contact,brithdadcfg | 分享码 |
| `SocialPlay` | 10541 | 社交/内容 | 3 | switch,version_min,apiids_no,show_enterance_list,currency_type | 社交玩法 |
| `StreamerMapShare` | 4421 | 社交/内容 | 4 | array | 主播地图分享 |
| `UnFilterCfg` | 91 | 系统/运营 | 3 | dynamics | 免过滤配置 |
| `UnlockRiderCostDef` | 114737 | 系统/运营 | 2 | UnlockRiderCostDef,recycle_rider_fragment,white_uin,popCfg,has_food | 坐骑解锁与回收 |
| `VIPBuy` | 29 | 商业化/商城 | 2 | open_protocol | VIP 购买 |
| `VersionInfomation` | 6953 | 账号/系统 | 2 | cfg | 版本信息 |
| `VersionIntroduce` | 753 | 账号/系统 | 0 | enterRes,switch,mini_version,versionInfos | 版本介绍 |
| `ViewJump` | 21201 | 系统/运营 | 0 | list | 界面跳转 |
| `WhiteList` | 3166 | 账号/系统 | 2 | List | 白名单 |
| `WorkSpaceBanner` | 213 | 系统/运营 | 1 | bannerArr,time | 工作台 Banner |
| `account_social_conf` | 872 | 社交/内容 | 0 | slot_conf,social_conf_list,qb_conf_list | 账号社交配置 |
| `account_system` | 49752 | 账号/系统 | 0 | login_apiid_conf,login_uin_conf,login_limit_uin | 账号系统 |
| `account_system_client` | 5629 | 账号/系统 | 3 | captcha,man_machine_conf,link_find_account_cfgs,man_machine_conf_login,strong_apiid_list | 账号系统客户端 |
| `account_system_login` | 153 | 账号/系统 | 0 | write_off | 账号登录写销 |
| `activity` | 149637 | 系统/运营 | 30 | activity | 活动总表 |
| `activity_center_whitelist` | 213 | 账号/系统 | 0 | whitelist | 活动中心白名单 |
| `activity_lottery_mod1` | 13881 | 商业化/商城 | 0 | lottery_mod1 | 活动抽奖模块 1 |
| `activity_lottery_mod2` | 41988 | 商业化/商城 | 15 | lottery_mod2 | 活动抽奖模块 2 |
| `activity_lottery_mod3` | 1802 | 商业化/商城 | 1 | lottery_mod3 | 活动抽奖模块 3 |
| `actorAction` | 1388 | 系统/运营 | 3 | actionEnumList,controlSwitch,commonAction | 角色动作 |
| `add_items_limit` | 259 | 系统/运营 | 0 | cfg | 加物品限制 |
| `advert_limit_cfg` | 2980 | 系统/运营 | 0 | limit_cfg,uin_whitelist | 广告限制 |
| `anchor_coop` | 12919 | 系统/运营 | 0 | ROOT,MAPS,SKIN_PRIZE,TURN_TABLE,GRANT_PRIZE | 主播合作 |
| `anniv_celeb_10th` | 461 | 系统/运营 | 0 | task_cfg,control,task_list | 十周年庆典 |
| `anniv_celeb_new` | 457 | 系统/运营 | 0 | control,task_cfg,task_list | 周年庆典 |
| `app_feature` | 89 | 账号/系统 | 1 | CacheFileIndexSwitch | 应用特性开关 |
| `app_jump_cfgs` | 1041 | 系统/运营 | 1 | list | 应用跳转 |
| `back20251030` | 6072 | 系统/运营 | 1 | cfg | 回归活动 20251030 |
| `background_config` | 37434 | 系统/运营 | 3 | conf | 背景配置 |
| `battlepass_2026` | 280548 | 系统/运营 | 2 | cfg | 2026 战令 |
| `bilibili_shop` | 175437 | 商业化/商城 | 0 | erp_list | Bilibili 渠道商城 |
| `bp_gift_box` | 17 | 商业化/商城 | 0 | conf | 战令礼盒 |
| `channelPack` | 1174 | 系统/运营 | 0 | list | 渠道包 |
| `channel_operation` | 579 | 系统/运营 | 0 | array_operation | 渠道运营 |
| `city_invite_activity` | 1860 | 社交/内容 | 0 | common,inviter_normal_reward,inviter_special_reward,invitee_reward | 城市邀请活动 |
| `cloud_file_config` | 286 | 系统/运营 | 3 | backup_conf,creator_capacity | 云文件/备份 |
| `consume_config` | 74 | 商业化/商城 | 0 | config | 消耗配置 |
| `cost_call_back` | 4722 | 系统/运营 | 0 | call_back_cfg | 消耗回调 |
| `createcenterH5` | 23 | 创作/UGC | 1 | — | 创作中心 H5 |
| `createcenterH5GuidelineList` | 5760 | 创作/UGC | 1 | — | 创作中心 H5 指引列表 |
| `createcenterH5InformationList` | 11333 | 创作/UGC | 1 | — | 创作中心 H5 信息列表 |
| `createcenterH5JumpUrl` | 788 | 创作/UGC | 1 | ruleJumpUrl,informationJumpUrl,guidelineJumpUrl,devQAJumpUrl,devMileStoneJumpUrl | 创作中心 H5 跳转 |
| `createcenterH5YellowBanner` | 3 | 创作/UGC | 0 | — | 创作中心 H5 黄条 |
| `crystal_treasures` | 95259 | 商业化/商城 | 2 | cfg,white_uins,buy_lottery,own_exchange_score,reclaim_cfg | 水晶宝库 |
| `developer_mapshop` | 122 | 商业化/商城 | 1 | num_limit_cfg,time_limit_cfg | 开发者地图商店 |
| `discount_skin` | 8483 | 系统/运营 | 3 | discount_config | 折扣皮肤 |
| `display_board_video` | 36 | 系统/运营 | 6 | string_1667446647787x0 | 展示板视频 |
| `diy_activity_pay` | 8640 | 商业化/商城 | 0 | conf | DIY 活动支付 |
| `diy_product` | 62399 | 商业化/商城 | 2 | ApiidLimit,ctrl_cfg,product_list,payModeCfgs,IOS_SAND_BOX | DIY 商品 |
| `doudian_shop` | 175437 | 商业化/商城 | 0 | erp_list | 抖店渠道商城 |
| `douyin_shop` | 521 | 商业化/商城 | 0 | ctrl_cfg,item_cfg | 抖音渠道商城 |
| `draw_discount` | 4963 | 系统/运营 | 1 | gift | 抽奖折扣 |
| `dy_data_share` | 7413 | 社交/内容 | 1 | list,conds | 抖音数据分享 |
| `dynamics` | 291159 | 社交/内容 | 7 | super_uin_list,black_uin_list,work_uin_list,hyperlink_uin_list,offical_uin_list | 动态 |
| `dynamics_auth_system` | 1602 | 社交/内容 | 1 | auth_config | 动态认证 |
| `dynamics_avtactivity` | 134 | 社交/内容 | 3 | ctrl_cfg,topic_id | 动态装扮活动 |
| `emoji_system` | 8771 | 系统/运营 | 1 | emojis | 表情系统 |
| `evaluate` | 3010 | 社交/内容 | 8 | strDesc,show_limit,posting_tag,day_calc_rule,total_calc_rule | 评价 |
| `familyCfg` | 6147 | 社交/内容 | 7 | joinmaxnum,createlevel,activeHelp,numHelp,nameModifyLimit | 家族 |
| `features` | 17 | 账号/系统 | 0 | — | 特性开关 |
| `forge` | 6049 | 系统/运营 | 0 | ctrl_cfg,level_cfg,shop_cfg,reward_cfg,rand_cfg | 锻造 |
| `geetest_blending_mode` | 7535 | 创作/UGC | 0 | array_conf | 验证码混合模式 |
| `give_gift_config` | 2724 | 商业化/商城 | 0 | gift,ctrl_cfg,tab_cfg | 赠送礼包 |
| `goods_select` | 174 | 系统/运营 | 0 | goods_select,goods_topic | 商品选择 |
| `homebtn_checkcfg` | 260 | 家园 | 1 | cfg | 首页按钮检查 |
| `homeland` | 551 | 家园 | 3 | PushSwitch,min_ver,BlockedApiID | 家园入口 |
| `homepage` | 1272 | 家园 | 2 | template,whiteList,mapId,ani_list | 首页 |
| `horsePreview` | 11434 | 系统/运营 | 2 | cardList,ctrl | 坐骑预览 |
| `huawei_shop` | 1994 | 商业化/商城 | 0 | ctrl_cfg,mail_info,shop_list | 华为渠道商城 |
| `identity_auth2s` | 3519 | 账号/系统 | 0 | recharge_cfg,apiids,game_cfg,apiids_update | 实名认证 |
| `indentures` | 4142 | 社交/内容 | 2 | trial_max_count,trial_map_id,exam_map_id,be_teacher_f_time,apply_timeout | 师徒 |
| `inviteNewPlayer` | 915 | 社交/内容 | 1 | cfg | 邀请新玩家 |
| `ip_control_v2` | 65 | 系统/运营 | 0 | black | IP 控制 |
| `item_callback` | 4681 | 系统/运营 | 0 | list | 物品回调 |
| `items` | 14 | 系统/运营 | 6 | — | 物品占位 |
| `ks_shop` | 175437 | 商业化/商城 | 0 | erp_list | 快手渠道商城 |
| `launch_page` | 18568 | 账号/系统 | 2 | act_template_id,notices,rank_system_switch,gpm_crash_report_switch,fguimgr_switch | 启动页 |
| `lightchase_dreams` | 46788 | 系统/运营 | 3 | lottery_switch,old_lottery_close_timestamp,reclaim_cfg,buy_lottery,cfg | 追光梦境抽奖 |
| `limit_time_lottery` | 2159 | 商业化/商城 | 1 | ticket_cfg | 限时抽奖 |
| `lobbyMapArchiveListCfg` | 2108 | 账号/系统 | 8 | isOpen,calculationParam,workTimeToTexts,nonWorkText,dataList | 大厅地图存档列表 |
| `lotteryProcessOptimize` | 21 | 商业化/商城 | 3 | switch | 抽奖流程优化 |
| `mall_avt_lottery` | 27190 | 商业化/商城 | 3 | avt_lottery_cfg,public_cfg | 商城装扮抽奖 |
| `mall_exchange` | 15344 | 商业化/商城 | 1 | cfg | 商城兑换 |
| `mall_give` | 3139 | 商业化/商城 | 1 | give,demand | 商城赠送 |
| `mapReportConfig` | 207 | 社交/内容 | 0 | mapReportLimitConfig,RecommendLimitConfig,emailTextConfig | 地图举报 |
| `mapTags` | 456 | 系统/运营 | 2 | list | 地图标签 |
| `map_check_config` | 272 | 系统/运营 | 1 | game,archive,private_recruit | 地图检查 |
| `mediaShareCfg` | 1931 | 社交/内容 | 1 | cfgs | 媒体分享 |
| `mini_season` | 768969 | 系统/运营 | 4 | cfg | 迷你季主配置 |
| `mini_season_cards` | 66564 | 系统/运营 | 1 | card_list,card_pack_config,week_rewards,gift_limit,cd_cost_id | 迷你季卡 |
| `mini_season_rank` | 90674 | 社交/内容 | 1 | rank_cfg | 迷你季排行 |
| `mini_vip_recharge` | 1259 | 商业化/商城 | 0 | minicoin_recharge_conf,white_uin_list,minicoin_recharge_virtual_conf | 迷你 VIP 充值 |
| `minicodexiaoyuan` | 1528 | 系统/运营 | 0 | list | 迷你码校园 |
| `minidou_lottery` | 17294 | 商业化/商城 | 2 | minidou_lottery_cfg | 迷你豆抽奖 |
| `miniwordWeb` | 142 | 系统/运营 | 0 | qcode | MiniWord Web |
| `mobpush_config` | 23 | 系统/运营 | 0 | — | 推送配置 |
| `modelBgAnim_cfg` | 654 | 创作/UGC | 1 | modelCfg_list | 模型背景动画 |
| `modelcreate_cfg` | 12319 | 创作/UGC | 5 | modelCfg | 模型创作 |
| `mood_config` | 15269 | 系统/运营 | 2 | conf | 心情配置 |
| `new_give_gift_config` | 14547 | 商业化/商城 | 2 | gift,ctrl_cfg,tab_cfg | 新版赠送礼包 |
| `painted_eggshell` | 17 | 系统/运营 | 1 | list | 彩蛋壳 |
| `pay_black_list` | 718 | 商业化/商城 | 0 | list | 支付黑名单 |
| `pc_validation` | 2727 | 系统/运营 | 0 | white_uin_list | PC 验证 |
| `pdd_shop` | 175437 | 商业化/商城 | 0 | erp_list | 拼多多渠道商城 |
| `platformLevel` | 54082 | 系统/运营 | 2 | archive_list,privilege_list,levelExp_list,task_list | 平台等级 |
| `posting_lottery` | 4590 | 商业化/商城 | 3 | cfg | 发帖抽奖 |
| `present_limit` | 1708 | 系统/运营 | 1 | conf | 赠送限制 |
| `promo_gift` | 51 | 商业化/商城 | 1 | mall_promo_gift | 促销礼包 |
| `rank` | 177 | 社交/内容 | 10 | boolean_open,boolean_jump,string_jump_url | 排行 |
| `recharge_cps` | 63 | 商业化/商城 | 2 | recharge_cfgs | CPS 充值 |
| `recommend_homepage` | 513807 | 家园 | 3 | version_min,topic,roundswitch | 推荐首页 |
| `refinerecharge` | 36696 | 商业化/商城 | 1 | cfg | 充值配置 |
| `reportSystem` | 308762 | 社交/内容 | 3 | arrInfos,bolOpen | 举报系统 |
| `report_check` | 3245 | 社交/内容 | 0 | tcc,normal | 举报检查 |
| `report_system` | 6761 | 社交/内容 | 1 | list,cfgs | 举报系统 |
| `risk_account_cfg` | 135 | 账号/系统 | 0 | test_list_uin,func_open,white_list_uin | 风险账号 |
| `setting` | 71218 | 账号/系统 | 12 | first_menu,item,show_suggestion,show_account,show_customer | 设置 |
| `shenjiaoapp` | 20 | 系统/运营 | 0 | — | 神角 App |
| `shop` | 144322 | 商业化/商城 | 84 | list,min_version,switch,no_appids,version_min | 商城 |
| `shopSkin` | 127213 | 商业化/商城 | 1 | skinList,skinClass,previewSwitch,avtshields,bb_20_animation | 商城皮肤 |
| `shop_skinLib` | 1706 | 商业化/商城 | 12 | AvtRecommend,recommendExts,tempHeadPic | 商城皮肤库 |
| `shop_traffic_drive` | 5498 | 商业化/商城 | 1 | shop_traffic_drive | 商城流量驱动 |
| `shop_welfare_page` | 603 | 商业化/商城 | 1 | probability_tip | 商城福利页 |
| `skinPreview` | 130701 | 系统/运营 | 3 | iconList,cardList | 皮肤预览 |
| `skin_painting` | 2525 | 系统/运营 | 1 | painting_icon | 皮肤绘绘 |
| `socailHall` | 946 | 系统/运营 | 2 | startTime,endTime,mapList,socialTittle,isOpen | 社交大厅 |
| `socialShareCfg` | 635 | 社交/内容 | 1 | week_cfg,cfgs | 社交分享 |
| `social_create_config` | 29 | 社交/内容 | 0 | — | 社交创建 |
| `speech_frequency_alarm` | 102 | 系统/运营 | 0 | speech_frequency_alarm | 语音频率告警 |
| `star_plan_label` | 9560 | 系统/运营 | 0 | LABEL_JOBS,DAY_JOBS,EMAIL,LABEL_MAIL,AUTO_LABEL_MAIL | 星计划标签 |
| `tb_shop` | 175437 | 商业化/商城 | 0 | erp_list | 淘宝渠道商城 |
| `test` | 115 | 系统/运营 | 24 | string_1650767663022x0 | 测试配置（可能过时） |
| `testcode` | 41 | 系统/运营 | 0 | string_1636163863209x0 | 测试代码配置（可能过时） |
| `testuse` | 340 | 系统/运营 | 0 | testArray,string_1693986063494x0,string_1730784251043x0,multilinetext_1730784253162x0,number_1730784254980x0 | 测试用配置（可能过时） |
| `title_manager` | 38825 | 系统/运营 | 1 | title_list,title_typeList,title_customStyleList | 称号管理 |
| `toolConfig` | 72485 | 创作/UGC | 10 | uin_list,super_uin_list,version_min,defaultCanImportPackage,suggest_list | 工具/导入配置 |
| `version2_1.61` | 4656743 | Lua hotfix | 0 | ver_list,install,version_min,version_max,Service | 1.61 版 Lua 热更候选 |
| `version2_1.62` | 90424 | Lua hotfix | 0 | ver_list,version_min,version_max,install | 1.62 版 Lua 热更（当前生效） |
| `version2_1.63` | 472 | Lua hotfix | 0 | --20230628 wangyu 旧版本玩家悦享卡任务弹窗显示bug修复 | 1.63 版 Lua 热更候选 |
| `version_blank_list` | 17 | 账号/系统 | 0 | list | 版本空名单 |
| `white_ip` | 122 | 账号/系统 | 0 | white_ip_list | IP 白名单 |
| `wordwall_ban` | 755 | 系统/运营 | 0 | ban_info | 词墙封禁 |

## 活动类

### 活动中心模板 104 个

`ActCt_*` 只含 `template` 键，是活动中心（ActivityCenter）的动态页签/模板。按活动中心配置决定显示，旧 ID 不一定在 1.62 活动表中启用。

```text
ActCt_1, ActCt_2, ActCt_3, ActCt_4, ActCt_5, ActCt_6, ActCt_7, ActCt_8, ActCt_11, ActCt_12, ActCt_13, ActCt_14, ActCt_15, ActCt_16, ActCt_17, ActCt_18, ActCt_19, ActCt_20, ActCt_21, ActCt_22, ActCt_23, ActCt_24, ActCt_25, ActCt_26, ActCt_27, ActCt_28, ActCt_29, ActCt_30, ActCt_31, ActCt_32, ActCt_33, ActCt_34, ActCt_35, ActCt_36, ActCt_37, ActCt_38, ActCt_40, ActCt_41, ActCt_42, ActCt_43, ActCt_44, ActCt_45, ActCt_46, ActCt_47, ActCt_48, ActCt_50, ActCt_51, ActCt_52, ActCt_53, ActCt_54, ActCt_55, ActCt_56, ActCt_57, ActCt_58, ActCt_59, ActCt_60, ActCt_61, ActCt_62, ActCt_63, ActCt_64, ActCt_65, ActCt_66, ActCt_67, ActCt_68, ActCt_69, ActCt_70, ActCt_73, ActCt_75, ActCt_76, ActCt_77, ActCt_79, ActCt_80, ActCt_81, ActCt_82, ActCt_83, ActCt_84, ActCt_85, ActCt_86, ActCt_87, ActCt_88, ActCt_90, ActCt_91, ActCt_92, ActCt_93, ActCt_94, ActCt_96, ActCt_97, ActCt_98, ActCt_99, ActCt_100, ActCt_101, ActCt_102, ActCt_103, ActCt_104, ActCt_105, ActCt_106, ActCt_107, ActCt_108, ActCt_109, ActCt_110, ActCt_111, ActCt_112, ActCt_113, ActCt_114
```

### 限时活动 95 个

`Act_*` 是限时活动界面/流程配置；具体名称、时间窗和入口由活动总表/服务端决定。当前 1.62 的新活动可从 `Act_148`、`Act_149`、`ActCt_112`–`ActCt_114` 等附近看到；更早 ID 多为历史活动，仍留在索引中不代表当前启用。

```text
Act_Advert, Act_AlipayRedPack, Act_AutumnMenu, Act_Custom, Act_PopView, Act_Sift, Act_SummerMenu, Act_Welfare, Act_36, Act_37, Act_38, Act_39, Act_40, Act_41, Act_42, Act_43, Act_44, Act_45, Act_46, Act_47, Act_49, Act_50, Act_51, Act_52, Act_53, Act_54, Act_55, Act_57, Act_58, Act_59, Act_60, Act_66, Act_68, Act_69, Act_71, Act_72, Act_74, Act_78, Act_80, Act_82, Act_83, Act_84, Act_85, Act_86, Act_87, Act_88, Act_89, Act_90, Act_91, Act_92, Act_93, Act_94, Act_95, Act_96, Act_97, Act_98, Act_99, Act_102, Act_104, Act_105, Act_106, Act_108, Act_112, Act_117, Act_118, Act_120, Act_121, Act_123, Act_124, Act_125, Act_127, Act_128, Act_129, Act_130, Act_131, Act_132, Act_133, Act_136, Act_137, Act_138, Act_139, Act_140, Act_141, Act_142, Act_143, Act_144, Act_145, Act_146, Act_147, Act_148, Act_149, Act_1005, Act_1006, Act_1009, Act_1010
```

## 过时/低作用项

- `test`、`testcode`、`testuse` 是测试配置，名称即用途，可能随时失效。
- 旧 `Act_*` / `ActCt_*`：活动结束后代码与配置仍留在 `configIndex`，但不代表 1.62 当前启用；以活动总表/服务端开关为准。
- `version2_1.61` / `version2_1.63` 是其他版本的 Lua 热更候选，当前 1.62 不加载；`version2_1.62` 才是当前生效文件，详见 [hotfixes.md](hotfixes.md)。
- `AIsystem`、`features`、`items` 等小于 32 B 的条目是开关/占位，不宜当作完整配置。
- 本文的“用途”由名称、顶层键和 1.62 代码引用推断；没有服务端活动表时无法确认具体活动是否启用。
