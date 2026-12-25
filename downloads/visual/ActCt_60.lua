{
  template = {
    {
      id = 'ActCt_60_1',
      rule = '1、活动期间内，每日登陆可领取默契礼物【生日蛋糕】*1  \n2、活动期间内，累计赠送给好友【生日蛋糕】*12，即可领取【浓情玫瑰】*1  \n3、迷你大会员可额外再领取【生日蛋糕】*3  \n4、奖励仅限在活动有效期内领取',
      act_ctrl = {
        switch = 1,
        startTime = 1742436000000,
        endTime = 1743350399000,
        version_min = '1.45.0',
      },
      topPage = {},
      vip_rewards = {
        {
          id = 43022,
          num = 3,
        },
      },
      task_cfg = {
        group_id = 'ActCt_60_1',
        task_list = {
          {
            task_id = 2,
            rewards = {
              {
                id = 43008,
                num = 1,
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
            task_id = 1,
            rewards = {
              {
                id = 43022,
                num = 1,
              },
            },
          },
        },
      },
    },
  },
}