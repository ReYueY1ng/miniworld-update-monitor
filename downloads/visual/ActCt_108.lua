{
  template = {
    {
      mainTitle = '星光罐罐',
      secondTitle = '看广告攒星开豪礼',
      id = 'ActCt_108_1',
      rule = '1.活动期间，观看广告即可获得星愿小星星，集满100颗心愿小星星即可开启一次星光罐罐。  \n2.观看广告时有机会触发暴击，获得更多星愿小星星。  \n3.完成每日、每周和每月任务，可额外获得星愿小星星。任务奖励需要在任务界面领取。  \n4.每日、每周和每月任务进度分别在对应周期重置。  \n  \n',
      act_ctrl = {
        switch = 1,
        startTime = 1795660200000,
        endTime = 1798646400000,
        version_min = '1.61.0',
        apiids = '1,2,3,6,7,10,11,12,13,15,21,33,34,36,39,45,49,50,55,56,57,58,60,63,64,65,66,69,70,71,72,73,74,78,79,80,82,83,84,90,91,92,93,94,96,97,999',
      },
      task_list = {
        {
          id = 1,
          reward_list = {
            {
              id = 10165,
              num = 5,
            },
          },
        },
        {
          id = 2,
          reward_list = {
            {
              id = 10165,
              num = 5,
            },
          },
        },
        {
          id = 3,
          reward_list = {
            {
              id = 10165,
              num = 10,
            },
          },
        },
        {
          id = 4,
          reward_list = {
            {
              id = 10165,
              num = 10,
            },
          },
        },
        {
          id = 5,
          reward_list = {
            {
              id = 10165,
              num = 10,
            },
          },
        },
        {
          id = 6,
          reward_list = {
            {
              id = 10165,
              num = 5,
            },
          },
        },
        {
          id = 7,
          reward_list = {
            {
              id = 10165,
              num = 10,
            },
          },
        },
        {
          id = 8,
          reward_list = {
            {
              id = 10165,
              num = 20,
            },
          },
        },
        {
          id = 9,
          reward_list = {
            {
              id = 10165,
              num = 30,
            },
          },
        },
        {
          id = 10,
          reward_list = {
            {
              id = 10165,
              num = 40,
            },
          },
        },
        {
          id = 11,
          reward_list = {
            {
              id = 10165,
              num = 50,
            },
          },
        },
        {
          id = 12,
          reward_list = {
            {
              id = 10165,
              num = 10,
            },
          },
        },
        {
          id = 13,
          reward_list = {
            {
              id = 10165,
              num = 20,
            },
          },
        },
        {
          id = 14,
          reward_list = {
            {
              id = 10165,
              num = 20,
            },
          },
        },
        {
          id = 15,
          reward_list = {
            {
              id = 10165,
              num = 40,
            },
          },
        },
        {
          id = 16,
          reward_list = {
            {
              id = 10165,
              num = 60,
            },
          },
        },
        {
          id = 17,
          reward_list = {
            {
              id = 10165,
              num = 80,
            },
          },
        },
        {
          id = 18,
          reward_list = {
            {
              id = 10165,
              num = 20,
            },
          },
        },
        {
          id = 19,
          reward_list = {
            {
              id = 10165,
              num = 40,
            },
          },
        },
      },
      task_group = 'ActCt_108_1',
      ad_position = 71,
      progress_cfg = {
        fragment_item_id = 10165,
        required_progress = 100,
        name = '星灵罐罐',
      },
      ad_watch_limits = {
        {
          period = 'day',
          limit = 20,
        },
      },
      display_rewards = {
        {
          id = 10069,
          num_min = 3,
          num_max = 6,
          tag = 'none',
        },
        {
          id = 10162,
          num_min = 1,
          num_max = 2,
          tag = 'hot',
        },
        {
          id = 10141,
          num_min = 1,
          num_max = 2,
          tag = 'hot',
        },
        {
          id = 10067,
          num_min = 1,
          num_max = 2,
          tag = 'hot',
        },
        {
          id = 10152,
          num_min = 1,
          num_max = 1,
          tag = 'none',
        },
        {
          id = 10000,
          num_min = 18,
          num_max = 38,
          tag = 'none',
        },
      },
      lottery_rewards = {
        {
          id = 1001,
          weight = 50,
          reward_id = 10136,
          reward_num = 1,
        },
        {
          id = 1002,
          weight = 10,
          reward_id = 10136,
          reward_num = 2,
        },
        {
          id = 1003,
          weight = 50,
          reward_id = 10162,
          reward_num = 1,
        },
        {
          id = 1004,
          weight = 10,
          reward_id = 10162,
          reward_num = 2,
        },
        {
          id = 1005,
          weight = 80,
          reward_id = 10130,
          reward_num = 1,
        },
        {
          id = 1006,
          weight = 10,
          reward_id = 10130,
          reward_num = 2,
        },
        {
          id = 1007,
          weight = 50,
          reward_id = 10156,
          reward_num = 1,
        },
        {
          id = 1009,
          weight = 200,
          reward_id = 10069,
          reward_num = 3,
        },
        {
          id = 1010,
          weight = 130,
          reward_id = 10069,
          reward_num = 4,
        },
        {
          id = 1011,
          weight = 80,
          reward_id = 10069,
          reward_num = 5,
        },
        {
          id = 1012,
          weight = 50,
          reward_id = 10069,
          reward_num = 6,
        },
        {
          id = 1013,
          weight = 50,
          reward_id = 10000,
          reward_num = 18,
        },
        {
          id = 1014,
          weight = 30,
          reward_id = 10000,
          reward_num = 28,
        },
        {
          id = 1015,
          weight = 10,
          reward_id = 10000,
          reward_num = 38,
        },
      },
      lottery_progress = {
        {
          id = 1,
          weight = 25,
          normal_progress = 7,
        },
        {
          id = 2,
          weight = 50,
          normal_progress = 9,
        },
        {
          id = 3,
          weight = 25,
          normal_progress = 11,
        },
      },
      lottery_critical_progress = {
        {
          id = 1,
          weight = 25,
          normal_progress = 17,
        },
        {
          id = 2,
          weight = 50,
          normal_progress = 19,
        },
        {
          id = 3,
          weight = 25,
          normal_progress = 21,
        },
      },
    },
  },
}