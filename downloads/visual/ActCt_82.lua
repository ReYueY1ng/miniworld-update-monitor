{
  template = {
    {
      id = 'ActCt_82_2',
      main_title = '灵雀幻翎',
      second_title = '灵雀幻翎',
      act_rule = '灵雀幻翎——限定羽翼外观闪亮登场  \n1. 活动时间：2026年10月29日10点至2027年2月3日24点  \n  \n2. 活动介绍：  \n（1）消耗10迷你币即可购买幸运烟花×1，同时获赠幻翎券×1  \n（2）获得【灵雀幻翎】奖励后，将立即获得该活动中其余所有未获得的奖励  \n（3）活动前4次抽取必定获得打折券，可用于后续抽取消耗折扣  \n（4）每轮抽取所需要的幻翎券数量将随抽取轮次递增  \n  \n3. 灵雀幻翎初始概率公示：  \n（1）灵雀幻翎（永久）：0.1%  \n（2）萦汐雀华：15.7%  \n（3）青雀环岚：10.53%  \n（4）新年御守×8：26.31%  \n（5）祈愿烟火×8：21.05%  \n（6）晶能核心×588：10.53%  \n（7）晶能核心×288：15.78%  \n  \n4. 每轮抽取所需幻翎券数量（未打折）公示：       \n（1）第1轮：幻翎券×8      \n（2）第2轮：幻翎券×38     \n（3）第3轮：幻翎券×88  \n（4）第4轮：幻翎券×128     \n（5）第5轮：幻翎券×188      \n（6）第6轮：幻翎券×268   \n（7）第7轮：幻翎券×368  \n  \n5. 幻翎券将在活动结束后统一回收，请在活动期间内及时使用。逾期的幻翎券将会失效，无法补发  \n  \n6. 活动最终解释权归迷你世界官方所有',
      act_ctrl = {
        switch = 1,
        startTime = 1793239200000,
        endTime = 1801670399000,
        version_min = '1.60.0',
      },
      coin_cfg = {
        coin_id = 10150,
        cost = {
          {
            id = 10002,
            num = 10,
          },
        },
        rewards = {
          {
            id = 12754,
            num = 1,
          },
          {
            id = 10150,
            num = 1,
          },
        },
      },
      prize_pool = {
        {
          idx = 1,
          item_id = 10069,
          item_num = 588,
          weight = 1350,
        },
        {
          idx = 2,
          item_id = 43004,
          item_num = 8,
          weight = 2700,
        },
        {
          idx = 3,
          item_id = 39910,
          item_num = 1,
          weight = 1350,
        },
        {
          idx = 4,
          item_id = 43018,
          item_num = 8,
          weight = 3375,
        },
        {
          idx = 5,
          item_id = 10069,
          item_num = 288,
          weight = 2025,
        },
        {
          idx = 6,
          item_id = 39909,
          item_num = 1,
          weight = 2025,
        },
        {
          idx = 7,
          item_id = 39908,
          item_num = 1,
          weight = 1,
          is_final = 1,
        },
      },
      lottery_discount_cfg = {
        {
          round = 1,
          cost_num = 8,
          discount_list = {
            {
              discount = 50,
              weight = 10,
            },
          },
        },
        {
          round = 2,
          cost_num = 38,
          discount_list = {
            {
              discount = 50,
              weight = 10,
            },
          },
        },
        {
          round = 3,
          cost_num = 88,
          discount_list = {
            {
              discount = 50,
              weight = 15,
            },
          },
        },
        {
          round = 4,
          cost_num = 128,
          discount_list = {
            {
              discount = 50,
              weight = 30,
            },
          },
        },
        {
          round = 5,
          cost_num = 188,
          discount_list = {
            {
              discount = 50,
              weight = 10,
            },
            {
              discount = 100,
              weight = 90,
            },
          },
        },
        {
          round = 6,
          cost_num = 268,
          discount_list = {
            {
              discount = 50,
              weight = 1,
            },
            {
              discount = 100,
              weight = 99,
            },
          },
        },
        {
          round = 7,
          cost_num = 368,
          discount_list = {
            {
              discount = 50,
              weight = 1,
            },
            {
              discount = 100,
              weight = 99,
            },
          },
        },
      },
      com_cfg = {
        act_title_img = 'https://webpicture.mini1.cn/20260921/150949bdbb35ba-52f8-1858-6054-15de21a2dc8c.png',
        lotterytips = '获得灵雀幻翎赠送全部未获得奖励',
        saletips = '前4次召唤必享有折扣',
        final_tips = '恭喜！你抽到了灵雀幻翎，立即获得其他全部奖励',
        sale_hide_times = 4,
      },
      pre_reward_list = {
        {
          idx = 1,
          item_id = 39908,
          item_num = 1,
        },
        {
          idx = 2,
          item_id = 39910,
          item_num = 1,
        },
        {
          idx = 3,
          item_id = 39909,
          item_num = 1,
        },
        {
          idx = 4,
          item_id = 43004,
          item_num = 8,
        },
        {
          idx = 5,
          item_id = 43018,
          item_num = 8,
        },
        {
          idx = 6,
          item_id = 10069,
          item_num = 288,
        },
        {
          idx = 7,
          item_id = 10069,
          item_num = 588,
        },
      },
    },
  },
}