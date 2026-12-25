{ report_system = {  reason_types =  {
  list = {
    {
      name = '低俗色情',
      id = 1,
      idx = 1,
    },
    {
      name = '不正当社交',
      id = 2,
      idx = 2,
    },
    {
      name = '政治敏感',
      id = 3,
      idx = 3,
    },
    {
      name = '涉恐涉暴',
      id = 4,
      idx = 4,
    },
    {
      name = '血腥恐怖',
      id = 5,
      idx = 5,
    },
    {
      name = '欺骗/欺诈',
      id = 6,
      idx = 6,
    },
    {
      name = '黑科技外挂',
      id = 7,
      idx = 7,
    },
    {
      name = '地图抄袭',
      id = 14,
      idx = 8,
      map_proof = true,
    },
    {
      name = '广告违规',
      id = 8,
      idx = 9,
    },
    {
      name = '欺凌/骚扰',
      id = 9,
      idx = 10,
    },
    {
      name = '价值观',
      id = 10,
      idx = 11,
    },
    {
      name = '不公平玩法',
      id = 11,
      idx = 12,
    },
    {
      name = '标题或封面与内容不符',
      id = 15,
      idx = 13,
    },
    {
      name = '其他',
      id = 12,
      idx = 14,
    },
  },
},  dlg_cfgs =  {
  list = {
    {
      name = '地图详情',
      id = 3,
    },
    {
      name = '个人中心',
      id = 2,
    },
    {
      name = '语音举报',
      id = 1,
    },
    {
      name = '普通举报',
      id = 0,
    },
  },
},  tid_types =  {
  list = {
    {
      id = 126,
      name = '家族举报',
    },
    {
      name = 'v3资源商品举报',
      id = 125,
    },
    {
      name = '地图公告违规',
      id = 124,
    },
    {
      name = '赛事签名举报',
      id = 123,
    },
    {
      name = '地图详情举报',
      id = 121,
    },
    {
      name = '组队名字举报',
      id = 120,
    },
    {
      name = '个人中心 装扮',
      id = 119,
    },
    {
      name = '群组名称',
      id = 118,
    },
    {
      name = '个人中心 心情',
      id = 117,
    },
    {
      name = '个人中心 昵称',
      id = 116,
    },
    {
      name = '宠物昵称举报',
      id = 115,
    },
    {
      name = '语音举报',
      id = 114,
    },
    {
      name = '聊天举报',
      id = 113,
    },
    {
      name = '云公告举报',
      id = 112,
    },
    {
      name = '协作模式举报',
      id = 111,
    },
    {
      name = '云服房间举报',
      id = 110,
    },
    {
      name = '资源工坊',
      id = 109,
    },
    {
      name = '动态评论',
      id = 108,
    },
    {
      name = '玩家动态',
      id = 107,
    },
    {
      name = '普通房间',
      id = 106,
    },
    {
      name = '地图评论举报',
      id = 104,
    },
    {
      name = '个人联机房间信息',
      id = 103,
    },
    {
      name = '个人中心 默认举报个人头像/星装扮模型',
      id = 102,
    },
    {
      name = '地图举报',
      id = 101,
    },
  },
},  module_types =  {
  list = {
    {
      name = '地图公告违规',
      id = 3003,
    },
    {
      name = '地图内容',
      id = 3002,
    },
    {
      name = '违规行为',
      id = 3001,
    },
    {
      name = '定制装扮名称',
      id = 2004,
    },
    {
      name = '个人心情',
      id = 2003,
    },
    {
      name = '个人昵称',
      id = 2002,
    },
    {
      name = '个人头像/星装扮模型',
      id = 2001,
    },
    {
      name = '玩家语音',
      id = 1002,
    },
    {
      name = '玩家',
      id = 1001,
    },
  },
},  show_cfgs =  {
  cfgs = {
    {
      sid = 3,
      b_turn = false,
      b_cut = false,
      mids = {
        {
          mid = 3001,
          idx = 1,
          tid = 101,
          rids = {
            12,
            10,
            9,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
        {
          mid = 3002,
          idx = 2,
          tid = 101,
          rids = {
            11,
            12,
            8,
            15,
            14,
          },
          rid_tid = {
            {
              rid = 14,
              tid = 121,
            },
            {
              rid = 15,
              tid = 121,
            },
          },
        },
        {
          mid = 3003,
          idx = 3,
          tid = 124,
          rids = {
            11,
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
      },
    },
    {
      sid = 0,
      mids = {
        {
          idx = 1,
          rids = {
            11,
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
      },
    },
    {
      sid = 1,
      mids = {
        {
          mid = 1002,
          idx = 2,
          tid = 114,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
        {
          mid = 1001,
          idx = 1,
          tid = 103,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
      },
      d_mid = 1001,
    },
    {
      mids = {
        {
          mid = 2004,
          idx = 4,
          tid = 119,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
        {
          mid = 2003,
          idx = 3,
          tid = 117,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
        {
          mid = 2001,
          idx = 1,
          tid = 102,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
        },
        {
          tid = 116,
          rids = {
            12,
            10,
            9,
            8,
            7,
            6,
            5,
            4,
            3,
            2,
            1,
          },
          mid = 2002,
          idx = 2,
        },
      },
      sid = 2,
      b_turn = true,
      d_mid = 2001,
    },
  },
}, }}