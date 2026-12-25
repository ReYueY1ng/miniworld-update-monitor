 {
  ctrl_cfg = {
    control = true,
    start_time = '2023-03-25 00:00:00',
    end_time = '2023-04-23 23:59:59',
    version_min = '1.25.6',
    apiids = '999',
    activity_id = '9',
  },
  task_cfg = {
    task_list = {
      {
        reportId = '1001',
        name = '在地图商店内使用迷你币购买道具商品，累计%s次',
        taskType = 1,
        target = 1,
        daily = 1,
        task_group = 1,
        task_group_order = 1,
        jmpId = '25',
        jmpParam = '22978075131574',
        event = 6021,
        bonus = {
          {
            itemId = '10047',
            num = 500,
          },
        },
      },
      {
        reportId = '2001',
        name = '在地图商店内购买道具商品，累计消耗迷你币%s个',
        taskType = 1,
        target = 5,
        daily = 1,
        task_group = 2,
        task_group_order = 1,
        jmpId = '15',
        event = 6022,
        bonus = {
          {
            itemId = '10047',
            num = 100,
          },
        },
      },
      {
        reportId = '2002',
        name = '在地图商店内购买道具商品，累计消耗迷你币%s个',
        taskType = 1,
        target = 15,
        daily = 1,
        task_group = 2,
        task_group_order = 2,
        jmpId = '11',
        event = 6022,
        bonus = {
          {
            itemId = '10047',
            num = 200,
          },
        },
      },
      {
        reportId = '2003',
        name = '在地图商店内购买道具商品，累计消耗迷你币%s个',
        taskType = 1,
        target = 30,
        daily = 1,
        task_group = 2,
        task_group_order = 3,
        jmpId = '11',
        event = 6022,
        bonus = {
          {
            itemId = '10047',
            num = 300,
          },
        },
      },
      {
        reportId = '4001',
        name = '在地图商店内购买道具商品，累计消耗迷你币%s个',
        taskType = 0,
        target = 500,
        task_group = 4,
        task_group_order = 1,
        jmpId = '11',
        event = 6022,
        bonus = {
          {
            itemId = '10047',
            num = 3500,
          },
        },
      },
      {
        reportId = '3001',
        name = '在地图商店内使用迷你币购买道具商品，累计%s次',
        taskType = 0,
        target = 35,
        task_group = 3,
        task_group_order = 1,
        jmpId = '11',
        event = 6021,
        bonus = {
          {
            itemId = '10047',
            num = 1500,
          },
        },
      },
      {
        name = '活动期间在商城购买龙小宝',
        taskType = 0,
        target = 1,
        task_group = 5,
        task_group_order = 1,
        special_key = '27121',
        jmpId = '36',
        jmpParam = '156',
        event = 6003,
        bonus = {
          {
            itemId = '10047',
            num = 4000,
          },
        },
      },
      {
        name = '在商城购买永久皮肤累计消耗迷你币%s个',
        taskType = 1,
        target = 30,
        daily = 1,
        task_group = 6,
        task_group_order = 1,
        jmpId = '2',
        event = 6001,
        bonus = {
          {
            itemId = '10047',
            num = 4000,
          },
        },
      },
      {
        name = '活动期间悦享卡等级累计提升%s级',
        taskType = 0,
        target = 20,
        task_group = 8,
        task_group_order = 1,
        jmpId = '35',
        event = 6018,
        bonus = {
          {
            itemId = '10047',
            num = 400,
          },
        },
      },
      {
        name = '开启%s个家园果实（包括金果实）',
        taskType = 0,
        target = 2,
        task_group = 9,
        task_group_order = 1,
        jmpId = '6',
        event = 6024,
        bonus = {
          {
            itemId = '10047',
            num = 2000,
          },
        },
      },
      {
        name = '购买亲密度礼物消耗迷你币累计%s个',
        taskType = 0,
        target = 20,
        task_group = 10,
        task_group_order = 1,
        jmpId = '12',
        event = 6027,
        bonus = {
          {
            itemId = '10047',
            num = 2000,
          },
        },
      },
    },
  },
  bonus_cfg = {
    one_lottery_cost = 500,
    normal_bonus_list = {
      {
        id = 12928,
        nums = 1,
      },
      {
        id = 12928,
        nums = 1,
      },
      {
        id = 12988,
        nums = 3,
      },
      {
        id = 12988,
        nums = 2,
      },
      {
        id = 12851,
        nums = 1,
      },
      {
        id = 49005,
        nums = 1,
      },
    },
    special_bonus_list = {
      {
        id = 10033,
        nums = 1,
        weight = 112,
        repeat_nums = 1,
        isShowEffect = true,
      },
      {
        id = 10040,
        nums = 1,
        weight = 225,
        repeat_nums = 3,
      },
      {
        id = 10010,
        nums = 2,
        weight = 674,
        repeat_nums = 3,
      },
      {
        id = 10010,
        nums = 1,
        weight = 1348,
        repeat_nums = 3,
      },
      {
        id = 10012,
        nums = 2,
        weight = 674,
        repeat_nums = 3,
      },
      {
        id = 10012,
        nums = 1,
        weight = 1348,
        repeat_nums = 3,
      },
      {
        id = 10000,
        nums = 500,
        weight = 2247,
        repeat_nums = 5,
      },
      {
        id = 10000,
        nums = 300,
        weight = 3371,
        repeat_nums = 5,
      },
    },
  },
}