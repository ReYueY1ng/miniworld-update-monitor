{
  template = {
    {
      id = 'ActCt_66_1',
      rule = '1、活动时间：更新后-7月27日  \n2、玩法介绍：完成任务获得拼图碎片包，使用拼图碎片包即可随机开出不同的拼图碎片。有概率会重复获得相同的碎片，首次拥有单碎片且点亮对应碎片即可获得点亮奖励，重复碎片会自动折算成迷你季经验卡。  \n3、地图任务完成要求：仅限于统计活动地图（机械时代）游玩的数据，创建自己的机械时代地图内的游玩数据，不计算到活动数据中。  \n4、点亮奖励：随机获得1~3个晶能核心  \n5、重复碎片折算奖励：1张重复的碎片会折算成普通经验卡*1（迷你季专用道具）。此经验卡会自动发送到仓库，需要前往仓库使用且可以在任意赛季使用。  \n备注：使用手轮驱动任意机械任务，手机端需要用手点击手轮才能完成',
      act_ctrl = {
        switch = 1,
        startTime = 1750903200000,
        endTime = 1753631999000,
        version_min = '1.47.0',
      },
      card_nums = 18,
      rate_list = {
        {
          from_times = 21,
          to_times = 30,
          card_limit = 18,
        },
        {
          from_times = 11,
          to_times = 20,
          card_limit = 12,
        },
        {
          from_times = 1,
          to_times = 10,
          card_limit = 6,
        },
      },
      progress_rewards = {
        {
          idx = 4,
          progress = 18,
          rewards = {
            {
              id = 33242,
              num = 1,
            },
          },
        },
        {
          idx = 3,
          progress = 12,
          rewards = {
            {
              id = 100856,
              num = 1,
            },
          },
          jumpInfo = {
            name = '商城仓库-道具',
            id = 101000,
            sParam = '{tab=35}',
            vParam = '{tabParam = {autoSelectItemID = 100856}}',
            status = '1',
            _id = 'Oy8DXeNGoOyEhd7WCTntd',
          },
        },
        {
          idx = 2,
          progress = 8,
          rewards = {
            {
              id = 43002,
              num = 1,
            },
          },
        },
        {
          idx = 1,
          progress = 3,
          rewards = {
            {
              id = 101356,
              num = 1,
            },
          },
          jumpInfo = {
            name = '商城仓库-道具',
            id = 101000,
            sParam = '{tab=35}',
            vParam = '{tabParam = {autoSelectItemID = 101356}}',
            status = '1',
            _id = 'Oy8DXeNGoOyEhd7WCTntd',
          },
        },
      },
      unlock_rewards = {
        first_id = 10069,
        repeated = 10070,
        rate_list = {
          {
            rate = 300,
            num = 1,
          },
          {
            rate = 300,
            num = 2,
          },
          {
            rate = 100,
            num = 3,
          },
        },
        repeated_num = 1,
      },
      task_cfg = {
        group_id = 'ActCt_66_1',
        task_list = {
          {
            task_id = 1,
            task_type = 1,
            order = 1,
            score = 1,
            rewards = {},
          },
          {
            task_id = 2,
            task_type = 1,
            order = 2,
            score = 3,
            rewards = {},
          },
          {
            task_id = 3,
            task_type = 1,
            order = 3,
            score = 3,
          },
          {
            task_id = 4,
            task_type = 1,
            order = 4,
            score = 3,
          },
          {
            task_id = 9,
            task_type = 1,
            order = 9,
            score = 1,
          },
          {
            task_id = 10,
            task_type = 1,
            order = 10,
            score = 1,
          },
          {
            task_id = 11,
            task_type = 1,
            order = 11,
            score = 1,
          },
          {
            task_id = 12,
            task_type = 2,
            order = 12,
            score = 1,
          },
          {
            task_id = 13,
            task_type = 2,
            order = 13,
            score = 1,
          },
          {
            task_id = 14,
            task_type = 2,
            order = 14,
            score = 1,
          },
          {
            task_id = 15,
            task_type = 2,
            order = 15,
            score = 1,
          },
          {
            task_id = 16,
            task_type = 2,
            order = 16,
            score = 1,
          },
          {
            task_id = 17,
            task_type = 2,
            order = 17,
            score = 1,
          },
          {
            task_id = 18,
            task_type = 2,
            order = 18,
            score = 1,
          },
          {
            task_id = 19,
            task_type = 2,
            order = 19,
            score = 1,
          },
        },
        task_tabInfo = {
          {
            tab_index = 1,
            tab_type = 1,
            tab_name = '日常任务',
          },
          {
            tab_index = 2,
            tab_type = 2,
            tab_name = '加速任务',
          },
        },
      },
      jump_mapId = 9723805959167,
      ext_cfg = {
        box_name = '拼图碎片包',
        box_desc = '开启即可随机获得拼图碎片*1',
        piece_url = {
          'https://webpicture.mini1.cn/20250623/15251984b00fd9-d275-13f1-2a92-40ffa34361f0.png',
          'https://webpicture.mini1.cn/20250623/15252357c828f3-2c96-2698-5202-7837d6a35404.png',
          'https://webpicture.mini1.cn/20250623/152526f3c00925-f310-1e87-0e4d-47d7afa0e210.png',
          'https://webpicture.mini1.cn/20250623/15253409e69ecd-6a70-bf22-d9e6-59ca7c18c35b.png',
          'https://webpicture.mini1.cn/20250623/15253882f85a31-0efb-e55c-afc0-7affa175008f.png',
          'https://webpicture.mini1.cn/20250623/152542a3e467b6-922a-06c3-ba95-40b913cd5ff1.png',
          'https://webpicture.mini1.cn/20250623/15254727a0045d-beb9-6304-210a-f8d1276427af.png',
          'https://webpicture.mini1.cn/20250623/152551eed029fd-c473-77ad-460e-6d5d369183f6.png',
          'https://webpicture.mini1.cn/20250623/1525598ec724c4-b2da-7a14-9370-ec453f7579e9.png',
          'https://webpicture.mini1.cn/20250623/152603b020a46d-b4bb-7622-f35b-70705a81c956.png',
          'https://webpicture.mini1.cn/20250623/1526069c0f1755-e686-f20b-2d9f-c803f4ba2237.png',
          'https://webpicture.mini1.cn/20250623/1526093cd9e4e1-8ab3-5d65-23fe-580c36067cc7.png',
          'https://webpicture.mini1.cn/20250623/152613148433bf-d1c4-8c01-6482-16f458be6ee5.png',
          'https://webpicture.mini1.cn/20250623/152616cdcc05e0-330d-e81b-b18a-682cb2b35286.png',
          'https://webpicture.mini1.cn/20250623/152620d3d511ec-3781-2b9a-831a-dba82f5181e4.png',
          'https://webpicture.mini1.cn/20250623/1526234587233a-089e-4197-8bc9-cb21e68c06dd.png',
          'https://webpicture.mini1.cn/20250623/152626ccbb76d2-c979-248d-18ac-40185e462b34.png',
          'https://webpicture.mini1.cn/20250623/1526304afced48-cc48-ce50-8e70-8a5bd168694c.png',
        },
        bg_url = 'https://webpicture.mini1.cn/20250623/152432b808dfd4-4146-634f-7ee1-a03086257c65.png',
        dikuang_url = 'https://webpicture.mini1.cn/20250701/114825113a1626-3176-8ac2-abaf-7c2c87cd9c4d.png',
      },
    },
  },
}