 {
  cfg = {
    ctrl_cfg = {
      switch = 0,
      startTime = 1730253600000,
      endTime = 1740585600000,
      version_min = '1.42.0',
    },
    rule = '1、新手福利时间：10天  \n2、完成任务即可获得兑换永久套装的积分卡，累计100积分卡即可兑换1套心仪的永久套装。  \n3、累计签到、分享即可领取更多好礼。',
    task_expire = 10,
    open_expire = 30,
    task_cfg = {
      {
        task_id = 15,
        desc = '前往绑定迷你账号小程序',
        event = 10008,
        target = 1,
        inc = 1,
        daily = 0,
        param1 = 'ActCt_44_1',
        items = {
          {
            id = 'mis_item_3',
            num = 5,
            type = 4,
          },
        },
        jumpInfo = {
          name = '活动中心',
          vParam = '{actid = "ActCt_44_1"}',
          status = '1',
          id = 100000,
          _id = 'dzxQD9NtR0n1StyQAtd-5',
        },
      },
      {
        task_id = 14,
        desc = '前往平台体系界面',
        event = 10004,
        target = 1,
        inc = 1,
        daily = 0,
        param1 = '110209',
        items = {
          {
            id = 'mis_item_3',
            num = 5,
            type = 4,
          },
        },
        jumpInfo = {
          name = '平台等级',
          id = 110209,
          status = '1',
          _id = 'HpA6Bobew1eYvVmWdsMQ-',
        },
      },
      {
        task_id = 13,
        desc = '在商城购买1件装扮',
        event = 20024,
        target = 1,
        inc = 1,
        daily = 0,
        items = {
          {
            id = 'mis_item_3',
            num = 20,
            type = 4,
          },
        },
        jumpInfo = {
          name = '商城页签',
          id = 101000,
          vParam = '{tab = 1}',
          status = '1',
          _id = 'dJiUTRrz7_IPs9zRKTAqN',
        },
      },
      {
        task_id = 10,
        desc = '收获1次家园果实',
        event = 20009,
        target = 1,
        inc = 1,
        daily = 0,
        items = {
          {
            id = 'mis_item_3',
            num = 10,
            type = 4,
          },
        },
        jumpInfo = {
          name = '家园果实',
          id = 100002,
          status = '1',
          _id = 'FfifikR96CJVdI8sbtDHJ',
        },
      },
      {
        task_id = 9,
        desc = '充值任意迷你币',
        event = 20023,
        target = 1,
        inc = 1,
        daily = 0,
        items = {
          {
            id = '20315',
            num = 1,
            type = 1,
            name = '招财猫头像框30天',
          },
          {
            id = 'mis_item_3',
            num = 20,
            type = 4,
          },
        },
        jumpInfo = {
          name = '商城充值',
          id = 101000,
          sParam = '{tab=7}',
          status = '1',
          _id = 'HEpKmXaJw9SSBVz-zGMr3',
        },
      },
      {
        task_id = 8,
        desc = '创造1张地图',
        event = 10012,
        target = 1,
        inc = 1,
        daily = 0,
        items = {
          {
            id = 'mis_item_3',
            num = 5,
            type = 4,
          },
        },
        jumpInfo = {
          name = '开始游戏',
          id = 120400,
          vParam = '{}',
          status = '1',
          _id = '2UvD-yV_8NvBDx2T1MRNh',
        },
      },
      {
        task_id = 7,
        desc = '下载2张地图',
        event = 20021,
        target = 2,
        inc = 1,
        daily = 0,
        items = {
          {
            id = 'mis_item_3',
            num = 5,
            type = 4,
          },
        },
        jumpInfo = {
          name = '沙盒工坊',
          id = 120500,
          vParam = '{RptCompID = "",openTopicId = 0,archiveRankId =0,archiveOwid = 0}',
          status = '1',
          _id = 'ZM7etY_10VJpT_2j_ak9a',
        },
      },
      {
        task_id = 6,
        desc = '添加1位好友',
        event = 20020,
        target = 1,
        inc = 1,
        daily = 0,
        items = {
          {
            id = 'mis_item_3',
            num = 5,
            type = 4,
          },
        },
        jumpInfo = {
          name = '好友',
          id = 110000,
          vParam = '{tab = 1}',
          status = '1',
          _id = 'PPZJfbg9e2HrMPQ5N6Ieq',
        },
      },
      {
        task_id = 5,
        desc = '每日联机地图4次',
        event = 30002,
        target = 4,
        inc = 1,
        daily = 1,
        items = {
          {
            id = 'mis_item_3',
            num = 2,
            type = 4,
          },
        },
        jumpInfo = {
          name = '联机大厅',
          id = 120000,
          vParam = '{tab = ""}',
          status = '1',
          _id = 'hckr1_lxPES9XUr_6R3Vz',
        },
      },
      {
        task_id = 4,
        desc = '每日联机地图2次',
        event = 30002,
        target = 2,
        inc = 1,
        daily = 1,
        items = {
          {
            id = 'mis_item_3',
            num = 2,
            type = 4,
          },
        },
        jumpInfo = {
          name = '联机大厅',
          id = 120000,
          vParam = '{tab = ""}',
          status = '1',
          _id = 'hckr1_lxPES9XUr_6R3Vz',
        },
      },
      {
        task_id = 3,
        desc = '每日单次体验地图5分钟',
        event = 10001,
        target = 5,
        inc = 1,
        daily = 1,
        items = {
          {
            id = 'mis_item_3',
            num = 3,
            type = 4,
          },
        },
        jumpInfo = {
          name = '联机大厅',
          id = 120000,
          vParam = '{tab = ""}',
          status = '1',
          _id = 'hckr1_lxPES9XUr_6R3Vz',
        },
      },
      {
        task_id = 2,
        desc = '每日单次体验地图1分钟',
        event = 10001,
        target = 1,
        inc = 1,
        daily = 1,
        items = {
          {
            id = 'mis_item_3',
            num = 1,
            type = 4,
          },
        },
        jumpInfo = {
          name = '联机大厅',
          id = 120000,
          vParam = '{tab = ""}',
          status = '1',
          _id = 'hckr1_lxPES9XUr_6R3Vz',
        },
      },
      {
        task_id = 1,
        desc = '每日登录游戏',
        event = 20003,
        target = 1,
        inc = 1,
        daily = 1,
        items = {
          {
            id = 'mis_item_3',
            num = 2,
            type = 4,
          },
        },
      },
    },
    sign_cfg = {
      {
        day = 5,
        items = {
          {
            id = 97825,
            num = 1,
            type = 1,
            name = '科目三考场狂欢舞（动作）',
            storehourse = false,
          },
        },
      },
      {
        day = 4,
        items = {
          {
            id = 10011,
            num = 1,
            type = 1,
            name = '果实券',
            storehourse = false,
          },
        },
      },
      {
        day = 3,
        items = {
          {
            id = 10028,
            num = 1,
            type = 1,
            name = '迷你大会员3天体验卡',
            storehourse = false,
          },
        },
      },
      {
        day = 2,
        items = {
          {
            id = 80047,
            num = 1,
            type = 1,
            name = '闪电锯（3天）',
            storehourse = false,
          },
        },
      },
      {
        day = 1,
        items = {
          {
            id = 20338,
            num = 1,
            type = 1,
            name = '友谊之手头像框30天',
            storehourse = false,
          },
        },
      },
    },
    share_cfg = {
      {
        day = 5,
        items = {
          {
            id = 10010,
            num = 1,
            type = 1,
            name = '筑梦暗语',
            storehourse = false,
          },
        },
      },
      {
        day = 4,
        items = {
          {
            id = 21341,
            num = 1,
            type = 1,
            name = '萌萌小死神7天',
            storehourse = false,
          },
        },
      },
      {
        day = 3,
        items = {
          {
            id = 12961,
            num = 1,
            type = 1,
            name = '装扮礼封',
            storehourse = false,
          },
        },
        pic_url = 'https://webpicture.mini1.cn/20241023/1838592af0b85e-7731-f5a6-c311-d7baae284b84.png',
      },
      {
        day = 2,
        items = {
          {
            id = 80047,
            num = 1,
            type = 1,
            name = '闪电锯（3天）',
            storehourse = false,
          },
        },
        pic_url = 'https://webpicture.mini1.cn/20241023/183851fa9052da-63df-d9cb-7955-9a4fb37b2a15.png',
      },
      {
        day = 1,
        items = {
          {
            id = 12988,
            num = 1,
            type = 1,
            name = '装扮体验礼包',
            storehourse = false,
          },
        },
        pic_url = 'https://webpicture.mini1.cn/20241023/182257862a0f83-af17-48f9-05b5-8a13b60916b5.png',
      },
    },
    reward_cfg = {
      score = 100,
      avatar = {
        {
          id = 1,
          items = {
            {
              id = 37224,
              num = 1,
            },
            {
              id = 37225,
              num = 1,
            },
            {
              id = 37226,
              num = 1,
            },
          },
          name = '旋风套装',
        },
        {
          id = 2,
          items = {
            {
              id = 37232,
              num = 1,
            },
            {
              id = 37234,
              num = 1,
            },
            {
              id = 37233,
              num = 1,
            },
          },
          name = '摩登女孩',
        },
        {
          id = 3,
          items = {
            {
              id = 22400,
              num = 1,
            },
            {
              id = 22401,
              num = 1,
            },
          },
          name = '咩咩套装',
        },
      },
    },
    map_list = {
      {
        id = '14873901907750',
      },
      {
        id = '80818399610066',
      },
      {
        id = '4290717391008',
      },
      {
        id = '30229833916784',
      },
      {
        id = '72954558563850',
      },
      {
        id = '39583282741296',
      },
      {
        id = '30340729197856',
      },
      {
        id = '80264913718862',
      },
      {
        id = '19784477002685',
      },
      {
        id = '98316154571378',
      },
      {
        id = '61100690365540',
      },
      {
        id = '96843341949002',
      },
      {
        id = '52335766048325',
      },
      {
        id = '70936379406659',
      },
      {
        id = '10217788111654',
      },
      {
        id = '73741023588428',
      },
      {
        id = '23670836025262',
      },
      {
        id = '24349369435358',
      },
      {
        id = '40516336427977',
      },
      {
        id = '20392640756716',
      },
      {
        id = '73565471102894',
      },
    },
    benefit_cfg = {
      {
        url = 'https://webpicture.mini1.cn/20241023/1838592af0b85e-7731-f5a6-c311-d7baae284b84.png',
        jumpInfo = {
          name = '活动中心',
          vParam = '{tab= "2"}',
          status = '1',
          id = 100000,
          _id = 'dzxQD9NtR0n1StyQAtd-5',
        },
        desc = '活动中心',
      },
      {
        url = 'https://webpicture.mini1.cn/20241023/183851fa9052da-63df-d9cb-7955-9a4fb37b2a15.png',
        jumpInfo = {
          name = '平台等级',
          id = 110209,
          status = '1',
          _id = 'HpA6Bobew1eYvVmWdsMQ-',
        },
        desc = '平台等级',
      },
    },
    rule_open = true,
    page_cfg = {
      {
        id = 3,
        name = '累计签到',
      },
      {
        id = 2,
        name = '永久套装',
      },
      {
        id = 1,
        name = '分享有礼',
      },
      {
        id = 4,
        name = '游玩推荐',
      },
      {
        id = 5,
        name = '更多福利',
      },
    },
    close_time = 1742436000000,
  },
}