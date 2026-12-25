 {
  cfg = {
    task_config = {
      switch = 0,
      startTime = 1672156800000,
      endTime = 1675007999000,
      task = {
        {
          task_id = 1,
          name = '冒险模式中合成1套初级潜水装备',
          inc = 2,
          event = 1,
          target = 3,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '2',
            },
          },
        },
        {
          task_id = 2,
          name = '冒险模式中扔出1个漂流瓶',
          inc = 1,
          event = 2,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '2',
            },
          },
        },
        {
          task_id = 3,
          name = '冒险模式中找到1座海岛',
          inc = 1,
          event = 3,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '4',
            },
          },
        },
        {
          task_id = 4,
          name = '冒险模式中钓到1个漂流瓶',
          inc = 1,
          event = 4,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '4',
            },
          },
        },
        {
          task_id = 5,
          name = '冒险模式中钓到1条鲨鱼',
          inc = 1,
          event = 5,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '6',
            },
          },
        },
        {
          task_id = 6,
          name = '冒险模式中与海岛商人进行1次交易',
          inc = 1,
          event = 6,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '6',
            },
          },
        },
        {
          task_id = 7,
          name = '冒险模式中打败1只海灵守卫',
          inc = 1,
          event = 7,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '8',
            },
          },
        },
        {
          task_id = 8,
          name = '冒险模式中打开1次沉船群宝箱',
          inc = 1,
          event = 8,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '8',
            },
          },
        },
        {
          task_id = 9,
          name = '冒险模式中驯服1只海马',
          inc = 1,
          event = 9,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
        {
          task_id = 10,
          name = '冒险模式中打败1条鲨鱼',
          inc = 1,
          event = 10,
          target = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
        {
          task_id = 11,
          name = '冒险模式中合成1套高级潜水装备',
          inc = 2,
          event = 11,
          target = 3,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
        {
          task_id = 12,
          name = '累计海洋冒险60分钟',
          inc = 2,
          event = 12,
          target = 60,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
        {
          task_id = 13,
          name = '累计海洋冒险120分钟',
          inc = 2,
          event = 12,
          target = 120,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
        {
          task_id = 0,
          name = '分享一次海洋玩法',
          inc = 2,
          event = 0,
          target = 1,
          daily = 0,
          share_url = 'https://h5.mini1.cn/actpl/267516862038224896?channel=1&type=ocean_share_rewards',
          items = {
            {
              id = 'mis_item_3',
              num = '10',
            },
          },
        },
      },
    },
    exchange_cfg = {
      switch = 1,
      startTime = 1672156800000,
      endTime = 1675007999000,
      exchange = {
        {
          index = 1,
          score = 10,
          items = {
            {
              id = 10000,
              num = 68,
            },
          },
        },
        {
          index = 2,
          score = 20,
          items = {
            {
              id = 12988,
              num = 3,
            },
          },
        },
        {
          index = 3,
          score = 40,
          items = {
            {
              id = 10000,
              num = 128,
            },
          },
        },
        {
          index = 4,
          score = 70,
          items = {
            {
              id = 10043,
              num = 10,
            },
          },
        },
        {
          index = 5,
          score = 100,
          items = {
            {
              id = 10000,
              num = 288,
            },
          },
        },
      },
    },
    share = {
      startTime = 1672156800000,
      endTime = 1675007999000,
      notify_mail = {
        title = '海洋玩法分享奖励通知',
        body = '恭喜获得永久道具奖励，奖励将于2023年1月12日后通过邮件发放，领奖时需更新至最新版本才可以领取奖励。请知悉。',
      },
      rewards_mail = {
        startTime = 1673452800000,
        endTime = 1675007999000,
        min_ver = '1.23.0',
        title = '海洋玩法分享奖励发放',
        body = '恭喜获得以下永久奖励',
      },
      rewards_pool = {
        {
          id = 37877,
          num = 1,
        },
        {
          id = 37888,
          num = 1,
        },
      },
    },
  },
}