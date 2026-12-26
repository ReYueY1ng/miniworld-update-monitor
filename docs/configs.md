# Config 配置文件说明

快照: 2026-12-25，来源 `get_cf_info` 的稳定 16 位 md5 项（94 个）。`configIndex`、`_speed_zip_` 因多后端轮换不在此表。

`client_refs` 是对 1.62 反编译 Lua 中字符串引用的粗略计数；0 表示未直接检索到同名引用，**不等于未使用**（很多表由数据表/服务端/活动参数驱动）。完整逐项数据见 [config-index.csv](config-index.csv)。

## 版本/热更

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `version` | 204327 | 10 | _file_desc_,s7_V2,BusinessRealNameSwitch,partnerCfg,switch | 客户端总配置（实名、版本、网络、最佳拍档等） |
| `version2` | 4722813 | 8 | ver_list,install,version_min,version_max,Service | 官方 Lua 热更 fallback 合集 |
| `version2_sec` | 6297098 | 0 | — | version2 安全/校验变体 |
| `version_sec` | 272450 | 0 | — | version 安全/校验变体 |

## 家园/宠物

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `HomeAnimalDef_xls` | 2534 | 0 | AnimalSeedID,AwardPackID,ChildMonsterID,ExpMax,ExpMin | 家园动物成长、产出与饲料定义 |
| `HomeBuildDef_xls` | 663 | 0 | Add,BuildID,BuildSize,CostItemID,CostItemNum | 家园建造/扩建消耗 |
| `HomeConstantDef_xls` | 734 | 0 | ID,Value,desc,remark | 家园常量（等级、数值、说明） |
| `HomeCraftDef_xls` | 55702 | 0 | CostNum,CostType,ExpMax,ExpMin,ItemID | 家园合成配方与材料 |
| `HomeCropsChangeDef_xls` | 46 | 0 | ChangeID,ChangeNumLimit | 家园作物变异规则 |
| `HomeCropsDef_xls` | 17708 | 0 | AwardPackID,ChangeID,ChangeProb,CropsBlockID,CropsSeedID | 家园作物种植、收获与变异 |
| `HomeDrawDef_xls` | 3570 | 0 | AddUpNum,BeginTime,Cover,Description,EndTime | 家园抽奖活动 |
| `HomeFarmDef_xls` | 3791 | 0 | CostItemID,CostItemNum,CostNum,CostType,FarmlandID | 农田升级与消耗 |
| `HomeFoolQualityDef_xls` | 74742 | 0 | FoolID,FoolName,HearthLevel,ID,Item | 家园炉火/品质定义 |
| `HomeItemDef_xls` | 887429 | 0 | AreaSize,Brand,Function,FunctionNum,HandBookScore | 家园物品与家具定义（大表） |
| `HomeItemUnlockAwardDef_xls` | 1593 | 0 | GroupID,ItemID,ItemNum,SaveSeat | 家园物品解锁奖励 |
| `HomeItemUnlockDef_xls` | 59480 | 0 | CostItemID,CostNum,CostPlace,CostType,GainNum | 家园物品解锁条件与消耗 |
| `HomeLvDef_xls` | 2707 | 0 | AwardPackID,Exp,HomeLv,PetNum,StringID | 家园等级经验与奖励 |
| `HomeMysticalDef_xls` | 229 | 0 | AppearProb,Desc,Icon,MysticalLv,NpcID | 家园神秘事件/神秘商人 |
| `HomePackDef_xls` | 114693 | 0 | AwardPackID,Item,Remarks,RewardMode,SubPackID | 家园奖励包/礼包 |
| `HomePrayOpenDef_xls` | 79 | 0 | AppearCD,AppearProb,ID,RandomCD | 家园祈福开放概率 |
| `HomePrayTypeDef_xls` | 1136 | 0 | GrowthTime,MatureTime,Odds,Open,PrayID | 家园祈福类型与产出 |
| `HomeRanchDef_xls` | 606 | 0 | CostItemID,CostItemNum,CostNum,CostType,NeedHomeLv | 牧场升级与消耗 |
| `HomeTaskDef_xls` | 462420 | 0 | ID,Location_x,Location_y,Location_z,PlotID | 家园任务定义 |
| `HomeTaskDifficultRateDef_xls` | 546 | 0 | challenge_rate,complex_rate,level,simple_rate,task_type | 家园任务难度权重 |
| `HomeTraderDef_xls` | 170433 | 0 | CostItemID,CostNum,CostType,ItemID,Name | 家园商人交易与限购 |
| `PetDef_xls` | 545125 | 0 | BaseLuckMax,BaseLuckMin,BaseSpeedMax,BaseSpeedMin,BaseStaminaMax | 宠物基础属性 |
| `PetEventDef_xls` | 8260 | 0 | Desc,EventID,Icon,MissionFunction,MissionFunctionNum | 宠物事件/任务 |
| `PetEventPackDef_xls` | 1705 | 0 | Event,EventPackID | 宠物事件包 |
| `PetExploreDef_xls` | 6864 | 0 | AwardDesc,BaseTime,ExploreEXP,ExploreMapID,Luck | 宠物探险地图与奖励 |
| `PetNumDef_xls` | 51 | 0 | CostNum,CostType,ID | 宠物数量/购买消耗 |
| `PetSkillDef_xls` | 4163 | 0 | Desc,Function,Icon,Name,SkillFunctionNum | 宠物技能 |
| `PetSkillPackDef_xls` | 30133 | 0 | PackID,Skill | 宠物技能包 |

## 商业化/商城

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `business_advert_config` | 6958 | 2 | NewAdSystem,IsUseUinList,UinList,NewAdReportSystem,version_min | 商业广告系统开关与上报 |
| `business_def` | 13888 | 2 | battle_end_playmate_list,apiids,uiscene_playmate_list,activity_config,appid | 商业化总开关、白名单与陪玩配置 |
| `business_general_config` | 535569 | 2 | — | 商业化通用配置 |
| `business_item_list` | 3358381 | 0 | — | 商业化道具清单 |
| `business_mall_config` | 921633 | 3 | — | 商城配置 |
| `business_painting` | 1778686 | 2 | — | 商业化绘卷/皮肤展示 |
| `business_welfare_config` | 1419582 | 3 | — | 商业福利配置 |
| `gift_config` | 50889 | 0 | Presented,Condition6,Condition7,Order,Sel_configs1 | 赠送与礼包条件 |
| `goods_config_app` | 118123 | 0 | — | 应用内购商品映射 |
| `minidian_config` | 131343 | 4 | buyToBottom,TabId,EndTime,ItemName,Cost | 迷你点商城 |
| `minidian_lottery` | 112759 | 4 | version_min,price,red_spot,notify,status | 迷你点抽奖 |
| `res_shop_topic` | 504229 | 1 | topic,first_page,static,loop | 商城专题页 |
| `shop_config` | 399414 | 3 | --{{{ \| --{{{ | 商城主配置 |
| `shop_config2` | 122519 | 3 | SkinDetailsPageJump,diy_header,apiids_no,button_order,share_cfg | 商城二级开关、反外挂与分享 |
| `shop_config_app` | 8645 | 0 | products_to_fee_id_config,iOS_Product_Pre,iOS_Product_ID,HW_Product_ID,OFCIAL_Product_ID | 商城应用内购商品 |
| `treasure_chest_config` | 2070 | 0 | cost,probability,itemList,isPublic,fragment_exchange | 宝箱抽奖 |

## 外观/装扮

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `avatar3d_all_inc_config` | 722 | 0 | — | 3D 装扮整体增量配置 |
| `avatar3d_part_config` | 180516 | 0 | — | 3D 装扮部件配置 |
| `skin3d_all_inc_config` | 4600 | 0 | — | 3D 皮肤整体增量配置 |
| `skin3d_config` | 35242 | 0 | — | 3D 皮肤配置 |

## 活动/运营

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `advert_config` | 148165 | 4 | new_npc_list,festivalTimes,BeginTime,festivalActivities,active | 活动广告轮播与节日活动 |
| `back_config` | 4578 | 0 | lost_day,mission_day,show_day,mail,progress | 冒险归来/回归活动 |
| `battle_pass` | 32466 | 0 | Reward,Level,Draw,ChallengeMission,Mission | 战令主配置 |
| `battle_pass2` | 496273 | 0 | — | 战令扩展配置 |
| `birthday` | 3416 | 2 | policyHint,unauth_count,duration | 生日活动 |
| `concert` | 2230 | 0 | onshow,version_min,activity_key,user_task_key,apiids | 演唱会活动 |
| `cooperation` | 6 | 0 | — | 渠道合作占位文件（6B） |
| `fine_advert_config` | 676696 | 1 | apiids,pic2,tag_txt,tag_color,action_button | 精细广告位配置 |
| `fqa` | 10153 | 2 | -- market activity  utf-8 \| --常见问题类 | 常见问题 |
| `garden` | 109602 | 10 | version_min,IconId,end_time,pay_one_itemid,pay_ten_itemid | 花园/建模展示活动 |
| `homepage` | 19589 | 2 | pic_list,online_game_list,recomment,title,map_list | 首页轮播与推荐 |
| `loading_notice` | 5 | 0 | — | 加载公告占位文件（5B） |
| `manor_config` | 5723 | 2 | manor_client,manor_ver,manor_server,stray,gift | 庄园/图鉴解锁 |
| `map_topic` | 166663 | 2 | txt2,title,pic1,lang,pic2 | 地图专题 |
| `mission` | 176036 | 2 | control,duration,versionMin,type,auto | 新手任务 |
| `msgcenter_channel` | 614 | 2 | — | 消息中心频道 |
| `player_report` | 71651 | 3 | --utf8-- \| --参数配置 | 举报配置 |
| `room_topic` | 4410 | 0 | map_list | 房间置顶/推荐 |
| `rotate_config` | 7304 | 0 | startTime,endTime,closeTime,jump,map | 轮播/开屏时间表 |
| `social_scene_config` | 3383 | 2 | room_destory_time,percreate_map_cnt,allow_min_version,phrase_list | 社交场景与房间创建 |
| `start_announcement` | 6 | 0 | — | 开屏公告占位文件（6B） |
| `start_notice` | 10582 | 1 | id,txt,brief,notice_by_time,notice_select | 登录公告 |
| `sysmsg_config` | 401 | 0 | — | 系统消息 |
| `teamup_map` | 859 | 2 | --推荐地图列表 | 组队推荐地图 |
| `title_config` | 1857 | 0 | — | 称号配置 |
| `tongji` | 106 | 3 | action_id,list_701 | 上报屏蔽列表 |

## 渠道

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `7k7k` | 1218 | 2 | title | 7k7k 渠道活动/标题配置 |
| `qq_blue` | 3706 | 2 | title | QQ 蓝钻渠道配置 |
| `qq_member` | 855 | 2 | title | QQ 会员渠道配置 |
| `qq_yellow` | 3725 | 2 | title | QQ 黄钻渠道配置 |

## 系统/其他

| 配置 | 大小 | client_refs | 顶层键/注释 | 作用 |
| --- | ---: | ---: | --- | --- |
| `black_tools` | 5247 | 2 | list,checkversion,PC_List,PC_Contents | 反外挂/黑名单工具 |
| `cloud_server` | 8886 | 4 | switch_rotation,switch_dig_cost | 云服开关、移速/飞天检测 |
| `creator_data_config` | 1588 | 3 | map_list | 创作者/地图数据 |
| `ma_apiid1` | 7583 | 2 | xianqian,title,txt1,txt2,txt3 | 渠道活动页/API 配置 |
| `ma_config` | 142365 | 3 | baoku,weekend_gift,apiids,onoff,share_text_prefix | 广告福利与分享 |
| `mini_studio` | 27469 | 0 | Login_list_switch,Plugin_switch,upload_list_switch,Version_Announcement | 迷你工作室开关与公告 |
| `plugin` | 8873 | 5 | apk_packs,title | 插件/内置包 |
| `role_skill_config` | 24549 | 4 | — | 角色技能 |
| `server_filter` | 104058 | 3 | — | 服务器过滤/敏感词 |
| `server_filter_3` | 8 | 0 | — | 服务器过滤占位文件（8B） |
| `trigger_config` | 70510 | 5 | minicode,methods | 触发器/迷你码 |
| `ugc_config` | 111015 | 3 | import_model_primitive_limit,omod,obj,The_original_development_entrance,open | UGC/高级创造配置 |

## 轮换/运行时键

- `configIndex`：visual config 索引与 `version2_<major.minor>` 选择器；md5 在多后端之间轮换，不纳入下载索引/仓库提交，详见 [visual-configs.md](visual-configs.md) 和 [hotfixes.md](hotfixes.md)。
- `_speed_zip_`：加速包 zip，md5 同样轮换；本地会下载但 `.gitignore` 不提交。

## 空/占位文件

以下文件只有几字节，实质是开关/占位，当前版本不起配置作用：`cooperation` (6B)、`loading_notice` (5B)、`server_filter_3` (8B)、`start_announcement` (6B)。

## 时效性

- `version` / `version2` / `*_sec` 是版本与热更配置；`version2` 的详细条目见 [hotfixes.md](hotfixes.md)。
- 活动/运营配置（生日、演唱会、花园、回归等）只在对应活动/时间窗内有效，活动结束后保留文件不代表仍生效。
- 名称中的 `_xls` 是策划表导出后的 Lua 表，字段可能随版本增删；以当前客户端 1.62.0 dump 为准。
