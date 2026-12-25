 {
  cfg = {
    pos_info = {
      {
        pos_id = 1,
        name = '兔子',
      },
      {
        pos_id = 2,
        name = '狗',
      },
      {
        pos_id = 3,
        name = '猪',
      },
      {
        pos_id = 4,
        name = '猫',
      },
      {
        pos_id = 5,
        name = '鸡',
      },
    },
    interactacts = {
      {
        id = 1,
        act_name = '洗澡',
        power = 10,
        weight = 12,
        add_favor = 10,
      },
      {
        id = 2,
        act_name = '玩耍',
        power = 5,
        weight = 22,
        add_favor = 5,
      },
      {
        id = 3,
        act_name = '吃东西',
        power = 5,
        weight = 22,
        add_favor = 5,
      },
      {
        id = 4,
        act_name = '抚摸',
        power = 5,
        weight = 22,
        add_favor = 5,
      },
      {
        id = 5,
        act_name = '散步',
        power = 5,
        weight = 22,
        add_favor = 5,
      },
    },
    progress_rewards = {
      {
        progress = 100,
        items = {
          {
            id = 10065,
            num = 100,
          },
        },
        idx = 1,
      },
      {
        progress = 200,
        items = {
          {
            id = 10065,
            num = 300,
          },
        },
        idx = 2,
      },
      {
        progress = 300,
        items = {
          {
            id = 10069,
            num = 10,
          },
        },
        idx = 3,
      },
      {
        progress = 500,
        items = {
          {
            id = 10069,
            num = 10,
          },
        },
        idx = 4,
      },
      {
        progress = 700,
        items = {
          {
            id = 39549,
            num = 1,
          },
        },
        idx = 5,
      },
    },
    task_cfg = {
      task_gid = 'Act_126_1',
      task_reward = {
        {
          task_id = 1,
          tab_type = 1,
          score = 10,
        },
        {
          task_id = 2,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 3,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 4,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 5,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 6,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 7,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 8,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 9,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 10,
          tab_type = 1,
          score = 20,
        },
        {
          task_id = 11,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 12,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 13,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 14,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 15,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 16,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 17,
          tab_type = 2,
          score = 10,
        },
        {
          task_id = 18,
          tab_type = 2,
          score = 20,
        },
        {
          task_id = 19,
          tab_type = 2,
          score = 20,
        },
      },
    },
    ctrl_cfg = {
      switch = 1,
      startTime = 1758765600000,
      endTime = 1760889599000,
      version_min = '1.50.0',
    },
    rule = '1、活动时间：9.25-10.19  \n2、玩法介绍：首次登录免费赠送20体力。完成任务获取饲养体力，消耗体力满足动物所需即可获得好感度。累计好感度可以领取对应奖励。前往生存冒险可以饲养更多动物哟~  \n3、详细规则介绍：  \n①动物互动行为有：洗澡、玩耍、吃饭、抚摸、散步  \n②所需要的体力：洗澡-10、玩耍-5、吃饭-5、抚摸-5、散步-5  \n③对应给的好感度:：洗澡-10、玩耍-5、吃饭-5、抚摸-5、散步-5  \n④动物行为的触发概率：洗澡-12%、玩耍-22%、吃饭-22%、抚摸-22%、散步-22%  \n⑤完成动物行为有10分钟的等待期，在等待期点击动物会有表情互动哟~  \n',
    ext_cfgs = {
      cd_time = 10,
      act_time = 3,
      init_power = 20,
      topic_id = 'o:293',
      jumpCfg = {
        name = '迷你赛季',
        id = 100037,
        vParam = '{tab=2}',
        status = '1',
        _id = '0Z9gbEQekH1A1HuP1wggv',
      },
    },
    aid = '1000',
  },
}