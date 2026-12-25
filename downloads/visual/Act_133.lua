 {
  cfg = {
    welfare_cfg = {
      {
        buy_id = 1,
        name = '免费礼包',
        id = 12754,
        num = 10,
        price = 0,
        score = 10,
        type = 3,
      },
      {
        buy_id = 2,
        name = '一元礼包',
        id = 12754,
        num = 17,
        price = 10,
        discount = 1,
        score = 17,
        type = 1,
      },
      {
        buy_id = 3,
        name = '加速礼包',
        id = 12754,
        num = 50,
        price = 150,
        discount = 5,
        score = 50,
        type = 2,
      },
      {
        buy_id = 4,
        name = '冲刺礼包',
        id = 12754,
        num = 120,
        price = 500,
        discount = 7,
        score = 120,
        type = 2,
      },
    },
    main_cfg = {
      title = '花小楼家具',
      tab_cfg = {
        {
          tab_id = 4,
          suit_id = 39,
          isShow = true,
          title = '幽夜星谕',
          slogan = '幽夜星谕',
          cost_1 = 2,
          cost_10 = 18,
          reward_cfg = {
            {
              id = 97093,
              num = 1,
              weight = 10000,
            },
            {
              id = 97094,
              num = 1,
              weight = 10000,
            },
            {
              id = 97095,
              num = 1,
              weight = 10000,
            },
            {
              id = 97096,
              num = 1,
              weight = 5000,
            },
            {
              id = 97097,
              num = 1,
              weight = 5000,
            },
            {
              id = 97098,
              num = 1,
              weight = 5000,
            },
            {
              id = 97099,
              num = 1,
              weight = 5000,
            },
            {
              id = 49125,
              num = 1,
              weight = 833,
            },
            {
              id = 12962,
              num = 2,
              weight = 833,
            },
            {
              id = 97100,
              num = 1,
              weight = 10000,
            },
            {
              id = 97101,
              num = 1,
              weight = 10000,
            },
            {
              id = 97102,
              num = 1,
              weight = 10000,
            },
          },
          qipaos = {
            {
              id = 1101,
              num = 1,
            },
            {
              id = 1102,
              num = 1,
            },
            {
              id = 1103,
              num = 20,
            },
            {
              id = 1104,
              num = 1,
            },
          },
        },
        {
          tab_id = 3,
          suit_id = 38,
          title = '花小楼',
          slogan = '花小楼slogan',
          cost_1 = 2,
          cost_10 = 18,
          reward_cfg = {
            {
              id = 97086,
              weight = 10000,
              num = 1,
            },
            {
              id = 97087,
              num = 1,
              weight = 10000,
            },
            {
              id = 97088,
              num = 1,
              weight = 10000,
            },
            {
              id = 97089,
              num = 1,
              weight = 5000,
            },
            {
              id = 97090,
              num = 1,
              weight = 5000,
            },
            {
              id = 97091,
              num = 1,
              weight = 5000,
            },
            {
              id = 97092,
              num = 1,
              weight = 5000,
            },
            {
              id = 49125,
              num = 1,
              weight = 833,
            },
            {
              id = 12962,
              num = 2,
              weight = 833,
            },
          },
          qipaos = {
            {
              id = 1101,
              num = 1,
            },
            {
              id = 1102,
              num = 1,
            },
            {
              id = 1103,
              num = 20,
            },
            {
              id = 1104,
              num = 1,
            },
          },
          isShow = true,
        },
      },
    },
    buy_gift_cfg = {
      items = {
        {
          id = 10075,
          num = 17,
        },
        {
          id = 12754,
          num = 17,
        },
      },
      product_id = 6002,
      helpMsg = [[1、超值1元礼包：活动期间内冒险家可通过1元购买获得超值礼包。\n2、礼包包含17个幸运烟花和17个宅趣妙妙剪，礼包道具价值102迷你币，限时1折购买！]],
      apiids_no = '100,102,115,118,120,134,135,122,126,101,4,5,9,14,16,18,19,20,22,24,30,31,32,33,35,37,38,39,40,41,42,43,47,51,52,53,54,56,59,62,66,68,72,75,76,85,86,87,88,89,90,93,95,97',
    },
    buy_score_cfg = {
      items = {
        {
          id = 10075,
          num = 1,
        },
        {
          id = 12754,
          num = 1,
        },
      },
      cost_id = 10002,
      cost_num = 6,
      buymax = 540,
    },
    sub_id = 'Act_133_2',
    ctrl_cfg = {
      switch = 1,
      startTime = 1781661600000,
      endTime = 1800460799000,
      version_min = '1.58.2',
    },
    rule = '1、宅趣妙妙屋：活动期间内开启宅趣妙妙盒，可以超低折扣获得指定图鉴主题家具、种子福袋及蛋蛋福袋。\n2、参与流程：\n（1）购买幸运烟花：消耗6迷你币，即可获得幸运烟花*1，并额外获赠宅趣妙妙剪*1\n（2）开启宅趣妙妙盒：单次开启需2个宅趣妙妙剪。特惠福利：一次性开启10次，享受9折优惠。\n（3）宅趣妙妙盒中不会重复开出已解锁图鉴的碎片。\n3、注意事项：宅趣妙妙屋不定期开启，每期结束时，未使用的宅趣妙妙剪将自动清零，不延续至下一期，请及时使用\n4、奖励内容及概率公示：\n（1）指定图鉴主题家具碎片：87.3%\n（2）种子福袋：8.9%\n（3）蛋蛋福袋：3.8%',
  },
}