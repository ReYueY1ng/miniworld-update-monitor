 {
  ctrl_cfg = {
    version_min = '1.23.0',
    version_max = '1.99.0',
    control = true,
    control_turntable = true,
    control_sort = true,
  },
  helpTips = '【地图挑战】\n1.须在活动页点击【立即挑战】进行挑战，地图成绩才会计入；\n2.挑战通常在周末开启，若遇上节假日，活动时间也会作出相应调整；\n3.地图公布后即可进行练习，需注意练习成绩不计入正式挑战成绩；\n4.完成挑战任务后，奖励将通过邮件自动发放。\n\n【排行榜】\n1.好友排名展示所有好友的挑战成绩并进行排名，若没有好友则不参与排名；\n2.全服排名展示当前所有参与活动排名前100的用户；\n3.可在排行榜界面邀请未参与挑战的好友参与活动，跟他一决高下吧！\n4.当查询排名的玩家太多时，排行榜更新可能会出现一定延迟，可以稍后再试。\n\n【幸运转盘】\n1.参与活动即可免费获得抽奖机会，每完成1个挑战任务会获得1次抽奖机会；\n2.获得抽奖机会后，点击活动主页【幸运转盘】即可参与抽奖；\n3.本期活动奖品为【迷你大会员7天体验卡】、【筑梦暗语】、【迷你豆】以及【欢乐礼包】，中奖概率依次分别为0.1%、1%、39%、59.9%；\n4.抽中奖品后，奖品将通过系统邮件自动发放，请及时领取，邮件逾期将会失效；\n5.抽中京东E卡后，卡号和卡密将通过邮件自动发放，需要用户自行前往京东官网绑定使用，请及时绑定使用；\n6.如果对活动有任何疑问，欢迎在【设置】-【联系客服】处联系在线客服。',
  mapList = {
    {
      act_no = 20230621,
      startTime = '2023-06-21 00:00:00',
      revealTime = '2023-06-21 00:00:00',
      challengeTime = '2023-06-21 00:00:00',
      endTime = '2023-06-25 00:00:00',
      prizeID = 49005,
      prizeCount = 3,
      ShowType = 0,
      mapID = 35623447217242,
      isSingleMap = false,
      targetDec = '按照个人积分排名',
      title = '仓库守卫战',
      appointList = {
        {
          startTime = '2023-06-21 11:30',
          endTime = '2023-06-24 23:59',
          title = '「周末挑战」开启，参与挑战领取丰厚奖励！',
        },
      },
    },
  },
  turntable_cfg = {
    rewardList = {
      {
        id = 12851,
        num = 1,
        prob = 600,
        item_limit = 99,
      },
      {
        id = 10000,
        num = 15,
        prob = 390,
        item_limit = 99,
      },
      {
        id = 10010,
        num = 1,
        prob = 10,
        item_limit = 99,
      },
      {
        id = 10029,
        num = 1,
        prob = 1,
        item_limit = 1,
      },
    },
  },
  act_list = {
    {
      act_no = 20230621,
      rank_type = 0,
      task_cfg = {
        task_list = {
          {
            challenge_type = 3,
            name = '本周首次挑战必得',
            taskType = 0,
            target = 1,
            event = 3001,
            bonus = {
              itemId = '12928',
              num = 1,
              showType = 99,
            },
          },
          {
            challenge_type = 3,
            name = '本周累计挑战3次必得',
            taskType = 0,
            target = 3,
            event = 3002,
            bonus = {
              itemId = '12988',
              num = 1,
              showType = 99,
            },
          },
          {
            challenge_type = 3,
            name = '累计100分',
            taskType = 0,
            target = 100,
            event = 3003,
            bonus = {
              itemId = '49005',
              num = 3,
              showType = 99,
            },
          },
        },
      },
    },
  },
  enter_cfg = {
    icon1 = 'https://webpicture.mini1.cn/20221110/1413400265a702-846c-1e75-4742-0b69cd34e234.png',
    icon2 = 'https://webpicture.mini1.cn/20221101/1154160ab58dbe-a323-bec3-c846-a2259daa95eb.png',
    name1 = '假期挑战',
    name2 = '假期挑战',
    tip = '假期限时挑战福利，抽奖赢永久皮肤',
  },
}