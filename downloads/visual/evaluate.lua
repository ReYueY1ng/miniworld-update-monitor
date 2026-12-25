{ evaluate = {  evaluateHelp =  {
  strDesc = '作品的好评率=好评数/总评价数  \n（1）满足标准的评价，才参与好评率的计算。有效评价基于打分、评价内容质量、发布评价用户的游戏行为等因素综合统计；  \n（2）需满足游戏行为后才能进行作品评价，请大家认真对待创作者辛苦创作的内容，创作不易，大家的友好建议与真实反馈是对创作者最好的鼓励；若出现历史游戏数据未记录不能操作评价，请重新进行游戏后再进行评价。  \n（3）若收到异常刷评或非正常手段影响作品评价的反馈，官方将对恶意行为进行处罚，解释权归官方所有，请大家共同守护公平公正友好的游戏氛围。  \n  \n好评率展示及标签说明：  \n（1）作品评价人数达到指定数量后，会呈现出作品当前的好评率，减少因评分人数太少好评率波动较大的现象，提供更有效的评价数据给玩家参考。  \n（2）好评标签将显示作品综合口碑和近期口碑，方便玩家快捷了解作品评价概况——  \n【1】好评如潮：有效评价人数达到指定数量后，好评率达到90%的作品将获得此标签  \n【2】较多好评：有效评价人数达到指定数量后，好评率达到70%的作品将显示此标签  \n【3】褒贬不一：有效评价人数达到指定数量后，好评率未达70%的作品将显示此标签  \n【4】较多差评：有效评价人数达到指定数量后，好评率较差的作品将显示此标签',
},  show_params =  {
  show_limit = 50,
  posting_tag = 4000,
  day_calc_rule = {
    {
      idx = 1,
      label = '好评如潮',
      limit = 500,
      good_rate = 90,
    },
    {
      idx = 2,
      label = '较多好评',
      limit = 100,
      good_rate = 70,
    },
    {
      idx = 3,
      label = '褒贬不一',
      limit = 100,
      good_rate = 30,
    },
    {
      idx = 4,
      label = '较多差评',
      limit = 100,
      good_rate = 0,
    },
  },
  total_calc_rule = {
    {
      idx = 1,
      label = '好评如潮',
      limit = 500,
      good_rate = 90,
    },
    {
      idx = 2,
      label = '较多好评',
      limit = 50,
      good_rate = 70,
    },
    {
      idx = 3,
      label = '褒贬不一',
      limit = 50,
      good_rate = 30,
    },
    {
      idx = 4,
      label = '较多差评',
      limit = 50,
      good_rate = 0,
    },
  },
},  elevel =  {
  rule = {
    {
      level = 5,
      label = '点评专家',
      limit = 10,
      good_num = 100,
    },
    {
      level = 4,
      label = '资深点评家',
      limit = 5,
      good_num = 50,
    },
    {
      level = 3,
      label = '高级点评家',
      limit = 5,
      good_num = 20,
    },
    {
      level = 2,
      label = '中级点评家',
      limit = 10,
      good_num = 1,
    },
    {
      level = 1,
      label = '初级点评家',
      limit = 5,
      good_num = 0,
    },
  },
}, }}