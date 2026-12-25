{
  template = {
    {
      id = 'ActCt_81_1',
      act_rule = '1、活动时间：1月30日-2月25日  \n2、活动介绍：每日进入活动页面可随机获得不同等级的许愿灯，不同的许愿灯可获得不同数量的抽奖券。活动期间会投放4类抽奖券，获得抽奖券需要前往指定的抽奖活动使用，部分抽奖券是限时抽奖券请尽快使用。领取的各类抽奖券，会在对应活动开启后正常发送到账！  \n3、如何获得更高等许愿灯：使用拥有高等许愿灯的口令码即可获得高等许愿灯以及对应的奖励  \n4、口令码：  \n①仅限当天有效，口令码每天最多被其他用户使用5次。  \n②修改口令码文本，有可能无法在聊天框内发送出去  \n5、许愿灯：不同等级的许愿灯随机获得  \n6、抽奖券投放时间：（领取的各类抽奖券，会在对应活动开启后正常发送到账！）  \n①晶灵秘宝：1月30日 10点-2月5日  \n②日月当空：2月6日 0点-2月10日（日月当空奖池对应活动开放时间：2月6日 0点）  \n③绯梦霓裳翼：2月11日 0点-2月18日（绯梦霓裳翼奖池对应活动开放时间：2月10日 10点）  \n④星座祈愿：2月19日 0点 -2月25日（星座祈愿奖池对应活动开放时间：2月19日 0点）  \n',
      act_ctrl = {
        switch = 1,
        startTime = 1769738400000,
        endTime = 1772035199000,
        version_min = '1.53.1',
      },
      rate_list = {
        {
          idx = 3,
          name = '高级',
          default_rate = 50,
          time_range = {},
          time_reward_list = {
            {
              items = {
                {
                  id = 10130,
                  num = 6,
                },
              },
              idx = 1,
            },
            {
              idx = 2,
              items = {
                {
                  id = 10074,
                  num = 25,
                },
              },
            },
            {
              idx = 3,
              items = {
                {
                  id = 10073,
                  num = 3,
                },
              },
            },
            {
              idx = 4,
              items = {
                {
                  id = 10077,
                  num = 3,
                },
              },
            },
          },
        },
        {
          idx = 2,
          name = '中级',
          default_rate = 100,
          time_range = {},
          time_reward_list = {
            {
              items = {
                {
                  id = 10130,
                  num = 3,
                },
              },
              idx = 1,
            },
            {
              idx = 2,
              items = {
                {
                  id = 10074,
                  num = 10,
                },
              },
            },
            {
              idx = 3,
              items = {
                {
                  id = 10073,
                  num = 2,
                },
              },
            },
            {
              idx = 4,
              items = {
                {
                  id = 10077,
                  num = 2,
                },
              },
            },
          },
        },
        {
          idx = 1,
          name = '初级',
          default_rate = 100,
          time_range = {},
          time_reward_list = {
            {
              items = {
                {
                  id = 10130,
                  num = 1,
                },
              },
              idx = 1,
            },
            {
              idx = 2,
              items = {
                {
                  id = 10074,
                  num = 5,
                },
              },
            },
            {
              idx = 3,
              items = {
                {
                  id = 10073,
                  num = 1,
                },
              },
            },
            {
              idx = 4,
              items = {
                {
                  id = 10077,
                  num = 1,
                },
              },
            },
          },
        },
      },
      main_page = {
        tip = {
          use_self = '不能使用自己的分享码！',
          error_or_out_time = '口令错误，请输入正确的口令码！',
          has_use = '口令已被使用%s次，无法使用！',
          has_copy = '分享码已经复制到剪切板，快去分享吧！',
        },
      },
      share = {
        cd = 60,
      },
      lottery_area = {
        time_range = {
          {
            start_time = 1769738400000,
            end_time = 1770307199000,
            name = '晶灵秘宝',
            pic = 'https://webpicture.mini1.cn/20251201/150725cfc96afb-0c80-b160-ed14-cf4f84e18cf1.png',
            tip_str = '获得抽奖券可前往[晶灵秘宝]抽取皮肤',
            max_num = 42,
            tick_id = 10130,
            jump_txt = '前往抽奖',
            jump_info = {
              name = '商城晶灵秘宝',
              id = 101000,
              sParam = '{tab=47}',
              status = '1',
              _id = 'a9qahKnn0aepbx1u7JY2d',
            },
            reward_info = {
              {
                id = 27417,
                show_in_3d_loader = true,
                scale = 1.2,
              },
              {
                id = 25574,
                show_in_3d_loader = true,
                scale = 0.3,
                offsetY = -30,
              },
              {
                id = 39692,
                show_in_3d_loader = false,
                scale = 2.1,
              },
              {
                id = 82271,
                show_in_3d_loader = false,
                scale = 0.1,
              },
              {
                id = 33262,
                show_in_3d_loader = false,
                scale = 0.1,
              },
            },
            tick_img = 'https://webpicture.mini1.cn/20251220/153612fbbe8c13-1a06-c2c2-7ce4-cd7c856908c4.png',
          },
          {
            start_time = 1770307200000,
            end_time = 1770739199000,
            name = '日月当空',
            pic = 'https://webpicture.mini1.cn/20260105/1753055fd862b5-4f03-1dc4-fb0d-b3c3553fb934.png',
            tip_str = '获得抽奖券可前往[日月当空]抽取皮肤',
            max_num = 100,
            tick_id = 10074,
            jump_txt = '前往抽奖',
            jump_info = {
              name = '日月当空（132）',
              id = 100058,
              status = '1',
              comment = '男哥',
              _id = '34Y3QlHgzhwwEHl3A1T-1',
            },
            reward_info = {
              {
                id = 27429,
                show_in_3d_loader = true,
                scale = 1.2,
              },
              {
                id = 27430,
                show_in_3d_loader = true,
                scale = 1.2,
              },
              {
                id = 27431,
                show_in_3d_loader = true,
                scale = 1.1,
              },
              {
                id = 27432,
                show_in_3d_loader = true,
                scale = 1.1,
              },
              {
                id = 27433,
                show_in_3d_loader = true,
                scale = 1.1,
              },
            },
            tick_img = 'https://webpicture.mini1.cn/20260105/1753139086d3d5-1e7d-dc74-81db-3d533eed4a19.png',
          },
          {
            start_time = 1770739200000,
            end_time = 1771430399000,
            reward_info = {
              {
                id = 39735,
                show_in_3d_loader = true,
                scale = 0.8,
                offsetY = -20,
              },
              {
                id = 39736,
                show_in_3d_loader = false,
                scale = 1.6,
              },
              {
                id = 39737,
                show_in_3d_loader = false,
                scale = 0.8,
              },
              {
                id = 43018,
                show_in_3d_loader = false,
                offsetY = 0,
                scale = 1.1,
              },
              {
                id = 43004,
                show_in_3d_loader = false,
                offsetY = 0,
                scale = 1.1,
              },
            },
            name = '绯梦霓裳翼',
            pic = 'https://webpicture.mini1.cn/20260105/175345f44b817d-8e11-0b85-33c9-8daf40de3fd2.png',
            tip_str = '获得抽奖券可前往[绯梦霓裳翼]抽取羽翼',
            max_num = 18,
            tick_id = 10073,
            jump_txt = '前往抽奖',
            jump_info = {
              name = '活动中心',
              vParam = '{actid = "ActCt_82_1"}',
              status = '1',
              id = 100000,
              _id = 'dzxQD9NtR0n1StyQAtd-5',
            },
            tick_img = 'https://webpicture.mini1.cn/20260105/175408ffc99e99-3fdf-ffc1-f32a-6baec6d0875b.png',
          },
          {
            start_time = 1771430400000,
            end_time = 1772035199000,
            reward_info = {
              {
                id = 27267,
                show_in_3d_loader = true,
                scale = 1.2,
                offsetY = -15,
              },
              {
                id = 27266,
                show_in_3d_loader = true,
                scale = 1,
                offsetY = -10,
              },
              {
                id = 82283,
                show_in_3d_loader = true,
                scale = 2.1,
                offsetY = 30,
              },
              {
                id = 82284,
                show_in_3d_loader = true,
                scale = 2.1,
                offsetY = 35,
              },
              {
                id = 33184,
                show_in_3d_loader = false,
                scale = 1.1,
              },
            },
            name = '星座祈愿',
            pic = 'https://webpicture.mini1.cn/20260121/113200ffd8b2de-2e73-6da7-5d5e-18bf99640c1c.png',
            tip_str = '获得抽奖券可前往[双鱼座祈愿]抽取皮肤',
            max_num = 21,
            tick_id = 10077,
            tick_img = 'https://webpicture.mini1.cn/20260116/17571577843e11-8ecd-ce25-ffad-aa98f467ecff.png',
            jump_txt = '前往抽奖',
            jump_info = {
              name = '圣诞cp活动(130）',
              id = 100055,
              status = '1',
              _id = 'UEo2Uu0fhV8erYm5xKKio',
            },
          },
        },
        next_time = 3,
      },
      use_times = 5,
      jump_topic = {
        name = '动态话题页',
        id = 110303,
        vParam = '{topic_id = "o:312"}',
        status = '1',
        comment = 'topic_id 参数为话题id',
        _id = 'oiS8N2ip6ZkC7tpVL6G_a',
      },
      reward_time_range = {
        {
          idx = 1,
          start_time = 1769738400000,
          end_time = 1770307199000,
        },
        {
          idx = 2,
          start_time = 1770307200000,
          end_time = 1770739199000,
        },
        {
          idx = 3,
          start_time = 1770739200000,
          end_time = 1771430399000,
        },
        {
          idx = 4,
          start_time = 1771430400000,
          end_time = 1772035199000,
        },
      },
    },
  },
}