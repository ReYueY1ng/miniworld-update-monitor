 {
  cfg = {
    rule1 = '1、仙奉祈福活动期间，使用祈愿积分参与活动可获得随机道具，可能会获得重复的道具。活动时间：6月7日10:00至6月27日24:00\n2、重复获得角色外观、武器外观、喷漆等唯一性道具时会自动转换成兑换碎片，转换后的碎片数量=兑换所需要消耗的碎片数量*25%\n3、参与仙奉祈愿活动会消耗祈愿积分，祈愿积分可通过购买幸运烟花获得。购买1个幸运烟花可同时获赠1个祈愿积分\n4、参与活动获得随机道具的同时，会根据掉落的随机道具内容，赠送一定数量的兑换碎片，赠送数量公示如下：\n（1）获得迷你豆及默契礼物随机礼盒将赠送兑换碎片*5\n（2）获得喷漆及定制部件类道具将赠送兑换碎片*3\n（3）获得头像框及武器外观类道具将赠送兑换*2\n（4）获得特效类部件将赠送兑换碎片*1\n5、随机道具掉落概率公示：\n（1）角色外观：0.01%\n（2）特效部件：0.62%\n（3）心情框：0.62%\n（4）武器外观：1.50%\n（5）头像框：1.50%\n（6）喷漆：2.875%\n（7）定制部件：2.875%\n（8）默契礼物随机礼盒*1：45.00%\n（9）迷你豆*20：45.00%\n注意：部分游戏道具需前往仓库解锁使用\n6、惊喜奖励：祈福过程中将会随机掉落折扣券和赠送券。赠送券可赠送给游戏好友，好友可获得对应数量的折扣券。折扣券可在单次祈福中自动抵扣1点祈福积分。每位好友可获赠的折扣券上限为10张。活动结束后折扣券和赠送券将失效，请及时使用\n7、兑换碎片可在兑换商店中用于兑换稀有外观等奖励，兑换碎片将在活动到期后消失，请各位冒险家及时兑换使用\n8、累计祈福次数达20次、40次、80次、120次和160次可获得兑换碎片奖励\n9、好友助力，成功邀请好友参与仙奉祈福活动（好友需通过专属邀请链接打开活动并至少成功祈福1次）即可获得3点祈福积分奖励。好友助力奖励最高可获得10次',
    rule2 = '1、消耗召唤积分即可参与巨无霸集结活动，有机会获得变形金刚：超能勇士联动限定外观黄豹勇士或白虎勇士。活动时间：5月31日10:00至6月27日24:00\n2、参与流程：\n（1）参与召唤前，各位冒险家需完成奖励选择后才可参与召唤\n（2）消耗10迷你币可购买幸运烟花*1，同时获赠召唤积分*1\n（3）消耗召唤积分参与召唤，可从奖池中获得奖励\n（4）每轮召唤所需的召唤积分数量将随召唤次数递增\n（5）轮次内召唤7次即可获得展示的7个奖励，随后奖池将根据上一轮选择所剩下的自选奖励构成下一轮奖励池，冒险家可继续参与新一轮召唤\n3、初始概率公示：\n（1）外观自选大奖：0.1%\n（2）头像框自选奖励：4.9%\n（3）喷漆自选奖励：10%\n（4）高级坐骑通用碎片：10%\n（5）普通坐骑通用碎片：15%\n（6）默契礼物随机礼盒：25%\n（7）迷你豆：35%\n4、巨无霸集结活动轮次内每次召唤所需积分数量公示：\n第1次：召唤积分*2\n第2次：召唤积分*6\n第3次：召唤积分*12\n第4次：召唤积分*18\n第5次：召唤积分*36\n第6次：召唤积分*58\n第7次：召唤积分*88\n5、每轮前3次召唤享受5折折扣\n6、一元礼包：活动期间内冒险家可通过1元购买获得超值礼包。礼包包含10个幸运烟花和10点召唤积分，低至1折！\n7、同时拥有【黄豹勇士】和【白虎勇士】即可免费领取联动限定动态头像框',
    ctrl_cfg = {
      switch = 1,
      startTime = 1717120800000,
      endTime = 1719503999000,
      version_min = '1.37.0',
      apiids_no = '102,35,51,101',
    },
    ver_topic = {
      ver_ctrl = {
        startTime = 1717725600000,
        endTime = 1719503999000,
      },
      lottery_cfg = {
        lottery_id = 70011,
        cost = 2,
        buy_item = {
          id = 12754,
          num = 1,
          price = 10,
          score = 1,
        },
      },
      ivite_task = {
        score = 3,
        limit = 10,
      },
      progress_cfg = {
        {
          value = 20,
          num = 8,
        },
        {
          value = 40,
          num = 16,
        },
        {
          value = 80,
          num = 16,
        },
        {
          value = 120,
          num = 30,
        },
        {
          value = 160,
          num = 58,
        },
      },
      ticket_cfg = {
        discount_id = 6666,
        present_id = 8888,
        limit = 10,
      },
      exchange_cfg = {
        {
          level = 1,
          num = 0,
          price = 122,
          items = '27305,27221',
        },
        {
          level = 2,
          num = 1,
          price = 57,
          items = '38528,99802',
        },
        {
          level = 3,
          num = 2,
          price = 32,
          items = '82147,33200,33143,82216,82217,82218',
        },
        {
          level = 4,
          num = 3,
          price = 17,
          items = '38041,76134,38022,76206,38512',
        },
        {
          level = 5,
          num = 5,
          price = 0,
          items = '10000,49051',
        },
      },
      store_cfg = {
        {
          index = 1,
          score = 488,
          limit = 1,
          items = {
            {
              id = 27305,
              num = 1,
              type = 1,
            },
          },
        },
        {
          index = 2,
          score = 1888,
          limit = 1,
          items = {
            {
              id = 25525,
              num = 1,
              type = 2,
            },
          },
        },
        {
          index = 3,
          score = 488,
          limit = 1,
          items = {
            {
              id = 27221,
              num = 1,
              type = 1,
            },
          },
        },
        {
          index = 4,
          score = 228,
          limit = 1,
          items = {
            {
              id = 38528,
              num = 1,
              type = 3,
            },
          },
        },
        {
          index = 5,
          score = 128,
          limit = 1,
          items = {
            {
              id = 82216,
              num = 1,
              type = 6,
            },
          },
        },
        {
          index = 6,
          score = 128,
          limit = 1,
          items = {
            {
              id = 82217,
              num = 1,
              type = 6,
            },
          },
        },
        {
          index = 7,
          score = 128,
          limit = 1,
          items = {
            {
              id = 82218,
              num = 1,
              type = 6,
            },
          },
        },
        {
          index = 8,
          score = 128,
          limit = 1,
          items = {
            {
              id = 82147,
              num = 1,
              type = 6,
            },
          },
        },
        {
          index = 9,
          score = 128,
          limit = 1,
          items = {
            {
              id = 33200,
              num = 1,
              type = 8,
            },
          },
        },
        {
          index = 10,
          score = 128,
          limit = 1,
          items = {
            {
              id = 33143,
              num = 1,
              type = 8,
            },
          },
        },
        {
          index = 11,
          score = 68,
          limit = 1,
          items = {
            {
              id = 76206,
              num = 1,
              type = 9,
            },
          },
        },
        {
          index = 12,
          score = 68,
          limit = 1,
          items = {
            {
              id = 38512,
              num = 1,
              type = 3,
            },
          },
        },
        {
          index = 13,
          score = 68,
          limit = 1,
          items = {
            {
              id = 76134,
              num = 1,
              type = 9,
            },
          },
        },
        {
          index = 14,
          score = 68,
          limit = 1,
          items = {
            {
              id = 38041,
              num = 1,
              type = 3,
            },
          },
        },
        {
          index = 15,
          score = 68,
          limit = 1,
          items = {
            {
              id = 38022,
              num = 1,
              type = 3,
            },
          },
        },
        {
          index = 16,
          score = 5,
          limit = 999,
          items = {
            {
              id = 49051,
              num = 1,
              type = 0,
            },
          },
        },
        {
          index = 17,
          score = 5,
          limit = 999,
          items = {
            {
              id = 10000,
              num = 20,
              type = 0,
            },
          },
        },
        {
          index = 18,
          score = 228,
          limit = 1,
          items = {
            {
              id = 99802,
              num = 1,
              type = 18,
            },
          },
        },
        {
          index = 19,
          score = 15,
          limit = 99,
          items = {
            {
              id = 49041,
              num = 1,
              type = 0,
            },
          },
        },
        {
          index = 20,
          score = 68,
          limit = 1,
          items = {
            {
              id = 12856,
              num = 1,
              type = 0,
            },
          },
        },
      },
    },
    monster_topic = {
      lottery_cfg = {
        lottery_id = 1,
        lottery_type = 3,
        lottery_repeat = 2,
        buy_item = {
          id = 12754,
          num = 1,
          price = 10,
          score = 1,
        },
        cost_list = {
          {
            id = 1,
            cost = 2,
          },
          {
            id = 2,
            cost = 6,
          },
          {
            id = 3,
            cost = 12,
          },
          {
            id = 4,
            cost = 18,
          },
          {
            id = 5,
            cost = 36,
          },
          {
            id = 6,
            cost = 58,
          },
          {
            id = 7,
            cost = 88,
          },
        },
        discount_list = {
          {
            id = 1,
            weight = 100,
          },
          {
            id = 2,
            weight = 100,
          },
          {
            id = 3,
            weight = 0,
          },
          {
            id = 4,
            weight = 0,
          },
          {
            id = 5,
            weight = 0,
          },
          {
            id = 6,
            weight = 0,
          },
        },
      },
      buy_gift = {
        product_id = 6001,
        rule = '1、超值1元礼包：活动期间内冒险家可通过1元购买获得超值礼包。\n2、礼包包含10个幸运烟花和10个召唤积分，礼包道具价值100迷你币，限时1折购买！',
        buy_item = {
          id = 12754,
          num = 10,
          score = 10,
          price = 10,
        },
      },
      reward_cfg = {
        own_items = {
          {
            id = 27304,
            type = 1,
          },
          {
            id = 27303,
            type = 1,
          },
        },
        reward = {
          {
            id = 33201,
            num = 1,
          },
        },
      },
    },
  },
}