{
  template = {
    {
      mainTitle = '假日充能',
      id = 'ActCt_99_1',
      rule = '1、活动时间：4月23日-5月17日  \n2、活动说明：活动期间，每日登录并施放魔法，即可随机唤醒一种魔法符文。不同符文蕴含不同能量，可转化为数量不等的[假日充能币]。积攒充能币，兑换属于你的假日奖励！',
      act_ctrl = {
        switch = 1,
        startTime = 1776909600000,
        endTime = 1779033599000,
        version_min = '1.55.0',
      },
      magic_list = {
        {
          id = 1,
          name = '绿色魔法',
          role_bubble_str = '小',
        },
        {
          id = 2,
          name = '蓝色魔法',
          role_bubble_str = '中',
        },
        {
          id = 3,
          name = '紫色魔法',
          role_bubble_str = '大',
        },
      },
      rate_pool = {
        {
          id = 1,
          rates = {
            {
              magic_id = 1,
              weight = 50,
              times = {
                min = 5,
                max = 5,
              },
            },
            {
              magic_id = 2,
              weight = 50,
              times = {
                min = 10,
                max = 10,
              },
            },
            {
              magic_id = 3,
              weight = 50,
              times = {
                min = 15,
                max = 15,
              },
            },
          },
        },
        {
          id = 2,
          rates = {
            {
              magic_id = 1,
              weight = 30,
              times = {
                min = 5,
                max = 5,
              },
            },
            {
              magic_id = 2,
              weight = 50,
              times = {
                min = 10,
                max = 10,
              },
            },
            {
              magic_id = 3,
              weight = 50,
              times = {
                min = 15,
                max = 15,
              },
            },
          },
        },
        {
          id = 3,
          rates = {
            {
              magic_id = 1,
              weight = 30,
              times = {
                min = 5,
                max = 5,
              },
            },
            {
              magic_id = 2,
              weight = 50,
              times = {
                min = 10,
                max = 10,
              },
            },
            {
              magic_id = 3,
              weight = 60,
              times = {
                min = 15,
                max = 15,
              },
            },
          },
        },
      },
      signin_award = {
        {
          reward_base_coin = 1,
          rate_pool_id = 1,
          signin_days = 0,
        },
        {
          reward_base_coin = 1,
          rate_pool_id = 2,
          signin_days = 3,
        },
        {
          reward_base_coin = 1,
          rate_pool_id = 3,
          signin_days = 5,
        },
      },
      exchange_shop = {
        {
          goods = {
            id = 97971,
            num = 1,
          },
          cost = 100,
          limit = 1,
          id = 1,
        },
        {
          goods = {
            id = 11518,
            num = 1,
          },
          cost = 5,
          limit = 10,
          id = 2,
        },
        {
          goods = {
            id = 11520,
            num = 1,
          },
          cost = 5,
          limit = 10,
          id = 3,
        },
        {
          goods = {
            id = 11522,
            num = 1,
          },
          id = 4,
          cost = 5,
          limit = 15,
        },
        {
          goods = {
            id = 17015,
            num = 1,
          },
          id = 5,
          cost = 5,
          limit = 10,
        },
        {
          goods = {
            id = 17001,
            num = 1,
          },
          id = 6,
          limit = 5,
          cost = 5,
        },
        {
          goods = {
            id = 38403,
            num = 1,
          },
          cost = 60,
          limit = 1,
          id = 7,
        },
        {
          goods = {
            id = 38404,
            num = 1,
          },
          cost = 60,
          limit = 1,
          id = 8,
        },
        {
          goods = {
            id = 38405,
            num = 1,
          },
          id = 9,
          limit = 1,
          cost = 60,
        },
        {
          goods = {
            id = 22306,
            num = 1,
          },
          id = 10,
          limit = 1,
          cost = 60,
        },
        {
          goods = {
            id = 39253,
            num = 1,
          },
          id = 11,
          limit = 1,
          cost = 60,
        },
        {
          goods = {
            id = 39160,
            num = 1,
          },
          id = 12,
          limit = 1,
          cost = 60,
        },
        {
          goods = {
            num = 1,
            id = 39159,
          },
          id = 13,
          limit = 1,
          cost = 60,
        },
        {
          goods = {
            id = 98912,
            num = 1,
          },
          id = 14,
          cost = 80,
          limit = 1,
        },
        {
          id = 15,
          goods = {
            id = 49005,
            num = 1,
          },
          cost = 5,
          limit = 10,
        },
        {
          id = 16,
          goods = {
            id = 12988,
            num = 1,
          },
          cost = 5,
          limit = 10,
        },
        {
          id = 17,
          goods = {
            id = 43000,
            num = 1,
          },
          cost = 1,
          limit = 10,
        },
      },
      show_reward_list = {
        {
          id = 97971,
        },
        {
          id = 11518,
        },
        {
          id = 17001,
        },
        {
          id = 38403,
        },
        {
          id = 38404,
        },
        {
          id = 38405,
        },
        {
          id = 22306,
        },
        {
          id = 39253,
        },
        {
          id = 39160,
        },
        {
          id = 39159,
        },
        {
          id = 98912,
        },
      },
      bubble_cfg = {
        unsign_show_time = 2,
        sign_show_time = 3,
        unsign_text = '看看今日使用什么魔法',
        sign_text = '明日再来',
      },
      coin_limit = 500,
    },
  },
}