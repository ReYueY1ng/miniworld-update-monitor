 {
  cfg = {
    rule = '1、活动简介：消耗进化能量*1即可参与《变形金刚:超能勇士》之超能进化活动，有机会获得擎天圣限定换装【金属变体形态】和【圣天柱形态】以及全新原始兽系列【威震天 霸王龙】和其换装【金属变体形态】和【火龙形态】\n2、已拥有【擎天圣】的冒险家，在巨无霸进化路线中直接从100火种开始\n3、参与流程：\n（1）消耗10迷你币可购买幸运烟花*1，同时获赠进化能量*1\n（2）消耗进化能量参与活动，可从随机获得7~12点火种（注意，每个阵营的火种并不共享）\n（3）累积收集100、200、300和400点火种即可领取对应节点奖励\n4、活动时间：1月24日10点至3月31日\n5、火种数量产出概率公示：\n（1）火种*7：71.43%\n（2）火种*8：16.48%\n（3）火种*9：5.49%\n（4）火种*10：3.30%\n（5）火种*11：2.20%\n（4）火种*12：1.10%\n6、活动结束后，剩余未使用的进化能量数量，将按照1:60的比例自动转化为迷你豆；迷你豆会在14个工作日内通过邮件发放，请注意查收\n7、活动最终解释权归迷你世界官方所有',
    activity_cfg = {
      {
        aid = 1,
        progress_cfg = {
          {
            idx = 1,
            target_progress = 100,
            items = {
              {
                id = 27226,
                num = 1,
                type = 1,
              },
            },
          },
          {
            idx = 2,
            target_progress = 200,
            items = {
              {
                id = 27342,
                num = 1,
                type = 1,
              },
            },
          },
          {
            idx = 3,
            target_progress = 300,
            items = {
              {
                id = 33228,
                num = 1,
                type = 2,
              },
            },
          },
          {
            idx = 4,
            target_progress = 400,
            items = {
              {
                id = 27343,
                num = 1,
                type = 1,
              },
            },
          },
        },
        buy_cfg = {
          {
            buy_id = 1,
            desc = '免费礼包',
            cost_id = 10002,
            cost_num = 0,
            score = 30,
            limit_times = 1,
            items = {},
            buy_type = '1',
            note = '限时领取',
            origin_cost = 300,
          },
          {
            buy_id = 2,
            desc = '加速礼包',
            cost_id = 10002,
            cost_num = 150,
            score = 30,
            limit_times = 1,
            items = {},
            buy_type = '2',
            note = '5折',
            origin_cost = 300,
          },
          {
            buy_id = 3,
            desc = '冲刺礼包',
            cost_id = 10002,
            cost_num = 700,
            score = 100,
            limit_times = 1,
            items = {},
            buy_type = '2',
            note = '7折',
            origin_cost = 1000,
          },
          {
            buy_id = 4,
            desc = '更多内容',
            cost_id = 10002,
            cost_num = 10,
            score = 1,
            limit_times = 999,
            items = {
              {
                id = 12754,
                num = 1,
              },
            },
            buy_type = '3',
            origin_cost = 10,
          },
        },
        rewards_pool = {
          {
            progress = 12,
            rate = 110,
          },
          {
            progress = 7,
            rate = 7143,
          },
          {
            progress = 8,
            rate = 1648,
          },
          {
            progress = 9,
            rate = 549,
          },
          {
            progress = 10,
            rate = 330,
          },
          {
            progress = 11,
            rate = 220,
          },
        },
        lottery_cfg = {
          cost_num = 6,
          buy_limit = 100,
        },
        act_icon = 'https://webpicture.mini1.cn/20241227/110028090b709c-d3ba-9e90-3c98-11318afe51b4.png',
        score_name = '巨无霸能量',
      },
      {
        aid = 2,
        progress_cfg = {
          {
            idx = 1,
            target_progress = 100,
            items = {
              {
                id = 27344,
                num = 1,
                type = 1,
              },
            },
          },
          {
            idx = 2,
            target_progress = 200,
            items = {
              {
                id = 27345,
                num = 1,
                type = 1,
              },
            },
          },
          {
            idx = 3,
            target_progress = 300,
            items = {
              {
                id = 33229,
                num = 1,
                type = 2,
              },
            },
          },
          {
            idx = 4,
            target_progress = 400,
            items = {
              {
                id = 27346,
                num = 1,
                type = 1,
              },
            },
          },
        },
        buy_cfg = {
          {
            buy_id = 1,
            desc = '免费礼包',
            score = 30,
            limit_times = 1,
            items = {},
            note = '限时领取',
            origin_cost = 300,
            buy_type = '1',
            cost_num = 0,
            cost_id = 1002,
          },
          {
            buy_id = 2,
            desc = '加速礼包',
            cost_id = 10002,
            cost_num = 150,
            score = 30,
            limit_times = 1,
            items = {},
            note = '5折',
            origin_cost = 300,
            buy_type = '2',
          },
          {
            buy_id = 3,
            desc = '冲刺礼包',
            cost_id = 10002,
            cost_num = 700,
            score = 100,
            limit_times = 1,
            items = {},
            note = '7折',
            origin_cost = 1000,
            buy_type = '2',
          },
          {
            buy_id = 4,
            desc = '更多内容',
            cost_id = 10002,
            cost_num = 10,
            score = 1,
            limit_times = 999,
            items = {
              {
                id = 12754,
                num = 1,
              },
            },
            origin_cost = 10,
            buy_type = '3',
          },
        },
        rewards_pool = {
          {
            progress = 12,
            rate = 110,
          },
          {
            progress = 7,
            rate = 7143,
          },
          {
            progress = 8,
            rate = 1648,
          },
          {
            progress = 9,
            rate = 549,
          },
          {
            progress = 10,
            rate = 330,
          },
          {
            progress = 11,
            rate = 220,
          },
        },
        lottery_cfg = {
          cost_num = 6,
          buy_limit = 100,
        },
        act_icon = 'https://webpicture.mini1.cn/20241227/110040373f8825-52ab-9ca0-3373-4f87a377b0d1.png',
        score_name = '原始兽能量',
      },
    },
    ctrl_cfg = {
      switch = 1,
      startTime = 1737684000000,
      endTime = 1743436799000,
      version_min = '1.44.0',
    },
  },
}