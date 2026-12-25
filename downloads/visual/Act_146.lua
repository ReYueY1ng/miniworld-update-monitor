 {
  cfg = {
    rule = '1、活动时间  \n2026年12月22日10:00:00-2027年1月21日23:59:59  \n  \n2、活动简介  \n【金鹿踏雪】特效臻品阁限时开启。参与活动并抽取琉月秘钥，可解锁多款特效装扮和同主题限定播报！  \n  \n3、参与方式  \n（1）消耗10迷你币，即可获得幸运烟花*1，并额外获赠流荧星砂*1；  \n（2）消耗一定数量的流荧星砂即可翻开卡片，并获得卡面上对应的道具奖励。卡片奖励不会重复获得，最多4抽必得琉月秘钥；  \n（3）抽中琉月秘钥后可立即开启宝箱，并随机获得一件当期限定特效装扮，宝箱奖励不会重复获得；  \n（4）集齐6款特效装扮后，可领取限定主题播报：鹿鸣铃带。  \n  \n4、抽取价格：  \n（1）每次抽中琉月秘钥并开启宝箱后，将进入新一轮翻卡，累计共6轮。每轮单次翻卡所需的星砂数量如下：  \n第1轮：10  \n第2轮：12  \n第3轮：16  \n第4轮：20  \n第5轮：20  \n第6轮：20  \n（2）每轮开启时有概率触发随机折扣，触发后该轮消耗流荧星砂数量将相应减少。  \n  \n5、卡片概率公示：  \n礼物-棒棒糖  31.25%   \n礼物-纸鹤     31.25%  \n迷你豆	        31.25%  \n琉月秘钥	    6.25%  \n  \n6、宝箱概率公示：  \n脚印特效-初雪鹿鸣   49.38%  \n手部特效-流金铃带   32.92%  \n面部特效-双树生光   14.30%  \n头部特效-金羽初雪   2.75%  \n拖尾特效-踏雪金鹿   0.55%  \n背景特效-雪夜铃树   0.10%  \n  \n7、注意事项：  \n活动结束后，未使用的流荧星砂将自动清零，未领取的奖励不可补领。请及时消耗流荧星砂并领取奖励。',
    aid = 'Act_146_4',
    ctrl_cfg = {
      switch = 1,
      startTime = 1797904800000,
      endTime = 1800547199000,
      version_min = '1.60.0',
    },
    coin_cfg = {
      coin_id = 10148,
      init_coin = 0,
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
          id = 10148,
          num = 1,
        },
      },
      return_switch = true,
      return_ratio = 10,
    },
    free_draw_cfg = {
      is_open = 1,
      count = 1,
    },
    round_cfg = {
      {
        round = 1,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 3,
            weight = 20,
            cost_num = 3,
            discount = 3,
          },
          {
            idx = 2,
            weight = 80,
            cost_num = 5,
            discount = 5,
          },
          {
            idx = 1,
            weight = 0,
            cost_num = 10,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 1,
            weight = 80000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 1,
            weight = 80000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 68,
            weight = 1000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 1,
          },
        },
      },
      {
        round = 2,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 2,
            weight = 100,
            cost_num = 6,
            discount = 5,
          },
          {
            idx = 1,
            weight = 0,
            cost_num = 12,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 1,
            weight = 5000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 1,
            weight = 5000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 128,
            weight = 5000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 10,
          },
        },
      },
      {
        round = 3,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 2,
            weight = 100,
            cost_num = 8,
            discount = 5,
          },
          {
            idx = 1,
            weight = 0,
            cost_num = 16,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 2,
            weight = 5000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 2,
            weight = 5000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 188,
            weight = 5000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 10,
          },
        },
      },
      {
        round = 4,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 2,
            weight = 100,
            cost_num = 12,
            discount = 6,
          },
          {
            idx = 1,
            weight = 0,
            cost_num = 20,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 2,
            weight = 5000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 2,
            weight = 5000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 268,
            weight = 5000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 1000,
          },
        },
      },
      {
        round = 5,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 2,
            weight = 100,
            cost_num = 16,
            discount = 8,
          },
          {
            idx = 1,
            weight = 0,
            cost_num = 20,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 3,
            weight = 5000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 3,
            weight = 5000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 388,
            weight = 5000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 1000,
          },
        },
      },
      {
        round = 6,
        key_id = 10149,
        cost_random_cfg = {
          {
            idx = 2,
            weight = 100,
            cost_num = 18,
            discount = 9,
          },
          {
            idx = 1,
            weight = 100,
            cost_num = 20,
          },
        },
        small_pool = {
          {
            idx = 1,
            item_id = 43027,
            item_num = 3,
            weight = 5000,
          },
          {
            idx = 2,
            item_id = 43028,
            item_num = 3,
            weight = 5000,
          },
          {
            idx = 3,
            item_id = 10000,
            item_num = 588,
            weight = 5000,
          },
          {
            idx = 4,
            item_id = 10149,
            item_num = 1,
            weight = 500,
          },
        },
      },
    },
    big_pool = {
      {
        idx = 6,
        item_id = 39990,
        item_num = 1,
        weight = 250,
        is_final = 0,
        item_url = 'https://webpicture.mini1.cn/20261211/10475398ae5dea-60be-71fc-7c2a-f92a23e85015.png',
        item_pos = '-13,-150,150',
        auto_show = true,
        item_scale = 0.8,
        item_angle = 0,
      },
      {
        idx = 5,
        item_id = 39987,
        item_num = 1,
        weight = 35000,
        is_final = 0,
        item_url = 'https://webpicture.mini1.cn/20261211/104735dd284bcd-c450-7845-feaa-b1e4c33bc2be.png',
        item_pos = '0,30,0',
        auto_show = true,
        item_scale = 1.1,
        item_angle = 0,
        item_camera_fov = 20,
        item_camera_look_at = '23,330,880,23,192,88',
      },
      {
        idx = 4,
        item_id = 39991,
        item_num = 1,
        weight = 1300,
        is_final = 0,
        item_pos = '-27,-290,0',
        item_url = 'https://webpicture.mini1.cn/20261211/1047013885dccc-52e2-66c2-0156-7b7a4a1eaa69.png',
        item_scale = 1.5,
        item_angle = -13,
        auto_show = true,
      },
      {
        idx = 1,
        item_id = 39989,
        item_num = 1,
        weight = 10,
        is_final = 1,
        item_url = 'https://webpicture.mini1.cn/20261211/104450358b5dc4-bb78-ef0d-4cfa-adbec5d3ba0d.png',
        item_pos = '-5,0,150',
        auto_show = true,
        item_scale = 0.4,
      },
      {
        idx = 3,
        item_id = 39986,
        item_num = 1,
        weight = 6500,
        is_final = 0,
        item_pos = '3, 50, 500',
        item_url = 'https://webpicture.mini1.cn/20261211/104641e9f2bba8-6986-bd94-1aa5-546beff77a5e.png',
        auto_show = true,
        item_scale = 1.5,
        item_angle = -12,
      },
      {
        idx = 2,
        item_id = 39988,
        item_num = 1,
        weight = 50,
        is_final = 0,
        item_pos = '-15,30,1000',
        item_url = 'https://webpicture.mini1.cn/20261211/104524e3439b42-a604-7464-369c-eaf1ea388f28.png',
        auto_show = true,
        item_scale = 1.4,
      },
    },
    collect_reward = {
      {
        id = 90023,
        num = 1,
      },
    },
    ext_cfg = {
      switch_time = 9,
      act_name = '金鹿踏雪',
    },
  },
}