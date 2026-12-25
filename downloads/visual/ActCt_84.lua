{
  template = {
    {
      id = 'ActCt_84_1',
      rule = '1、活动时间：1月22日-3月3日  \n①1月22日 10点活动地图开放农业与村庄互动区域  \n②2月10日 10点活动地图开放动物之家互动区域  \n2、活动说明：  \n①农场打卡：进入活动地图前往指定点打卡即可成功且收获幸福值  \n②动物打卡：进入活动地图前往指定动物区域，喂养指定动物可成功打卡且收获幸福值  \n②点亮烟花：进入活动地图释放不同的烟花且即可点亮对应烟花且收获幸福值（重复放同一种烟花不会重复增加幸福值）  \n③成功打卡、点亮烟花单次可获得幸福值*10。点亮烟花最多可获得幸福值*50，活动期间最多总可获得幸福值*150  \n3、累计幸福值即可领取奖励',
      act_ctrl = {
        switch = 1,
        startTime = 1769047200000,
        endTime = 1772553599000,
        version_min = '1.53.0',
      },
      progress_rewards = {
        {
          idx = 1,
          progress = 10,
          items = {
            {
              id = 10075,
              num = 10,
            },
          },
          jumpInfo = {
            name = '家具投放活动133）',
            id = 100057,
            status = '1',
            _id = 'VJQ5uPou1S6XqLEbZTAAJ',
          },
          jump_txt = '前往使用',
        },
        {
          idx = 2,
          progress = 30,
          items = {
            {
              id = 100871,
              num = 1,
            },
          },
          reward_icon = 'https://webpicture.mini1.cn/20250710/145149502f8891-649e-cfd1-c4b0-166165a78af4.png',
          tips_icon = 'https://webpicture.mini1.cn/20260109/1828118b0139d2-08ab-8c3a-d332-65b8bb3e18a1.png',
        },
        {
          idx = 3,
          progress = 50,
          items = {
            {
              id = 10075,
              num = 15,
            },
          },
          jumpInfo = {
            name = '家具投放活动133）',
            id = 100057,
            status = '1',
            _id = 'VJQ5uPou1S6XqLEbZTAAJ',
          },
          jump_txt = '前往使用',
        },
        {
          idx = 4,
          progress = 80,
          items = {
            {
              id = 39694,
              num = 1,
            },
          },
          is_big = true,
        },
        {
          idx = 5,
          progress = 120,
          items = {
            {
              id = 10075,
              num = 20,
            },
          },
          jumpInfo = {
            name = '家具投放活动133）',
            id = 100057,
            status = '1',
            _id = 'VJQ5uPou1S6XqLEbZTAAJ',
          },
          jump_txt = '前往使用',
        },
        {
          idx = 6,
          progress = 150,
          items = {
            {
              id = 97954,
              num = 1,
            },
          },
        },
      },
      task_cfg = {
        group_id = 'ActCt_84_1',
        task_list = {
          {
            score = 10,
            task_reward = {
              {
                task_id = 1,
              },
              {
                task_id = 2,
              },
              {
                task_id = 3,
              },
              {
                task_id = 4,
              },
              {
                task_id = 5,
              },
            },
            idx = '1',
          },
          {
            score = 10,
            task_reward = {
              {
                task_id = 6,
                task_name = '祈福古树',
              },
              {
                task_id = 7,
                task_name = '风车物语',
              },
              {
                task_id = 8,
                task_name = '温馨小筑',
              },
              {
                task_id = 9,
                task_name = '田园絮语',
              },
              {
                task_id = 10,
                task_name = '仓鼠之家',
              },
            },
            idx = '2',
          },
          {
            score = 10,
            idx = '3',
            task_reward = {
              {
                task_id = 11,
                task_name = '绵羊',
              },
              {
                task_id = 12,
                task_name = '奶牛',
              },
              {
                task_id = 13,
                task_name = '野生牛',
              },
              {
                task_id = 14,
                task_name = '野山羊',
              },
              {
                task_id = 16,
                task_name = '仓鼠',
              },
            },
          },
        },
      },
      tab_info = {
        {
          tab_name = '农业与村庄',
          task_idx = '2',
          tab_share_name = '农业',
        },
        {
          tab_name = '动物之家',
          open_time = 1770688800000,
          task_idx = '3',
          tab_share_name = '动物',
          open_time_1 = 1770688800000,
        },
      },
      ext_cfg = {
        unOpen_tips = '2月10日 10点开启',
        update_tips = '更新失败，请重新更新！',
        jump_text = '前往农田与村庄',
        jump_desc = '找烟花、放烟花获得幸福值',
        jump_text_animal = '前往动物之家',
      },
      jump_mapId = 22260815496191,
      topic_id = 'o:308',
      topic_txt = '我的烟花打卡进度',
      jump_mapId_final = 22260815496191,
    },
  },
}