{
  template = {
    {
      mainTitle = '[color=#000000]限时直购减免[/color]',
      id = 'ActCt_42_12',
      rule = '1、完成任务即可获得价格减免，获得超低价格购买新外观！本期活动时间：2026年4月2日10:00至2026年4月26日24:00\n2、赠送与索要不参与价格减免，仅本人可通过活动界面以减免价格购买新外观（要注意哦！商店界面也不参与活动折扣）\n3、活动最终解释权归迷你世界官方所有。',
      act_ctrl = {
        switch = 1,
        startTime = 1775095200000,
        endTime = 1777219199000,
        version_min = '1.54.0',
        apiids_no = '9999',
      },
      show_ctrl = {
        show_model = 1,
      },
      sale_cfg = {
        max_score = 190,
        id = 27464,
        num = 1,
        price = 688,
        type = 1,
      },
      mail_cfg = {
        day = 3,
        title = '活动奖励提醒',
        text1 = '亲爱的冒险家，您在限时特惠直购活动中已减免@1迷你币！最高还可减免@2迷你币！即可以超高优惠@3迷你币的价格购买【幻-澄焰】!  \n活动剩余时间@4天，活动结束后，已获得的迷你币优惠奖励将失效!',
        text2 = '亲爱的冒险家，您在限时特惠直购活动中已获得最高减免@1迷你币！可以超高优惠@3迷你币的价格购买【幻-澄焰】!  \n活动剩余时间@4天，活动结束后，已获得的迷你币优惠奖励将失效!',
      },
      task_cfg = {
        {
          task_id = 1,
          description = '累计登录1天',
          event = 20004,
          target = 1,
          inc = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = 10,
              type = 4,
            },
          },
        },
        {
          task_id = 2,
          description = '累计在线10分钟',
          event = 20006,
          target = 10,
          inc = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = 20,
              type = 4,
            },
          },
        },
        {
          task_id = 3,
          description = '累计在线30分钟',
          event = 20006,
          target = 30,
          inc = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = 30,
              type = 4,
            },
          },
        },
        {
          task_id = 4,
          description = '累计在线60分钟',
          event = 20006,
          target = 60,
          inc = 1,
          daily = 0,
          items = {
            {
              id = 'mis_item_3',
              num = 40,
              type = 4,
            },
          },
        },
        {
          task_id = 5,
          description = '发起好友联机地图累计5分钟',
          event = 30001,
          target = 5,
          inc = 1,
          daily = 1,
          items = {
            {
              id = 'mis_item_3',
              num = 30,
              type = 4,
            },
          },
        },
        {
          task_id = 6,
          description = '在商店内购买任意特惠礼包2次',
          event = 20016,
          target = 2,
          inc = 1,
          daily = 1,
          items = {
            {
              id = 'mis_item_3',
              num = 60,
              type = 4,
            },
          },
        },
      },
    },
  },
}