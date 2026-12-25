 {
  gift = {
    low_ver_body = '「##1##」送给你一个礼物，请升级到1.23.0以上版本查看',
    title = '收到##1##个「##2##」',
    select_times = {
      {
        num = 1,
      },
      {
        num = 2,
      },
      {
        num = 3,
      },
      {
        num = 5,
      },
    },
    gift_cfg = {
      {
        id = 43000,
        num = 1,
        cost_id = 10000,
        cost_num = 38,
        intimacies = 1,
        charm_value = 1,
        if_free = 1,
        if_advert = 1,
        name = '小花花',
        select_times = {
          {
            num = 1,
          },
          {
            num = 5,
          },
          {
            num = 10,
          },
          {
            num = 99,
          },
        },
        ctrl = {},
      },
      {
        id = 43002,
        num = 1,
        cost_id = 10002,
        cost_num = 18,
        intimacies = 9,
        charm_value = 4,
        if_free = 0,
        if_advert = 0,
        name = '珍珠奶茶',
        select_times = {},
        ctrl = {},
      },
      {
        id = 43001,
        num = 1,
        cost_id = 10002,
        cost_num = 30,
        intimacies = 15,
        charm_value = 6,
        if_free = 0,
        if_advert = 0,
        name = '抱拳',
        select_times = {},
        ctrl = {},
      },
    },
    day_free_give_limit = '1',
    day_intimacies_limit = '120',
    day_free_advert_limit = '1',
  },
  ctrl_cfg = {
    control = true,
  },
  tab_cfg = {
    {
      tabid = 1,
      name = '默契礼物',
      desc = '赠送默契礼物可提升双方默契值',
      isShowInventory = true,
      isShowJumpAni = true,
      isDirectToAccount = true,
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 2,
      name = '装扮',
      desc = '邀友同游，赠锦衣华服；两人同乐，共赴迷你盛宴',
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 3,
      name = '定制',
      desc = '百变搭配，无限可能',
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 4,
      name = '武器',
      desc = '强身健体，共闯迷你',
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 5,
      name = '喷漆',
      desc = '涂鸦迷你，趣味无穷',
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 6,
      name = '会员',
      desc = '二人同游，尊享会员',
      ctrl = {
        version_min = '1.26.0',
      },
    },
    {
      tabid = 7,
      name = '道具',
      desc = '齐心协力，共同游戏',
      ctrl = {
        version_min = '1.26.0',
      },
    },
  },
}