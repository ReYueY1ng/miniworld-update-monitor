{
  template = {
    {
      mainTitle = '灯火共婵娟',
      id = 'ActCt_38_1',
      rule = '1、活动时间：9.11-9.17  \n2、活动玩法介绍：完成任务获得制作玉兔材料，即可点亮玉兔灯。点亮指定数量的玉兔灯即可领取对应奖励。奖励分别点亮1、3、5个玉兔灯即可激活领取奖励  \n3、点亮1个玉兔灯所需材料是：竹子*1、纸*2、蜡烛*2  \n4、第二个奖励位任选奖励在领取之前可以重新选择心仪的奖励。如果选择奖励且已激活奖励就无法再重新选择。',
      act_ctrl = {
        switch = 1,
        startTime = 1726020000000,
        endTime = 1726588799000,
        version_min = '1.40.10',
      },
      light_area = {
        lantern = {
          {
            need_item = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
          },
          {
            need_item = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
          },
          {
            need_item = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
          },
          {
            need_item = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
          },
          {
            need_item = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
          },
        },
      },
      task_area = {
        map_type_list = {
          {
            type_name = '对战',
            id = 4,
          },
          {
            type_name = '模拟',
            id = 10,
          },
          {
            type_name = '酷跑',
            id = 7,
          },
          {
            type_name = '冒险',
            id = 2,
          },
          {
            type_name = '解密',
            id = 6,
          },
          {
            type_name = 'RPG',
            id = 13,
          },
          {
            type_name = '竞速',
            id = 11,
          },
          {
            type_name = '整合包',
            id = 15,
          },
          {
            type_name = '电路',
            id = 5,
          },
          {
            type_name = '体育',
            id = 12,
          },
          {
            type_name = '其他',
            id = 8,
          },
          {
            type_name = '玩法',
            id = 14,
          },
          {
            type_name = '录像',
            id = 9,
          },
          {
            type_name = '创造',
            id = 3,
          },
        },
        task_list = {
          {
            desc = '活动期间登录1次',
            target = '1',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 20003,
          },
          {
            desc = '累计登录3天',
            target = '3',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 20004,
          },
          {
            desc = '给好友赠送礼物3次',
            target = '3',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
            },
            event = 20013,
            jump = {
              name = '好友',
              id = 110000,
              vParam = '{tab = 1}',
              status = '1',
              _id = 'PPZJfbg9e2HrMPQ5N6Ieq',
            },
          },
          {
            desc = '与好友联机地图累积时长5分钟',
            target = '5',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            jump = {
              name = '联机大厅',
              id = 120000,
              vParam = '{tab = ""}',
              status = '1',
              _id = 'hckr1_lxPES9XUr_6R3Vz',
            },
            event = 30001,
          },
          {
            desc = '给好友除虫1次',
            target = '1',
            inc = 1,
            awards = {
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 20008,
            jump = {
              name = '家园果实',
              id = 100002,
              status = '1',
              _id = 'FfifikR96CJVdI8sbtDHJ',
            },
          },
          {
            desc = '给好友浇水1次',
            target = '1',
            inc = 1,
            awards = {
              {
                num = 2,
                item_type = 2,
              },
            },
            event = 20007,
            jump = {
              name = '家园果实',
              id = 100002,
              status = '1',
              _id = 'FfifikR96CJVdI8sbtDHJ',
            },
          },
          {
            desc = '9.15累计游玩[color=#ff1488]XX[/color]类地图10分钟',
            target = '10',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 10001,
            start_time = 1726329600000,
            end_time = 1726415999000,
            jump = {
              name = '联机大厅',
              id = 120000,
              vParam = '{tab = ""}',
              status = '1',
              _id = 'hckr1_lxPES9XUr_6R3Vz',
            },
          },
          {
            desc = '9.16累计游玩[color=#ff1488]XX[/color]类地图10分钟',
            target = '10',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 10001,
            start_time = 1726416000000,
            end_time = 1726502399000,
            jump = {
              name = '联机大厅',
              id = 120000,
              vParam = '{tab = ""}',
              status = '1',
              _id = 'hckr1_lxPES9XUr_6R3Vz',
            },
          },
          {
            desc = '9.17累计游玩[color=#ff1488]XX[/color]类地图10分钟',
            target = '10',
            inc = 1,
            awards = {
              {
                num = 1,
                item_type = 3,
              },
              {
                num = 2,
                item_type = 2,
              },
              {
                num = 2,
                item_type = 1,
              },
            },
            event = 10001,
            start_time = 1726502400000,
            end_time = 1726588799000,
            jump = {
              name = '联机大厅',
              id = 120000,
              vParam = '{tab = ""}',
              status = '1',
              _id = 'hckr1_lxPES9XUr_6R3Vz',
            },
          },
        },
      },
      awards_area = {
        {
          num = 1,
          arard_list = {
            {
              id = '12833',
              num = 1,
              type = 1,
              storehourse = false,
              qulity_level = 1,
            },
          },
        },
        {
          num = 3,
          arard_list = {
            {
              id = '10000',
              num = 166,
              type = 1,
              storehourse = false,
              qulity_level = 1,
            },
            {
              id = '22319',
              num = 1,
              type = 1,
              name = '中秋祈福月饼',
              storehourse = false,
              qulity_level = 1,
            },
            {
              id = '22318',
              num = 1,
              type = 1,
              name = '中秋祈福小兔',
              storehourse = false,
              qulity_level = 1,
            },
          },
        },
        {
          num = 5,
          arard_list = {
            {
              id = '97876',
              num = 1,
              type = 1,
              name = '吃月饼',
              storehourse = false,
              qulity_level = 1,
            },
          },
        },
      },
    },
  },
}