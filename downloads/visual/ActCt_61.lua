{
  template = {
    {
      mainTitle = '五一翻牌',
      id = 'ActCt_61_1',
      rule = '1、活动时间：2025年4月30日 10:00-2025年5月1日 24:00  \n2、玩法说明：翻出4张通关牌连成横、竖、斜直线任一样式即可过关。通过对应关卡即可领取对应奖励。  \n3、活动前4天，每天开1关。需要完成前面关卡才能解锁后面的关卡。  \n4、累计闯关次数是活动期间，所有关卡的累计次数。',
      act_ctrl = {
        switch = 1,
        startTime = 1745978400000,
        endTime = 1746979199000,
        version_min = '1.46.0',
      },
      rate = {
        {
          description = '第1局',
          minNum = 1,
          maxNum = 1,
          winRate = 50,
        },
        {
          description = '第2局',
          minNum = 2,
          maxNum = 2,
          winRate = 70,
        },
        {
          description = '第3局',
          minNum = 3,
          maxNum = 5,
          winRate = 80,
        },
        {
          description = '第4局',
          minNum = 6,
          winRate = 100,
        },
      },
      games = {
        {
          gid = 'g1',
          validTime = {
            1745978400000,
            1746979199000,
          },
          rewards = {
            {
              id = 43003,
              num = 1,
            },
          },
          name = '第一关',
          gird_bg = 'https://webpicture.mini1.cn/20250402/184046c85710bc-be7b-0300-9f39-c9d8d88c1786.png',
        },
        {
          gid = 'g2',
          validTime = {
            1746028800000,
            1746979199000,
          },
          rewards = {
            {
              id = 10065,
              num = 200,
            },
          },
          name = '第二关',
          gird_bg = 'https://webpicture.mini1.cn/20250328/1653090f595094-5772-0552-64b0-db1086aaf664.png',
        },
        {
          gid = 'g3',
          validTime = {
            1746115200000,
            1746979199000,
          },
          rewards = {
            {
              id = 10065,
              num = 200,
            },
          },
          name = '第三关',
          gird_bg = 'https://webpicture.mini1.cn/20250328/16531303b100eb-bb45-7e46-a46d-17c191e4381e.png',
        },
        {
          gid = 'g4',
          validTime = {
            1746201600000,
            1746979199000,
          },
          rewards = {
            {
              id = 39160,
              num = 1,
            },
          },
          name = '第四关',
          gird_bg = 'https://webpicture.mini1.cn/20250328/165317d1171b4b-9f65-7cf4-1624-bf31f0c75474.png',
        },
      },
      topPage = {
        title = '通关说明',
      },
      grid_size = 4,
      max_times = 6,
    },
  },
}