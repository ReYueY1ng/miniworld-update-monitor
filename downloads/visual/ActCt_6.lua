{
  template = {
    {
      id = 'ActCt_6_1',
      mainTitle = '冒险家集结',
      secondTitle = '邀请新伙伴加入迷你世界，人数越多奖励越多',
      teamTitle = '冒险小队',
      inviteDesc = '复制邀请码，下载注册并登录迷你世界，集结吧少年！',
      act_ctrl = {
        switch = 0,
        startTime = 1695108574000,
        endTime = 1698163199000,
        version_min = '1.29.0',
      },
      act_task = {
        invite_max = 8,
        regist_day = 7,
        activate = {
          event_id = 9,
          target = 3,
          mail_title = '新冒险家集结',
          mail_body = '恭喜你完成新冒险家激活，获得以下奖励，请及时领取。',
          items = {
            {
              id = 10000,
              num = 100,
            },
            {
              id = 20511,
              num = 7,
            },
          },
        },
        tasks = {
          {
            invite_num = 1,
            desc = '邀请1人可领取',
            task_id = 1,
            items = {
              {
                id = 10000,
                num = 100,
              },
            },
          },
          {
            invite_num = 2,
            desc = '邀请2人可领取',
            task_id = 2,
            items = {
              {
                id = 35025,
                num = 1,
              },
            },
          },
          {
            invite_num = 3,
            desc = '邀请3人可领取',
            task_id = 3,
            items = {
              {
                id = 10000,
                num = 120,
              },
            },
          },
          {
            invite_num = 4,
            desc = '邀请4人可领取',
            task_id = 4,
            items = {
              {
                id = 78124,
                num = 1,
              },
            },
          },
          {
            invite_num = 5,
            desc = '邀请5人可领取',
            task_id = 5,
            items = {
              {
                id = 35028,
                num = 1,
              },
            },
          },
          {
            invite_num = 6,
            desc = '邀请6人可领取',
            task_id = 6,
            items = {
              {
                id = 78133,
                num = 1,
              },
            },
          },
          {
            invite_num = 7,
            desc = '邀请7人可领取',
            task_id = 7,
            items = {
              {
                id = 80126,
                num = 1,
              },
            },
          },
          {
            invite_num = 8,
            desc = '邀请8人可领取',
            task_id = 8,
            items = {
              {
                id = 26069,
                num = 7,
              },
            },
          },
        },
      },
    },
  },
}