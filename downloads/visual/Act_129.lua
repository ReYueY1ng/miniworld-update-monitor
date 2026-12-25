 {
  cfg = {
    rule = '【活动时间】  \n2026年11月26日10:00—2027年1月3日24:00  \n  \n【活动玩法】  \n完成活动任务可获得「夜曲币」，消耗「夜曲币」即可点亮互动区域，寻找隐藏物品。  \n每点亮一个区域，均可获得晶能核心×1、1星吧唧包×1。  \n每找到一个物品，可获得抵扣券×26，活动期间累计最多可获得抵扣券×130，用于抵扣购买【双姝月宴】系列皮肤【夜琴】【叙曲】所需的部分迷你币。  \n  \n【抵扣券使用规则】  \n每张抵扣券可抵扣1迷你币，累计最多可抵扣130迷你币。  \n抵扣券仅限购买【夜琴】【叙曲】皮肤时使用。  \n抵扣券最多可分2次使用，两次合计最多使用130张。  \n  \n【皮肤购买说明】  \n【夜琴】【叙曲】原价均为398迷你币。使用130张抵扣券购买其中任意一款，最低仅需268迷你币。  \n【叙曲】将于2026年12月4日10:00正式开售；开售前可通过捆绑购买提前获得。  \n捆绑购买两款皮肤并使用130张抵扣券，最低仅需666迷你币，即可同时拥有【夜琴】【叙曲】。  \n活动结束后，即2027年1月3日24:00起，两款皮肤均恢复原价，每款398迷你币，不再享受本次活动折扣。',
    ctrl_cfg = {
      switch = 1,
      startTime = 1795658400000,
      endTime = 1798991999000,
      version_min = '1.61.0',
    },
    main_area = {
      cost = 1,
      discount_num = 26,
      reward_list = {
        {
          id = 10069,
          num = 1,
        },
        {
          id = 10207,
          num = 1,
        },
      },
      not_enough_tip = '需要消耗1个夜曲币',
    },
    task = {
      group_Id = 'Act_129_5',
      reward_list = {
        {
          id = 1,
          num = 3,
        },
        {
          id = 2,
          num = 5,
        },
        {
          id = 3,
          num = 5,
        },
        {
          id = 4,
          num = 3,
        },
        {
          id = 5,
          num = 2,
        },
      },
      jump_common = {
        name = '动态话题页',
        id = 110303,
        vParam = '{topic_id = "o:332"}',
        status = '1',
        comment = 'topic_id 参数为话题id',
        _id = 'oiS8N2ip6ZkC7tpVL6G_a',
      },
    },
    sell_info = {
      skin_info = {
        {
          item_id = 27537,
          start_time = 1795658400000,
          price = 398,
          chanese_info = '夜琴',
        },
        {
          item_id = 27538,
          start_time = 1796349600000,
          price = 398,
          chanese_info = '叙曲',
        },
      },
      animation_time = 5,
      open = {
        progress_txt = '琴音旧唱·终成双重奏！',
      },
      buy_tip_info = {
        {
          buy_status = 'out_time_select_all',
          txt = '夜琴叙曲，可获[夜琴叙曲]头像框',
        },
        {
          buy_status = 'out_time_select_first',
          txt = '黑白琴键·静候知音',
        },
        {
          buy_status = 'out_time_select_second',
          txt = '琴曲共藏，可提前拥有[叙曲]',
        },
        {
          buy_status = 'out_time_select_none',
          txt = '琴曲共藏，可获[夜琴叙曲]头像框',
        },
        {
          buy_status = 'has_all',
          txt = '琴音和旧唱·共谱二重奏',
        },
        {
          buy_status = 'int_time_select_first',
          txt = '一曲夜琴·与卿和鸣',
        },
        {
          buy_status = 'in_time_select_second',
          txt = '旧唱叙流年·琴音长相依',
        },
        {
          buy_status = 'in_time_selsect_none',
          txt = '夜有琴声·岁有清音',
        },
        {
          buy_status = 'in_time_selsect_all',
          txt = '琴曲共藏，可获[夜琴叙曲]头像框',
        },
        {
          buy_status = 'own_first',
          txt = '琴曲共藏，可提前拥有[叙曲]',
        },
        {
          buy_status = 'own_second',
          txt = '琴曲共藏，可提前拥有[叙曲]',
        },
      },
    },
    ext_reward = {
      item_id = 33317,
      item_num = 1,
    },
    id = 'Act_129_5',
  },
}