 {
  modelCfg = {
    {
      viewname = 'HomePageAutoGen',
      viewdes = '游戏首页',
      model_params = {
        {
          node_name = 'ld_role',
          rotateAngle = -10,
          actorPosition = '0,-100,250',
          cameraLookAt = '0,50,-450,0,30,0',
        },
      },
    },
    {
      viewname = 'CreateRoleAvatarAutoGen',
      viewdes = '创角界面',
      model_params = {
        {
          node_name = 'Model3D',
          scale = 0.8,
        },
        {
          node_name = 'Model3D2',
          scale = 0.9,
          actorPosition = '0,-18,0',
        },
      },
    },
    {
      viewname = 'BPMissionAutoGen',
      viewdes = '悦享卡任务',
      model_params = {
        {
          node_name = 'loader_model',
          showType = '1',
        },
      },
    },
    {
      viewname = 'StoreCommonGainBoxAutoGen',
      viewdes = '恭喜获得公用弹框',
      model_params = {
        {
          node_name = 'm1_Model3D',
          scale = 1,
          actorPosition = '0,-10,130',
        },
        {
          node_name = 'm1_Model3D',
          showType = '6',
          scale = 0.6,
          actorPosition = '0,90,0',
        },
        {
          node_name = 'm1_Model3D',
          showType = '2',
          scale = 0.7,
          actorPosition = '0,-10,130',
        },
        {
          node_name = 'm1_Model3D',
          showType = '2',
          itemId = '3491',
          scale = 0.4,
          actorPosition = '0,-10,130',
        },
        {
          node_name = 'm1_Model3D',
          showType = '2',
          itemId = '3492',
          scale = 0.4,
          actorPosition = '0,-10,130',
        },
      },
    },
    {
      viewname = 'StoreCommonBuyBoxAutoGen',
      viewdes = '商城购买弹框',
      model_params = {
        {
          node_name = 'm1_Model3D',
          scale = 1,
          actorPosition = '0,-10,130',
        },
        {
          node_name = 'm1_Model3D',
          showType = '6',
          scale = 0.6,
          actorPosition = '0,90,0',
        },
      },
    },
    {
      viewname = 'ShopRecommendCheckBoxAutoGen',
      viewdes = '商城推荐页购买确认弹框',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '6',
          scale = 2,
          actorPosition = '0,40,0',
        },
        {
          node_name = 'Model3D',
          scale = 1,
        },
        {
          node_name = 'Model3D',
          showType = '2',
          scale = 0.5,
        },
      },
    },
    {
      viewname = 'BeanLotteryShopAutoGen',
      viewdes = '迷你豆奇旅兑换商店',
      model_params = {
        {
          node_name = 'loader_role',
          showType = '1',
          scale = 0.8,
        },
        {
          node_name = 'loader_role',
          showType = '2',
          scale = 1.3,
        },
        {
          node_name = 'loader_role',
          showType = '6',
          actorPosition = '0,30,0',
        },
      },
    },
    {
      viewname = 'BPLobbyAutoGen',
      viewdes = '悦享卡奖励',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '1',
          scale = 0.8,
        },
        {
          node_name = 'Model3D',
          showType = '6',
          scale = 0.8,
        },
      },
    },
    {
      viewname = 'BPExchangeAutoGen',
      viewdes = '悦享卡兑换界面',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '1',
          scale = 0.8,
        },
        {
          node_name = 'Model3D',
          showType = '3',
          scale = 0.6,
        },
        {
          node_name = 'Model3D',
          showType = '6',
          scale = 0.8,
        },
      },
    },
    {
      viewname = 'IceFieldHomePageAutoGen',
      viewdes = '虚空之夜，冰原冒险',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '1',
          scale = 1.2,
        },
        {
          node_name = 'Model3D',
          showType = '6',
          scale = 0.8,
        },
      },
    },
    {
      viewname = 'main_BPExShopAutoGen',
      viewdes = '悦享赛事兑换商店',
      model_params = {
        {
          node_name = 'm2_model3D',
          showType = '3',
          scale = 0.6,
        },
        {
          node_name = 'm2_model3D',
          showType = '6',
          scale = 0.8,
        },
      },
    },
    {
      viewname = 'ActCt_SFLotteryAutoGen',
      viewdes = '活动中心子活动',
      model_params = {
        {
          node_name = 'm2_roleModel3D',
          actorPosition = '0, 0, 100',
        },
      },
    },
    {
      viewname = 'ActCt_AngelosAutoGen',
      viewdes = '活动中心子活动',
      model_params = {
        {
          node_name = 'Model3D',
          actorPosition = '0, 0, 100',
        },
      },
    },
    {
      viewname = 'StoreMountsDetailspageSubAutoGen',
      viewdes = '个人中心坐骑详情页',
      model_params = {
        {
          node_name = 'm1_loader_mount',
        },
      },
    },
    {
      viewname = 'StoreMountsDetailspageNewAutoGen',
      viewdes = '坐骑详情页',
      model_params = {
        {
          node_name = 'm1_loader_mount',
        },
      },
    },
    {
      viewname = 'StoreSkinDetailPageAutoGen',
      viewdes = '皮肤详情',
      model_params = {
        {
          node_name = 'm1_loader_Role',
          isShow3DBg = true,
        },
      },
    },
    {
      viewname = 'StoreActorSkinAutoGen',
      viewdes = '角色外观',
      model_params = {
        {
          node_name = 'Model3D',
          isShow3DBg = true,
        },
        {
          node_name = 'loader_role',
          isShow3DBg = false,
        },
      },
    },
    {
      viewname = 'StorePointsMallAutoGen',
      viewdes = '积分商店',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '6',
          actorPosition = '-100,30,100',
          isShow3DBg = true,
        },
        {
          node_name = 'Model3D',
          actorPosition = '-150,0,100',
          isShow3DBg = true,
        },
      },
    },
    {
      viewname = 'AuctionMarketAutoGen',
      viewdes = '藏品集市',
      model_params = {
        {
          node_name = 'item_model',
        },
      },
    },
    {
      viewname = 'StoreWelfareShopAutoGen',
      viewdes = '商城福利',
      model_params = {
        {
          node_name = 'm1_roleLoader',
          showType = '3',
          scale = 1,
        },
        {
          node_name = 'm1_roleLoader',
          showType = '1',
          scale = 0.8,
        },
      },
    },
    {
      viewname = 'StoreBeanWeaponLibraryAutoGen',
      viewdes = '迷你豆商店武器',
      model_params = {
        {
          node_name = 'm1_weaponAvater',
        },
      },
    },
    {
      viewname = 'StoreBeanSkinAutoGen',
      viewdes = '迷你豆商店角色外观',
      model_params = {
        {
          node_name = 'Model3D',
        },
      },
    },
    {
      viewname = 'StoreMountsDrawAcardAutoGen',
      viewdes = '坐骑抽卡机',
      model_params = {
        {
          node_name = 'm1_loaderView',
        },
      },
    },
    {
      viewname = 'Exchange_ShopAutoGen',
      viewdes = '星辉筑梦礼盒碎片商店',
      model_params = {
        {
          node_name = 'loader_3D',
        },
      },
    },
    {
      viewname = 'Reward_PreviewAutoGen',
      viewdes = '星辉筑梦礼盒奖励预览',
      model_params = {
        {
          node_name = 'loader_3D',
          showType = '1',
          actorPosition = '0,0,0',
          rotateAngle = 0,
        },
        {
          node_name = 'loader_3D',
          showType = '3',
          rotateAngle = 0,
          actorPosition = '0,0,0',
        },
        {
          node_name = 'loader_3D',
          showType = '2',
          scale = 0.7,
          rotateAngle = 45,
          actorPosition = '0,0,0',
        },
        {
          node_name = 'loader_3D',
          showType = '6',
          scale = 2,
          rotateAngle = -90,
        },
      },
    },
    {
      viewname = 'gashaponCheapAutoGen',
      viewdes = '星辉筑梦礼盒',
      model_params = {
        {
          node_name = 'loader_3D',
        },
      },
    },
    {
      viewname = 'BeanLotteryAutoGen',
      viewdes = '迷你豆奇旅',
      model_params = {
        {
          node_name = 'loader_role',
          showType = '2',
          scale = 1.3,
        },
        {
          node_name = 'loader_role',
          showType = '6',
          actorPosition = '0,30,0',
        },
      },
    },
    {
      viewname = 'playerCenterHomeAutoGen',
      viewdes = '个人中心',
      model_params = {
        {
          node_name = 'ld_self_role',
        },
      },
    },
    {
      viewname = 'StoreActionMainAutoGen',
      viewdes = '商城动作',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '1',
          actorPosition = '-105,-20,130',
          rotateAngle = 0,
          isShow3DBg = true,
        },
      },
    },
    {
      viewname = 'weaponSkinDetailAutoGen',
      viewdes = '商城武器详情页面',
      model_params = {
        {
          node_name = 'loader3d_weapon',
        },
      },
    },
    {
      viewname = 'StoreWeaponSmithyAutoGen',
      viewdes = '商城武器铁匠铺',
      model_params = {
        {
          node_name = 'm1_weaponAvater',
        },
        {
          node_name = 'm1_weaponAvater',
        },
      },
    },
    {
      viewname = 'StoreWeaponLibraryAutoGen',
      viewdes = '商城武器铺',
      model_params = {
        {
          node_name = 'm1_weaponAvater',
          showType = '6',
          itemId = '193',
        },
        {
          node_name = 'm1_weaponAvater',
          showType = '6',
        },
      },
    },
    {
      viewname = 'StoreMountsLibraryAutoGen',
      viewdes = '商城坐骑界面',
      model_params = {
        {
          node_name = 'm1_loader_mount',
          showType = '2',
          itemId = '4696',
        },
        {
          node_name = 'loader_pops',
          showType = '2',
          itemId = '4696',
        },
        {
          node_name = 'm1_loader_mount',
          showType = '2',
        },
      },
    },
    {
      viewname = 'ShopRecommendAutoGen',
      model_params = {
        {
          node_name = 'Model3D',
          showType = '1',
          actorPosition = '-35,10,130',
          scale = 1,
          isShow3DBg = true,
        },
        {
          node_name = 'Model3D',
          showType = '2',
          scale = 0.4,
          actorPosition = '-35,25,0',
          isShow3DBg = true,
        },
        {
          node_name = 'Model3D',
          showType = '3',
          scale = 1,
          actorPosition = '-35,-10,130',
          isShow3DBg = true,
        },
        {
          node_name = 'Model3D',
          showType = '6',
          scale = 0.6,
          actorPosition = '-35,90,0',
          isShow3DBg = true,
        },
        {
          node_name = 'Model3D2',
          showType = '1',
          scale = 1,
          actorPosition = '-35,10,130',
        },
        {
          node_name = 'Model3D2',
          showType = '2',
          scale = 0.4,
          actorPosition = '-35,25,0',
        },
        {
          node_name = 'Model3D2',
          showType = '3',
          scale = 1,
          actorPosition = '-35,-10,130',
        },
        {
          node_name = 'Model3D2',
          showType = '6',
          scale = 0.6,
          actorPosition = '-35,90,0',
        },
        {
          node_name = 'Model3D',
          showType = '2',
          itemId = '4824',
          actorPosition = '0,-40,0',
          isShow3DBg = true,
        },
      },
      viewdes = '商城推荐页',
    },
    {
      viewname = 'ModelCreateDemoPanelAutoGen',
      model_params = {
        {
          node_name = 'm1_Model3D2',
          showType = '6',
          itemId = '8',
        },
        {
          node_name = 'm1_Model3D1',
          showType = '6',
          itemId = '8',
        },
      },
      viewdes = '测试界面',
    },
  },
}