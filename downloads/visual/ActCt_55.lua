{
  template = {
    {
      mainTitle = '春节迷你币·全服累计豪礼池',
      id = 'ActCt_55_1',
      rule = '1、活动时间：1.15—1.30（任务时间：1.15—1.27；红包雨：1.28-1.30）  \n2、介绍：活动一共分为2期，前期是红包奖池助力界面，后期是下红包雨界面。完成个人助力任务即可领取个人助力奖励，从除夕、初一、初二每天都有一场红包雨。  \n3、红包雨时间：除夕、初一、初二每天 19点-23点。  \n4、红包雨规则：所有玩家都可以参加，红包里含有迷你币、迷你豆。助力次数越多红包雨期间抢到迷你币机会越大。  \n5、红包雨期间如果遇到参与人数过多等提醒，可前往活动中心再次领取（在红包雨期间）。红包奖励可能会存在5~10分钟的延期到账，请耐心等待，到账会有相关提醒。  \n',
      act_ctrl = {
        switch = 1,
        startTime = 1736906400000,
        endTime = 1738252799000,
        version_min = '1.44.0',
      },
      rewards_time_list = {
        {
          idx = 1,
          desc = '除夕红包雨',
          start_time = 1737993600000,
          end_time = 1738079999000,
          redpkg_time = 1738062000000,
        },
        {
          idx = 2,
          desc = '初一红包雨',
          start_time = 1738080000000,
          end_time = 1738166399000,
          redpkg_time = 1738148400000,
        },
        {
          idx = 3,
          desc = '初二红包雨',
          start_time = 1738166400000,
          end_time = 1738252799000,
          redpkg_time = 1738234800000,
        },
      },
      task_cfg = {
        task_list = {
          {
            task_id = 1,
            task_sort = 1,
            items = {
              {
                id = 'mis_item_3',
                num = 1,
              },
              {
                id = '10000',
                num = 10,
              },
            },
          },
          {
            task_id = 2,
            task_sort = 2,
            items = {
              {
                id = 'mis_item_3',
                num = 1,
              },
              {
                id = '10000',
                num = 10,
              },
            },
          },
          {
            task_sort = 3,
            task_id = 3,
            items = {
              {
                id = 'mis_item_3',
                num = 1,
              },
              {
                id = '10000',
                num = 10,
              },
            },
          },
        },
        gropress_rewards = {
          {
            idx = 1,
            target_num = 5,
            items = {
              {
                num = 1,
                id = '39057',
              },
            },
          },
          {
            idx = 2,
            target_num = 10,
            items = {
              {
                num = 1,
                id = '39058',
              },
            },
          },
          {
            idx = 3,
            target_num = 20,
            items = {
              {
                num = 1,
                id = '12856',
              },
            },
          },
        },
        group_id = 'ActCt_55_1',
        vipscore = 1,
      },
      rewards_pool = {
        item_pool = {
          {
            id = 10002,
            num = 8,
            idx = 1,
          },
          {
            id = 10002,
            num = 16,
            idx = 2,
          },
          {
            id = 10002,
            num = 28,
            idx = 3,
          },
          {
            id = 10002,
            num = 66,
            idx = 4,
          },
          {
            idx = 5,
            id = 10002,
            num = 88,
          },
          {
            idx = 6,
            id = 10002,
            num = 166,
          },
          {
            idx = 7,
            id = 10000,
            num = 88,
          },
          {
            idx = 8,
            id = 10000,
            num = 166,
          },
          {
            idx = 9,
            id = 10000,
            num = 388,
          },
          {
            idx = 10,
            id = 10000,
            num = 666,
          },
          {
            idx = 11,
            id = 10000,
            num = 1888,
          },
        },
        rate_list = {
          {
            help_min = 0,
            help_max = 0,
            rate_list = {
              {
                idx = 1,
                limit_times = 5000,
                rate = 400,
              },
              {
                idx = 2,
                limit_times = 500,
                rate = 100,
              },
              {
                idx = 3,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 4,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 5,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 6,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 7,
                limit_times = -1,
                rate = 4400,
              },
              {
                idx = 8,
                limit_times = -1,
                rate = 4000,
              },
              {
                idx = 9,
                limit_times = -1,
                rate = 1000,
              },
              {
                idx = 10,
                limit_times = -1,
                rate = 100,
              },
              {
                idx = 11,
                limit_times = -1,
                rate = 0,
              },
            },
          },
          {
            help_min = 1,
            help_max = 9,
            rate_list = {
              {
                idx = 1,
                limit_times = 20000,
                rate = 1500,
              },
              {
                idx = 2,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 3,
                limit_times = 5000,
                rate = 800,
              },
              {
                idx = 4,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 5,
                limit_times = 500,
                rate = 200,
              },
              {
                idx = 6,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 7,
                limit_times = -1,
                rate = 1900,
              },
              {
                idx = 8,
                limit_times = -1,
                rate = 3000,
              },
              {
                idx = 9,
                limit_times = -1,
                rate = 2000,
              },
              {
                limit_times = -1,
                idx = 10,
                rate = 500,
              },
              {
                limit_times = -1,
                idx = 11,
                rate = 100,
              },
            },
          },
          {
            help_min = 10,
            help_max = 999,
            rate_list = {
              {
                idx = 1,
                limit_times = 20000,
                rate = 1500,
              },
              {
                idx = 2,
                limit_times = 20000,
                rate = 1500,
              },
              {
                idx = 3,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 4,
                limit_times = 5000,
                rate = 800,
              },
              {
                idx = 5,
                limit_times = 0,
                rate = 0,
              },
              {
                idx = 6,
                limit_times = 500,
                rate = 200,
              },
              {
                idx = 7,
                limit_times = -1,
                rate = 200,
              },
              {
                idx = 8,
                limit_times = -1,
                rate = 1000,
              },
              {
                idx = 9,
                limit_times = -1,
                rate = 2500,
              },
              {
                idx = 10,
                limit_times = -1,
                rate = 2000,
              },
              {
                idx = 11,
                limit_times = -1,
                rate = 300,
              },
            },
          },
        },
      },
      help_time = {
        1736906400000,
        1737993599000,
      },
      up_second = 20000,
      cost_help_num = 1,
      max_help_num = 200,
      minicoin_limit = 18,
      redpkg_gettime_limit = {
        time1 = 3,
        time2 = 5,
      },
      currency_cfg = {
        name = '助力券',
        desc = '可用来助力奖池进度',
        iconUrl = 'https://webpicture.mini1.cn/20241231/0956204b629f20-cdbf-2b83-ad6a-e925731a3c77.png',
      },
    },
  },
}