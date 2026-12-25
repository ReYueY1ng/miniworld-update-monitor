{
  template = {
    {
      mainTitle = '魔法工艺',
      id = 'ActCt_98_1',
      rule = '1、活动时间：4月23日-5月24日  \n2、活动介绍：完成指定任务即可获得【魔法药水】。使用【魔法药水】可提升魔力值，魔力值达到对应等级即可领取相应奖励。  \n3、奖励：累计奖励为地图内道具，领取后需前往冒险地图中提取并使用。',
      act_ctrl = {
        switch = 1,
        startTime = 1776909600000,
        endTime = 1779638399000,
        version_min = '1.55.0',
      },
      activity_info = {
        is_open_share = true,
        score_icon = 'https://webpicture.mini1.cn/20260401/14354391109425-aff1-ae61-1009-9d1e0e221603.png',
        share_img = 'https://webpicture.mini1.cn/20260417/181323eb0dc8a6-e715-bd49-55ae-35fd28a16ea3.png',
        share_get_score_num = 5,
      },
      task_group = 'ActCt_98_1',
      version_introduction = {
        {
          desc = '【魔法系统】',
          reward_num = 5,
          pop_win = {
            title = '【魔法系统】',
            img = 'https://webpicture.mini1.cn/20260414/18150551825776-ee82-eb60-e8e5-e212622efe88.png',
            content = '法术系统以符能为核心，玩家通过提炼符能、铭刻法器解锁各类法术，涵盖蓝、绿、无色的三种法术力颜色，各具特点，可用于冒险辅助、战斗及娱乐，消耗法术卷轴即可释放，操作便捷且适配多样场景。',
          },
          id = 1,
        },
        {
          desc = '【魔法工艺】',
          reward_num = 5,
          pop_win = {
            title = '【魔法工艺】',
            img = 'https://webpicture.mini1.cn/20260414/1815132ea99c1c-ea45-87f3-6ff5-f9a50aa30924.png',
            content = '玩家可以收集各类素材，以符能粉尘为催化剂，在提炼装置中提炼符能并制成符能瓶；再通过符文铭刻仪式，将符能注入到容器中制成符文法器，比如将符能注入纸张中可以得到法术卷轴，即可释放各类法术。',
          },
          id = 2,
        },
      },
      task_list = {
        {
          id = 1,
          reward_score_num = 10,
          task_type = 'video_task',
          video_url = 'http://mdownload.mini1.cn/latest/huacheng/飞书20260415-174132.mp4',
          video_complete_time = 10,
          video_time = 20,
        },
        {
          id = 2,
          reward_score_num = 10,
          task_type = 'other_task',
        },
        {
          id = 3,
          reward_score_num = 10,
          task_type = 'map_task',
        },
        {
          id = 4,
          reward_score_num = 10,
          task_type = 'other_task',
        },
        {
          id = 7,
          reward_score_num = 20,
          task_type = 'other_task',
        },
      },
      progress_reward = {
        {
          reward_item_id = 201018,
          reward_num = 2,
          need_num = 5,
        },
        {
          reward_item_id = 17001,
          reward_num = 5,
          need_num = 10,
        },
        {
          reward_item_id = 11516,
          reward_num = 5,
          need_num = 15,
        },
        {
          reward_item_id = 11516,
          reward_num = 10,
          need_num = 30,
        },
        {
          reward_item_id = 17017,
          reward_num = 3,
          need_num = 50,
        },
      },
    },
  },
}