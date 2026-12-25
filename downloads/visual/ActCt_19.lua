{
  template = {
    {
      id = 'ActCt_19_1',
      main_title = '[color=#ff9900]全民瓜分百万迷你币[/color]',
      second_title = '春节限定活动',
      act_rule = '1、活动时间：2024年1月30日 10点—2月10日 24点  \n2、瓜分开启时间  \n第一轮瓜分时间为2月9日 （10点-23点）  \n第二轮瓜分时间为2月10日 （10点-23点）  \n3、活动玩法介绍：完成每日任务即可获得福卡，获得福卡（任意1张）即可参加瓜分活动。每开启一轮瓜分，单用户仅限参与1次。每次瓜分100%可获得迷你币或者迷你豆，最高可获得2024迷你豆或者2024迷你币  \n4、如何收集福卡：每收集1张福卡瓜分到迷你币的概率提升10%，最高可提升至70%。集卡抽到隐藏款还可额外获得66迷你币  \n5、瓜分奖池的奖励内容：百万迷你币+无限量迷你豆（瓜分奖池的概率根据用户收集的福卡数量决定）  \n6、活动最终解释权归迷你世界官方所有  \n  \n',
      act_ctrl = {
        switch = 1,
        startTime = 1706580000000,
        endTime = 1707580800000,
        version_min = '1.33.0',
      },
      normal_bg = 'https://webpicture.mini1.cn/20240103/101456aa24e81d-c8f1-0c7f-d7fe-ea373ebe79d7.png',
      special_bg = 'https://webpicture.mini1.cn/20240103/101602ce5045a7-f593-10d9-fec3-b5ca86ec67ed.png',
      card_list = {
        {
          card_type = 1,
          card_id = 'card_1',
          name = '星灵福卡',
          desc = '星灵祝您龙年大吉！每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/1919548b71df04-0d82-6663-2193-f09940735a81.png',
        },
        {
          card_type = 1,
          card_id = 'card_2',
          name = '兔美美福卡',
          desc = '兔美美祝您龙运当头！每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/19200142033d3b-7803-3d11-e6e3-0f7fed6e638c.png',
        },
        {
          card_type = 1,
          card_id = 'card_3',
          name = '胖哒福卡',
          desc = '胖哒祝您万事兴\'龙\'！每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/1920060672d072-3e19-cba5-64a7-4e7cc9efeeec.png',
        },
        {
          card_type = 1,
          card_id = 'card_4',
          name = '熊孩子福卡',
          desc = '熊孩子祝您龙马精神！每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/1920109294c281-4e83-88de-cd21-3071de4a4c55.png',
        },
        {
          card_type = 1,
          card_id = 'card_5',
          name = '迷斯拉福卡',
          desc = '迷斯拉祝您龙腾虎跃！每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/1920146b942035-5848-e8fd-473b-399de0e25227.png',
        },
        {
          card_type = 2,
          card_id = 'card_6',
          name = '龙小宝福卡',
          desc = '龙小宝说抽中此福卡的概率是万分之一，莫非你真是天命之人',
          iconUrl = 'https://webpicture.mini1.cn/20240103/19201820e5d611-8b57-b718-77a7-7f396c0e52ee.png',
        },
        {
          card_type = 3,
          card_id = 'card_7',
          name = '隐藏福卡',
          desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
          iconUrl = 'https://webpicture.mini1.cn/20240103/101602ce5045a7-f593-10d9-fec3-b5ca86ec67ed.png',
        },
      },
      lottery_time_conf = {
        {
          id = 1,
          startTime = 1707444000000,
          endTime = 1707490800000,
        },
        {
          id = 2,
          startTime = 1707530400000,
          endTime = 1707577200000,
        },
      },
      lottery_cfg = {
        repeat_minib = 0,
        card_5_pool = {
          {
            items = {
              {
                id = 10002,
                num = 2024,
                type = 1,
              },
            },
            limit_times = 100,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 10,
          },
          {
            items = {
              {
                id = 10002,
                num = 68,
                type = 1,
              },
            },
            limit_times = 1000,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 300,
          },
          {
            items = {
              {
                id = 10002,
                num = 58,
                type = 1,
              },
            },
            limit_times = 1000,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 400,
          },
          {
            items = {
              {
                id = 10002,
                num = 38,
                type = 1,
              },
            },
            limit_times = 10000,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 100,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10002,
                num = 28,
                type = 1,
              },
            },
            limit_times = 10000,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 100,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 2024,
                type = 1,
              },
            },
            limit_times = 20000,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 100,
            rate5 = 100,
          },
          {
            items = {
              {
                id = 10000,
                num = 888,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 0,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 100,
          },
          {
            items = {
              {
                id = 10000,
                num = 588,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 0,
            rate2 = 0,
            rate3 = 100,
            rate4 = 0,
            rate5 = 100,
          },
          {
            items = {
              {
                id = 10000,
                num = 388,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 0,
            rate2 = 0,
            rate3 = 100,
            rate4 = 100,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 268,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 0,
            rate2 = 800,
            rate3 = 0,
            rate4 = 0,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 218,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 0,
            rate2 = 500,
            rate3 = 0,
            rate4 = 0,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 199,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 500,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 188,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 500,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 0,
          },
          {
            items = {
              {
                id = 10000,
                num = 166,
                type = 1,
              },
            },
            limit_times = -1,
            rate1 = 1000,
            rate2 = 0,
            rate3 = 0,
            rate4 = 0,
            rate5 = 0,
          },
        },
        hidden_rewards = {
          items = {
            {
              id = 10002,
              num = 66,
              type = 1,
            },
          },
          rate = 0,
          limit_times = 1000,
        },
      },
      carousel_list = {
        {
          startTime = 1706580000000,
          endTime = 1707490800000,
          carousel = {
            {
              text = '全民参与百万瓜分迷你币咯！',
            },
            {
              text = '瓜分时间2月9日 10点-23点',
            },
            {
              text = '最高可获得2024迷你币！',
            },
            {
              text = '收集福卡100%中奖，最高可获得2024迷你豆！',
            },
            {
              text = '抽到隐藏福卡即可获得66迷你币！',
            },
            {
              text = '获得福卡即可参与瓜分迷你币！',
            },
            {
              text = '每收集一张福卡抽到迷你币的概率增加10%（最高提升到70%）',
            },
            {
              text = '每轮抽奖，单用户只能参与1次！',
            },
          },
        },
        {
          startTime = 1707490800000,
          endTime = 1707577200000,
          carousel = {
            {
              text = '全民参与百万瓜分迷你币咯！',
            },
            {
              text = '获得福卡即可参与瓜分迷你币活动！',
            },
            {
              text = '每轮抽奖，单用户只能参与1次！',
            },
            {
              text = '收集福卡100%中奖，最高可获得2024迷你豆！',
            },
            {
              text = '第二轮瓜分启动时间：2月10日 10点-23点',
            },
            {
              text = '瓜分百万迷你币获得即将开始，快叫上朋友一起吧！',
            },
          },
        },
      },
      task_list = {
        {
          day = 1,
          task_id = 190111,
          reward_list = {
            {
              id = '10000',
              num = 88,
              type = 1,
            },
            {
              id = 'card_1',
              num = 1,
              type = 4,
              name = '福卡',
              desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 2,
          task_id = 190112,
          reward_list = {
            {
              id = '10000',
              num = 88,
              type = 1,
            },
            {
              id = 'card_2',
              num = 1,
              type = 4,
              name = '福卡',
              desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 3,
          task_id = 190113,
          reward_list = {
            {
              id = '10000',
              num = 88,
              type = 1,
            },
            {
              id = 'card_3',
              num = 1,
              type = 4,
              name = '福卡',
              desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 4,
          task_id = 190114,
          reward_list = {
            {
              id = '10000',
              num = 120,
              type = 1,
            },
            {
              id = 'card_4',
              num = 1,
              type = 4,
              name = '福卡',
              desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 5,
          task_id = 190115,
          reward_list = {
            {
              id = '10000',
              num = 166,
              type = 1,
            },
            {
              id = 'card_5',
              num = 1,
              type = 4,
              name = '福卡',
              desc = '收集福卡即可参与瓜分活动，每收集一张福卡抽到迷你币概率提升10%',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 6,
          task_id = 190116,
          reward_list = {
            {
              id = '10000',
              num = 188,
              type = 1,
            },
            {
              id = 'card_7',
              num = 1,
              type = 4,
              name = '隐藏福卡',
              desc = '抽到隐藏福卡可额外获得66迷你币',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
        {
          day = 7,
          task_id = 190117,
          reward_list = {
            {
              id = '10000',
              num = 188,
              type = 1,
            },
            {
              id = 'card_7',
              num = 1,
              type = 4,
              name = '隐藏福卡',
              desc = '抽到隐藏福卡可额外获得66迷你币',
              iconUrl = 'https://webpicture.mini1.cn/20240103/195148f715dde6-6da0-bd7c-cbb8-8557db0144b1.png',
            },
          },
        },
      },
      share_cfg = {
        shareText = '叫上朋友一起瓜分百万迷你币！比一比谁抢的多',
        dynamicText = '朋友们~官方送百万迷你币拉~快来参加',
        shareUrl = 'https://webpicture.mini1.cn/20240115/12391057e27687-c594-ad55-bd0e-b1f4dfa09b6a.jpg',
      },
      show_probability = 10,
      carousel = '全民瓜分百万迷你币',
    },
  },
}