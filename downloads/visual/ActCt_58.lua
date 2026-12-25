{
  template = {
    {
      mainTitle = '[color=#000000]MOD组件活动[/color]',
      id = 'ActCt_58_1',
      group_id = 'ActCt_58_1',
      rule = '1、活动时间：1.15-2.5  \n2、玩法介绍：完成任务即可领取冒险值，累计冒险值即可兑换奖励。  \n3、任务介绍：  \n①使用模组任务，需要导入后，创建地图并使用才算完成此任务。  \n②观看视频任务需要一次性观看完指定时间才能算完成任务。  \n',
      act_ctrl = {
        switch = 1,
        startTime = 1736906400000,
        endTime = 1738771199000,
        version_min = '1.44.0',
      },
      tab_cfg = {
        {
          tab_id = 5,
          name = '舌尖传说',
          video_url = 'http://mdownload.mini1.cn/latest/huacheng/舌尖.mp4',
          pics = {
            'https://webpicture.mini1.cn/20250106/1833509b69f16d-6a2e-9d08-9bd7-af5667218587.png',
          },
          jump_param = {
            name = '商品资源详情页',
            id = 120501,
            vParam = '{resId= "341469092917751812"}',
            status = '1',
            _id = '3fNvtztdVt4usQXjp2mP2',
          },
          video_taskParam1 = 'mod_video_4',
          video_taskPlayedTime = 10,
          bind_res_id = '341469092917751812',
        },
        {
          tab_id = 4,
          name = '果汁工艺',
          video_url = 'http://mdownload.mini1.cn/latest/huacheng/果汁测试123.mp4',
          pics = {
            'https://webpicture.mini1.cn/20250106/183330775bfd52-a2b2-223b-41bf-e10d37baf00e.png',
          },
          jump_param = {
            name = '商品资源详情页',
            id = 120501,
            vParam = '{resId= "341467817924833282"}',
            status = '1',
            _id = '3fNvtztdVt4usQXjp2mP2',
          },
          video_taskParam1 = 'mod_video_3',
          video_taskPlayedTime = 10,
          bind_res_id = '341467817924833282',
        },
        {
          tab_id = 3,
          name = '起源贪婪',
          video_url = 'http://mdownload.mini1.cn/latest/huacheng/起源贪婪v03.mp4',
          pics = {
            'https://webpicture.mini1.cn/20250108/115053233cc416-929c-422f-4134-a4f23688b052.png',
          },
          jump_param = {
            name = '商品资源详情页',
            id = 120501,
            vParam = '{resId= "341462219372048389"}',
            status = '1',
            _id = '3fNvtztdVt4usQXjp2mP2',
          },
          video_taskParam1 = 'mod_video_2',
          video_taskPlayedTime = 10,
          bind_res_id = '341462219372048389',
        },
        {
          tab_id = 2,
          name = '元素之魂',
          video_url = 'http://mdownload.mini1.cn/latest/huacheng/元素.mp4',
          pics = {
            'https://webpicture.mini1.cn/20250106/18330515a61fe3-ae7f-b36c-c23c-295fd888c010.png',
          },
          jump_param = {
            name = '商品资源详情页',
            id = 120501,
            vParam = '{resId= "341509178778660867"}',
            status = '1',
            _id = '3fNvtztdVt4usQXjp2mP2',
          },
          video_taskParam1 = 'mod_video_1',
          video_taskPlayedTime = 10,
          bind_res_id = '341509178778660867',
        },
        {
          tab_id = 1,
          name = '新年专题',
          pics = {
            'https://webpicture.mini1.cn/20250110/140454e173533f-6c0c-2018-b36e-53986244fd4a.png',
          },
          jumpCloseMain = false,
        },
      },
      task_cfg = {
        {
          task_id = 13,
          tab_id = 5,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '观看【舌尖传说】模组介绍视频10s',
        },
        {
          task_id = 12,
          tab_id = 5,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '使用1次【舌尖传说】模组',
        },
        {
          task_id = 9,
          tab_id = 1,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '查看新年地图模组',
        },
        {
          task_id = 70,
          tab_id = 1,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '查看新年模组',
        },
        {
          task_id = 6,
          tab_id = 4,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '使用1次【果汁工艺】模组',
        },
        {
          task_id = 50,
          tab_id = 4,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '观看【果汁工艺】模组介绍视频10s',
        },
        {
          task_id = 4,
          tab_id = 3,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '使用1次【起源贪婪】模组',
        },
        {
          task_id = 30,
          tab_id = 3,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '观看【起源.贪婪】模组介绍视频5s',
        },
        {
          task_id = 2,
          tab_id = 2,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '使用1次【元素之魂】模组',
        },
        {
          task_id = 10,
          tab_id = 2,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
              name = '冒险值',
              desc = '完成任务获得冒险值，累计冒险值领取奖励',
              iconUrl = 'https://webpicture.mini1.cn/20241226/15003411a46e75-95fc-f0be-2525-7f2acb32fe20.png',
            },
          },
          _tips = '观看【元素之魂】介绍视频10s',
        },
      },
      reward_cfg = {
        {
          score = 30,
          items = {
            {
              num = 100,
              type = 1,
              name = '道具',
              id = 10000,
            },
          },
        },
        {
          score = 60,
          items = {
            {
              num = 200,
              type = 1,
              name = '道具',
              id = 10000,
            },
          },
        },
        {
          score = 80,
          items = {
            {
              num = 2,
              type = 1,
              name = '云服卡',
              id = 12861,
            },
          },
        },
        {
          score = 100,
          items = {
            {
              num = 1,
              type = 1,
              name = '道具',
              id = 97892,
            },
          },
        },
      },
    },
  },
}