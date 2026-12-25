{
  template = {
    {
      mainTitle = '限时累充',
      id = 'ActCt_73_1',
      rule = '1、充值1元获得10迷你币，同时获得幸运宝箱并开启，宝箱奖励随机  \n2、宝箱中道具及概率：10*迷你豆（90%）、2*迷你币（1%）、1*珍珠奶茶（6%）、2*晶能核心（3%）  \n3、通过福利获得的迷你币无法用于赠送他人',
      act_ctrl = {
        switch = 1,
        startTime = 1758643200000,
        endTime = 4091875200000,
        version_min = '1.50.0',
        apiids = '1,2,3,6,7,8,10,11,12,13,15,17,21,28,29,34,36,44,45,49,50,57,58,60,61,65,67,69,70,71,73,74,77,78,79,80,81,82,83,84,91,92,94,96,110,112,113,114,121,130,999',
      },
      diy_product_id = 6003,
      minicoin_num = 10,
      test_ctrl = {},
      email_cfg = {
        title = '道具补发',
        content = '您有未领取的活动奖励，现已通过邮件补发，请注意查收',
      },
      list = {
        {
          idx = 1,
          reset_day_num = 30,
          open_time = 1754323200000,
          progress_rewards = {
            {
              idx = 1,
              day_num = 1,
              item_id = 10002,
              item_num = 5,
            },
            {
              idx = 2,
              day_num = 3,
              item_id = 10002,
              item_num = 5,
            },
            {
              idx = 3,
              day_num = 7,
              item_id = 10002,
              item_num = 5,
            },
            {
              idx = 4,
              day_num = 10,
              item_id = 10002,
              item_num = 10,
            },
            {
              idx = 5,
              day_num = 14,
              item_id = 10002,
              item_num = 10,
            },
            {
              idx = 6,
              day_num = 20,
              item_id = 10002,
              item_num = 15,
            },
          },
          random_rewards = {
            {
              weight = 9000,
              item_id = 10000,
              item_num = 10,
            },
            {
              weight = 100,
              item_id = 10002,
              item_num = 2,
            },
            {
              weight = 300,
              item_id = 10069,
              item_num = 2,
            },
            {
              weight = 600,
              item_id = 43002,
              item_num = 1,
            },
          },
        },
      },
    },
  },
}