 {
  ctrl_cfg = {
    startTime = '2024-04-28 10:00:00',
    endTime = '2024-05-13 00:00:00',
    version_min = '1.36.0',
    control = true,
    activity_id = '240428',
  },
  lottery = {
    control = true,
    costcount = 100,
    lottery_id = 70002,
    wish_prize = {
      {
        idx = 1,
        weight = 3000,
        items = {
          {
            id = 12851,
            num = 1,
          },
        },
      },
      {
        idx = 2,
        weight = 10000,
        items = {
          {
            id = 20482,
            num = 1,
          },
        },
      },
      {
        idx = 3,
        weight = 3000,
        items = {
          {
            id = 49017,
            num = 1,
          },
        },
      },
      {
        idx = 4,
        weight = 3000,
        items = {
          {
            id = 43001,
            num = 1,
          },
        },
      },
    },
  },
  helpTips = '地图嘉年华活动说明：\n （1）活动地图预约日期：2024年4月28日-4月30日；活动正式开启及预约奖励领取日期：2024年5月1日-5月12日 \n （2）如何获得积分：\n 参与活动指定地图并完成右方的任务即可获得相应积分，完成预约地图任务会获得更多积分。\n （3）积分的用途：\n 积分可以用于兑换奖励，选中活动地图打开“专属道具”，选择对应的地图专属道具进行兑换;也可进入积分抽奖抽取道具 \n 兑换获得的官方道具会直接下发到游戏账号的仓库里；获得的地图道具需要进入地图后打开商店仓库提取。\n （4）积分的有效期：2024年5月1日-5月12日\n 活动结束后积分清零，请在活动期间及时兑换奖励。\n （5）扭蛋概率公示：\n 星星礼盒——15.00%；传送卷轴——15.00%；\n 小花花——15.00%；珍珠奶茶——15.00%；\n 装扮体验礼包——5.00%；迷你豆*30——4.00%；\n 迷你豆*15——8.00%；迷你豆*10——6.00%；\n 保险箱——15.00%；抹茶红豆铲（3天）——2.00% \n （6）心愿奖励概率公示：\n 灵瑶（永久）——100.00%；欢乐礼包——30.00%；\n 随机坐骑碎片——30.00%；抱拳——30.00%',
  task_cfg = {
    {
      name = '游玩任意1张活动地图',
      taskid = 1,
      award = 10,
      itemid = 0,
      itemcount = 0,
      isrepeat = 0,
      finshcount = 1,
      task_type = 0,
    },
    {
      name = '在活动地图游戏玩10分钟',
      taskid = 2,
      award = 100,
      itemid = 0,
      itemcount = 0,
      isrepeat = 0,
      finshcount = 1,
      task_type = 1,
    },
    {
      name = '在活动地图房间成功邀请好友加入',
      taskid = 3,
      award = 10,
      itemid = 0,
      itemcount = 0,
      isrepeat = 0,
      finshcount = 1,
      task_type = 0,
    },
    {
      name = '在活动地图商店内消费10迷你币',
      taskid = 10,
      award = 60,
      itemid = 0,
      itemcount = 0,
      isrepeat = 1,
      finshcount = 9999,
      target = 10,
      task_type = 0,
    },
    {
      name = '分享预约地图',
      taskid = 13,
      award = 20,
      itemid = 0,
      itemcount = 0,
      isrepeat = 0,
      finshcount = 1,
      task_type = 1,
    },
    {
      name = '在地图内首次消耗迷你币',
      taskid = 5,
      award = 50,
      itemid = 0,
      itemcount = 0,
      isrepeat = 2,
      finshcount = 1,
      target = 1,
      task_type = 0,
    },
  },
  map_cfg = {
    {
      mapid = '23670836025262',
      maptype = '斗罗',
      subscribe_map = {
        task_id = '2,13',
        items = {
          {
            id = 4449,
            num = 1,
            type = 1,
          },
        },
      },
      mapaward_cfg = {
        {
          costcount = 500,
          awardid = 2404011,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4452,
              count = 1,
              des = '可在地图内兑换1个属性卡，可用来更换魂骨、魂环的属性',
              name = '属性卡',
              icon = 'https://image.mini1.cn/d/20240423/e6eaf3246847303fe25b8b269a579913.png',
            },
          },
        },
        {
          costcount = 100,
          awardid = 2404012,
          cannotExchange = false,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4448,
              count = 1,
              des = '可在地图内兑换1个强化保护卷用于装备强化失败不掉级',
              name = '强化保护卷',
              icon = 'https://image.mini1.cn/d/20240423/e4f9bf2a52b53cc63bb6ecb3b2b2f7eb.png',
            },
          },
        },
        {
          costcount = 80,
          awardid = 2404013,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4451,
              count = 1,
              des = '可在地图内兑换10个神赐精华可强化神赐及以上魂骨的属性',
              name = '神赐精华',
              icon = 'https://image.mini1.cn/d/20240423/a5fdba2d20ea08cb374ef4045d10f3d8.png',
            },
          },
        },
        {
          costcount = 20,
          awardid = 2404014,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4450,
              count = 1,
              des = '可在地图内兑换10个魂导碎片用于200级以下魂导器的升级',
              name = '魂导碎片',
              icon = 'https://image.mini1.cn/d/20240423/380e7369d00732835199952a144a9740.png',
            },
          },
        },
        {
          costcount = 100000,
          awardid = 2404010,
          cannotExchange = true,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4449,
              count = 1,
              des = '嘉年华预约可获得劳动节永久称号 ，获得属性加成',
              name = '称号:劳动最光荣',
              icon = 'https://image.mini1.cn/d/20240423/909880ebcc9905ddb259e309dd7beb52.png',
            },
          },
        },
      },
    },
    {
      mapid = '34606343868130',
      maptype = '砍树',
      subscribe_map = {
        task_id = '2,13',
        items = {
          {
            id = 4658,
            num = 1,
            type = 1,
          },
        },
      },
      mapaward_cfg = {
        {
          costcount = 50,
          awardid = 2404041,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4660,
              count = 1,
              des = '可提升角色修为',
              name = '九转寂灭丹',
              icon = 'https://image.mini1.cn/d/20240424/e498c3fe48585f13fb2399c008b39a72.png',
            },
          },
        },
        {
          costcount = 150,
          awardid = 2404042,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4267,
              count = 1,
              des = '可兑换绝世神兵',
              name = '神器碎片',
              icon = 'https://image.mini1.cn/d/20240424/368b08176458d30a5109cc636c5b77eb.png',
            },
          },
        },
        {
          costcount = 150,
          awardid = 2404043,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4417,
              count = 1,
              des = '可较大幅度提升角色修为',
              name = '无极玄丹',
              icon = 'https://image.mini1.cn/d/20240424/dfcb654728fc04a1f72e0e50c9534dfc.png',
            },
          },
        },
        {
          costcount = 200,
          awardid = 2404044,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4657,
              count = 1,
              des = '凤凰于飞进行炼星座驾洗练总星数达到20颗星时，更为2级，达到60颗星时为3级',
              name = '凤凰于飞碎片',
              icon = 'https://image.mini1.cn/d/20240424/efc6789285c928fc26e1aff05a29a0e2.png',
            },
          },
        },
        {
          costcount = 100000,
          awardid = 2404040,
          cannotExchange = true,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4658,
              count = 1,
              des = '首个可成长座驾，随等级提升属性与外形',
              name = '凤凰于飞',
              icon = 'https://image.mini1.cn/d/20240424/404e235ebca869a8dda19c7a29f2a55b.png',
            },
          },
        },
      },
    },
    {
      mapid = '7113245720505',
      maptype = '吃丹',
      subscribe_map = {
        task_id = '2,13',
        items = {
          {
            id = 4159,
            num = 1,
            type = 1,
          },
        },
      },
      mapaward_cfg = {
        {
          costcount = 200,
          awardid = 2404001,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4134,
              count = 1,
              des = '重置弟子的三个随机天赋',
              name = '逆天改命',
              icon = 'https://image.mini1.cn/d/20240423/418255e9e7f7ab976810844826f18aaf.png',
            },
          },
        },
        {
          costcount = 200,
          awardid = 2404002,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4130,
              count = 1,
              des = '使用后直接获得炼丹炉1小时的收益！',
              name = '中品时光卡',
              icon = 'https://image.mini1.cn/d/20240423/c4e96fee42c4abb76a8b05c37bdfbfbb.png',
            },
          },
        },
        {
          costcount = 100,
          awardid = 2404003,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4107,
              count = 1,
              des = '突破金丹境、具灵境、元婴境时需要消耗',
              name = '中品突破丹',
              icon = 'https://image.mini1.cn/d/20240423/14cf4545cabacb9bae939273459760fb.png',
            },
          },
        },
        {
          costcount = 100,
          awardid = 2404004,
          cannotExchange = false,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4252,
              count = 1,
              des = '使用后获得10万灵石',
              name = '极品灵石结晶',
              icon = 'https://image.mini1.cn/d/20240423/dec0472b3a2a39b38f02a1d2b568ea44.png',
            },
          },
        },
        {
          costcount = 100000,
          awardid = 2404000,
          cannotExchange = true,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4159,
              count = 1,
              des = '万物复苏的交响乐章，使用后所有弟子恢复10%的生命',
              name = '春之序章',
              icon = 'https://image.mini1.cn/d/20240423/48ad4cb7fc5dc9f08621a169712552a8.png',
            },
          },
        },
      },
    },
    {
      mapid = '71541575816570',
      maptype = '魂环',
      subscribe_map = {
        task_id = '2,13',
        items = {
          {
            id = 4246,
            num = 1,
            type = 1,
          },
        },
      },
      mapaward_cfg = {
        {
          costcount = 1000,
          awardid = 2404021,
          cannotExchange = false,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4245,
              count = 1,
              des = '使用后可开通尊享月卡，拥有爆率提升副本次数增加等权限',
              name = '尊享月卡',
              icon = 'https://image.mini1.cn/d/20240423/9d74284c5b8e987217ba8688c92bca18.png',
            },
          },
        },
        {
          costcount = 400,
          awardid = 2404022,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4247,
              count = 10,
              des = '使用后可获得一片化蛟碎片，用于神器化蛟的合成升级',
              name = '化蛟碎片',
              icon = 'https://image.mini1.cn/d/20240423/ec78e2fb7251b9008c563ed41aa1a622.png',
            },
          },
        },
        {
          costcount = 200,
          awardid = 2404023,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4248,
              count = 10,
              des = '使用后可获得一片七杀剑碎片，用于座驾七杀剑的合成升级',
              name = '七杀剑碎片',
              icon = 'https://image.mini1.cn/d/20240423/2597a15bde5ece03df416c650366efd4.png',
            },
          },
        },
        {
          costcount = 80,
          awardid = 2404024,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4244,
              count = 1,
              des = '使用后可获得随机1000-10000金币',
              name = '金币福袋',
              icon = 'https://image.mini1.cn/d/20240423/9b7d17b41148b3ff5af46e6409ddf2a3.png',
            },
          },
        },
        {
          costcount = 100000,
          awardid = 2404020,
          cannotExchange = true,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4246,
              count = 1,
              des = '嘉年华限定专武，拥有150%伤害加成及炫酷技能',
              name = '冰狱 寒龙',
              icon = 'https://image.mini1.cn/d/20240423/fd36b894f2a1383affaf151ae9e4fadc.png',
            },
          },
        },
      },
    },
    {
      mapid = '64227458972164',
      maptype = '除妖',
      subscribe_map = {
        task_id = '2,13',
        items = {
          {
            id = 4162,
            num = 1,
            type = 1,
          },
        },
      },
      mapaward_cfg = {
        {
          costcount = 800,
          awardid = 2404031,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4228,
              count = 1,
              des = '用于仙骨的升级，提升仙骨战力',
              name = '仙骨升级元素',
              icon = 'https://image.mini1.cn/d/20240425/9db8b3bb353c18bb08cef4afdf24bbf2.jpeg',
            },
          },
        },
        {
          costcount = 500,
          awardid = 2404032,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4217,
              count = 1,
              des = '用于武器神化，提升武器战力',
              name = '武器神化核心',
              icon = 'https://image.mini1.cn/d/20240424/9699f05ee3c606aa42740291aee811b2.jpeg',
            },
          },
        },
        {
          costcount = 300,
          awardid = 2404033,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4159,
              count = 50,
              des = '激活/升级翅膀的必需品，珍贵万分',
              name = '翅膀突破石',
              icon = 'https://image.mini1.cn/d/20240424/c297345b93b6e960c715ed6c595789cb.jpeg',
            },
          },
        },
        {
          costcount = 200,
          awardid = 2404034,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4195,
              count = 1,
              des = '根据玩家等级的不同，吃一颗提升的等级不同',
              name = '无上九重玄丹',
              icon = 'https://image.mini1.cn/d/20240424/535e8f5119171b6e5f60e1a65ad2dbbc.jpeg',
            },
          },
        },
        {
          costcount = 100000,
          awardid = 2404030,
          cannotExchange = true,
          mapwardlist = {
            {
              itemshowtype = 1,
              itemid = 4162,
              count = 10,
              des = '用于踏金伏魔翅的激活与升级',
              name = '踏金伏魔翅碎片',
              icon = 'https://image.mini1.cn/d/20240425/18b865e9f5622c56fb13a51ae431f974.jpeg',
            },
          },
        },
      },
    },
  },
  subscribe_cfg = {
    subscribe_period = {
      start_time = 1714269600000,
      end_time = 1714528799000,
    },
    reward_period = {
      start_time = 1714528800000,
      end_time = 1715529600000,
    },
  },
}