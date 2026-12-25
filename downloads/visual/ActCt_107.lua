{
  template = {
    {
      mainTitle = '坐骑直售',
      id = 'ActCt_107_1',
      rule = '【浮光月华 直购礼遇】  \n活动时间：[2026.9.22 10点] -[ 2026.11.12 24点]  \n  \n浮光流转，月华倾泻。限定坐骑「浮光月华」直购礼遇开启！  \n  \n活动期间，可购买以下礼包：  \n初遇礼包：内含限定坐骑「浮光月华」。  \n臻境礼包：内含限定坐骑「浮光月华」及晶能核心。  \n晶能核心礼包：可单独购买晶能核心，用于坐骑培养升级。  \n  \n活动期间内将坐骑「浮光月华」升级至满级后，还可额外领取限定头像框「浮汐曳光」。  \n  \n温馨提示：活动结束后，相关礼包将无法购买，请及时参与。',
      act_ctrl = {
        switch = 1,
        version_min = '1.59.0',
        startTime = 1790042400000,
        endTime = 1794499199000,
      },
      giftcfg = {
        cost1 = 400,
        cost2 = 368,
        maxlimit = 99,
        giftitemNum = 200,
        giftitemId = 10069,
      },
      horse_giftcfg = {
        apiids_no = '125,200,100,115,118,120,134,135,122,126,101,102',
        buyCfgs = {
          {
            id = 1,
            diy_product_id = 8002,
            costnum1 = 11198,
            costnum2 = 8290,
            txt = '坐骑+晶能核心',
            items = {
              {
                id = 25580,
                num = 1,
              },
              {
                id = 10069,
                num = 5385,
              },
            },
            costmoney1 = 1119.8,
            costmoney2 = 829,
          },
          {
            id = 2,
            diy_product_id = 8001,
            costnum1 = 428,
            costnum2 = 310,
            txt = '坐骑',
            items = {
              {
                id = 25580,
                num = 1,
              },
            },
            costmoney1 = 42.8,
            costmoney2 = 31,
          },
          {
            id = 3,
            diy_product_id = 8003,
            costnum1 = 10770,
            costnum2 = 7980,
            txt = '晶能核心',
            items = {
              {
                id = 10069,
                num = 5385,
              },
            },
            costmoney1 = 1077,
            costmoney2 = 798,
          },
        },
      },
      fullawards = {
        {
          id = 33310,
          num = 1,
        },
      },
      horseId = 25580,
    },
  },
}