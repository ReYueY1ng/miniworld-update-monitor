{
  template = {
    {
      mainTitle = '城堡探秘之旅',
      id = 'ActCt_52_1',
      rule = '1、活动时间：10.30-11.26  \n2、完成任务获得“探秘值”，探秘值可以用来抽奖。  \n3、抽奖：单次消耗20探秘值，消耗180探秘值即可获得所有奖励，奖励是去重抽奖。  \n4、奖励概率是：11%（每个道具）',
      act_ctrl = {
        switch = 1,
        startTime = 1730253600000,
        endTime = 1732636799000,
        version_min = '1.42.0',
      },
      lottery_area = {
        reward_id = 6,
        cost = 20,
      },
      task_area = {
        task_list = {
          {
            order = 8,
            task_id = 8,
            desc = '累计6天进入地图',
            awards = {
              {
                num = 20,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '直接进入地图',
              id = 120201,
              vParam = '{mapId =30229833916784}',
              status = '1',
              _id = 'quik9yKrXXC565zUiVwhD',
            },
          },
          {
            order = 7,
            task_id = 7,
            desc = '收藏活动地图',
            awards = {
              {
                num = 5,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '地图详情页',
              id = 120200,
              vParam = '{mapId = 30229833916784}',
              status = '1',
              _id = '-A5vhMqrv6GzpnGvzmV8L',
            },
          },
          {
            order = 6,
            task_id = 6,
            desc = '周五~周日累计在线30分钟',
            awards = {
              {
                num = 5,
                name = '探秘值',
                type = 4,
              },
            },
          },
          {
            order = 5,
            task_id = 9,
            desc = '周五~周日累计游玩任意地图10分钟',
            awards = {
              {
                num = 5,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '联机大厅',
              id = 120000,
              vParam = '{tab = ""}',
              status = '1',
              _id = 'hckr1_lxPES9XUr_6R3Vz',
            },
          },
          {
            order = 4,
            task_id = 4,
            desc = '[每日]活动地图内拍照并分享到动态',
            awards = {
              {
                num = 2,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '直接进入地图',
              id = 120201,
              vParam = '{mapId = 30229833916784}',
              status = '1',
              _id = 'quik9yKrXXC565zUiVwhD',
            },
          },
          {
            order = 3,
            task_id = 3,
            desc = '[每日]活动地图内进行3次聊天',
            awards = {
              {
                num = 2,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '直接进入地图',
              id = 120201,
              vParam = '{mapId =30229833916784}',
              status = '1',
              _id = 'quik9yKrXXC565zUiVwhD',
            },
          },
          {
            order = 2,
            task_id = 2,
            desc = '[每日]进入活动地图1次',
            awards = {
              {
                num = 2,
                name = '探秘值',
                type = 4,
              },
            },
            jump_info = {
              name = '直接进入地图',
              id = 120201,
              vParam = '{mapId =30229833916784}',
              status = '1',
              _id = 'quik9yKrXXC565zUiVwhD',
            },
          },
          {
            order = 1,
            task_id = 1,
            desc = '登录游戏1次',
            awards = {
              {
                num = 5,
                name = '探秘值',
                type = 4,
              },
            },
          },
        },
        extra_reward = {
          task_list = {
            {
              task_id = 4,
              reward_num = 5,
            },
            {
              task_id = 3,
              reward_num = 5,
            },
            {
              task_id = 2,
              reward_num = 10,
            },
          },
          time_list = {
            {
              start_time = 1730390400000,
              end_time = 1730649599000,
            },
            {
              start_time = 1730995200000,
              end_time = 1731254399000,
            },
            {
              start_time = 1731600000000,
              end_time = 1731859199000,
            },
            {
              start_time = 1732204800000,
              end_time = 1732463999000,
            },
          },
          tip_time = 5,
        },
        arwad_jump = {
          {
            award_id = 39022,
            jump_info = {
              name = '商城页签',
              id = 101000,
              vParam = '{tab = 28}',
              status = '1',
              _id = 'dJiUTRrz7_IPs9zRKTAqN',
            },
            jump_title = '前往穿戴',
          },
          {
            award_id = 39021,
            jump_info = {
              name = '商城页签',
              id = 101000,
              vParam = '{tab = 28}',
              status = '1',
              _id = 'dJiUTRrz7_IPs9zRKTAqN',
            },
            jump_title = '前往穿戴',
          },
          {
            jump_title = '前往穿戴',
            award_id = 39020,
            jump_info = {
              name = '商城页签',
              id = 101000,
              vParam = '{tab = 28}',
              status = '1',
              _id = 'dJiUTRrz7_IPs9zRKTAqN',
            },
          },
        },
        group_id = 'ActCt_52_1',
        jump_map = {
          name = '直接进入地图',
          id = 120201,
          vParam = '{mapId =30229833916784}',
          status = '1',
          _id = 'quik9yKrXXC565zUiVwhD',
        },
      },
      jump_btn_title = '前往[暗夜身份杀]',
    },
  },
}