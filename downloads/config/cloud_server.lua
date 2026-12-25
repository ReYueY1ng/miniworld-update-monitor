{
    --移速、飞天检测开关1
    anti_switch = 
    {
        speed = 0,
        fly = 0,
        cloud_speed = 0,
        cloud_fly = 0,
    },

    -- 以下开关型值，使用位标记，第一位开关，第二位提示 第三位踢人
    -- 例如 0关闭 1检测 3检测+提示 5检测+踢人
    anti_setting = 
    {
        speed = 0,
        fly = 0,
        cloud_speed = 0,
        cloud_fly = 1,
        switch_flag_cheat = 0,
        
        use_item_dist_limit_base = 500000, -- 道具使用距离基础值, (v^0.5/100)为格数, 如40000代表2格
        switch_dig_distance = 0,          -- 挖掘距离检测

        switch_place_block_distance = 1,  -- 放置方块距离检测
        block_distance_limit = 140,        -- 放置方块limit

        switch_move_protocal = 0,   -- 是否检测移动协议频率
        check_move_timeout = 15000,  -- 移动协议超时时间ms

        switch_use_map_edit = 5,    -- 地图编辑器检测
        switch_jump_height = 1,     -- 跳跃高度检测

        switch_ace_taken = 0,       -- 是否检测ace防剥离
        switch_heartbeat_speed = 5, -- 心跳加速检测

        switch_revive = 0,
        switch_gun = 1,
        switch_ad_shop_intv = 1,    -- 检查冒险商人购买频率
        switch_horse_check = 1,

        switch_clip_state = 5,      -- 穿透检测
        switch_host_clip = 5,      -- 云服穿透检测

        switch_tackle = 3,            -- 滑铲
        switch_grab = 3,            -- 抢断
        switch_dribble = 3,            -- 运球突破

        switch_packgift = 7,   -- 检测包裹道具 此开关三位分别控制三个判断 不做提示与踢人

        switch_no_coll = 0,     --检测玩家在方块中(穿墙)
        switch_new_no_coll=1,
        switch_music_paper_gain = 5,  -- 乐谱获取
        switch_move_sync_range = 30, 
        switch_move_check_value = 3000,
        switch_move_check_times = 1,
        switch_move_check_extra = 9,
		switch_rotation = 1,

        switch_move_type = 0,
		switch_dig_cost = 1,
        move_sync_trust_client = 1,

        chat_limit = {
            periods = {{2, 5, 300}, {5, 5}, },
            repeat_times_deny = 2,
            repeat_times_mute = 4,
            repeat_mute_seconds = 300,
        },
        protocol_limit = {
            -- aids= {"26758646319098"},  -- 指定地图打开
            rate = 100,  -- 灰度比例
            -- total = {{10, 3000}},  -- 总量限制, {n, m}n个tick最大接受m条协议
            -- default = {{1, 5}},  -- 单个协议的默认配置, 未配置则不限制
            codes = { -- 单个协议的配置
                {code = 3052, limits = {{20, 1}, {100, 2}},}, -- SET_CUSTOM
                {code = 4021, limits = {{1, 5}, {40, 20}},},  -- 睡觉
                {code = 3011, limits = {{3, 20}},},  -- 丢出道具
                {code = 5015, limits = {{10, 5}, {40, 8}},},-- tackle 铲球
                {code = 3050, limits = {{10, 5}, {40, 16}},}, -- 坐骑
                {code = 4016, limits = {{10, 5}, {40, 10}},}, -- 坐骑
                {code = 5101, limits = {{10, 4}, {50, 10}},},
                {code = 6102, limits = {{10, 5}, {40, 16}},},
                {code = 4010, limits = {{100, 5}}},
                {code = 6049, limits = {{100, 10}}},
				{code = 7009, limits = {{20, 100, 5}, {20, 20}},},
				{code = 3009, limits = {{10, 5}, {40, 10}},},
                {code = 7010, limits = {{20, 2, 5}}}, -- 烟花
            },
			codes7000 = { -- 单个协议的配置
                {code = "COIN_CONVERT_STAR_TOHOST", limits = {{100, 5, 5}}},
                {code = "PB_USE_SKIN_CH", limits = {{100, 5}}},
                {code = "TRIGGER_OPEN_DEVELOPSTORE_NEW", limits = {{20, 1, 5}}},
                {code = "GENIUS_SYSTEM_SETGENIUS_C2H", limits = {{100, 5}}},
                {code = "ACTION_INVITE_TOHOST", limits = {{100, 1}}},
                {code = "SIMPLE_ACTION_SEND_TOHOST", limits = {{300, 1}}},
                {code = "PB_USER_WEAPONSKIN_WASHINFO_CH", limits = {{100, 1}}},
            }
        },
        grey = {
            {rate=10, switch_move_check_times = 10,},
			{aids={"7356547110289", }, protocol_limit = {active=false}},
			{aids={"80818399610066",}, use_custom_gun_dist_limit=1000000, use_custom_gun_angle_limit=30, switch_custom_gun=1, use_item_dist_limit_base = 360000},
        },
        -- 仅客户端生效
        client_setting = {
            switch_inwater = 1,
            switch_new_move_sync  = 0, -- 客户端新版移动百分比比例 1表示1%
			switch_move_check_value = 5000,
            switch_chat_content_length = 320,
            grey = {
            }
        },
        -- 仅云服生效
        server_setting = {
            fly = 0,
            switch_multi_login = 1,  -- 检测多登
            switch_use_item_distance = 1,     -- 道具使用距离检测
            switch_inwater = 5,
            switch_chat_content_length = 320,
            
            switch_client_inwater = 1,   -- 游泳

            switch_revive = 1, -- 复活
            switch_interact_check = 1,  -- 攻击距离
            interact_range_limit = 500,  -- 限制攻击距离
            switch_force_new_sync = 1,
			switch_shoot_minute = 30000,
            grey = {
                {aids={"72453584133884"}, switch_move_check_value=3000,},
				{aids={"8595267892575"}, switch_rotation=5},
				{aids={"79385866714034"}, switch_time_velocity=0},
				{aids={"81437654777785", "95288996815229", "30340729197856", "2350465358048", "96423922912804", "14873901907750", "70936379406659", "23670836025262"}, switch_time_velocity=0, rate=0},
				{rate=100, protocol_limit = {
						time_mode = 1,
						total = {{1000, 5000, 5}, {50000, 8000, 5}},  -- 总量限制
						default = {{1000, 200}, {3000, 300}},  -- 单个协议的默认配置, 未配置则不限制
						codes = { -- 单个协议的配置
							{code = 3052, limits = {{1000, 1}, {5000, 2}},}, -- SET_CUSTOM
							{code = 4021, limits = {{1000, 5}, {2000, 20}},},  -- 睡觉
							{code = 3011, limits = {{1000, 20}},},  -- 丢出道具
							{code = 5015, limits = {{1000, 5}, {2000, 8}},},-- tackle 铲球
							{code = 3050, limits = {{1000, 5}, {2000, 8}},}, -- 坐骑
							{code = 5101, limits = {{1000, 4}, {2000, 10}},},
							{code = 6102, limits = {{1000, 5}, {2000, 16}},},
							{code = 4010, limits = {{5000, 5}}},
							{code = 6049, limits = {{5000, 10}}},
							{code = 7009, limits = {{1000, 150, 5}, {1000, 100}},},
							{code = 6077, limits = {{1000, 600}, {2000, 800}},},
							{code = 6157, limits = {{1000, 1000}, {3000, 1200}},},
							{code = 3060, limits = {{1000, 200}, {3000, 250}},},
							{code = 4016, limits = {{1000, 5}, {2000, 8}},}, -- 坐骑
                            {code = 5076, limits = {{1000, 100}}},--PB_PACKGIFT_NOTIFYITEMCHANGE_HC
                            {code = 3006, limits = {{1000, 30}}},
                            {code = 5041, limits = {{1000, 30}}},
                            --{code = 6016, limits = {{1000, 20, 5}},},
                            --{code = 6204, limits = {{1000, 20, 5}},},
                            {code = 7010, limits = {{1000, 2, 5}}}, -- 烟花
							{code = 7000, limits = {},},
						},
						codes7000 = { -- 单个协议的配置
                			{code = "COIN_CONVERT_STAR_TOHOST", limits = {{1000, 20, 5}}},
               				{code = "PB_USE_SKIN_CH", limits = {{5000, 5}}},
							{code = "SDBRemoteBin", limits = {}},
							{code = "sync_rp_req", limits = {}},
							{code = "spr", limits = {}},
							{code = "TRIGGER_OPEN_DEVELOPSTORE_NEW", limits = {{1000, 5, 5}}},
                            {code = "GENIUS_SYSTEM_SETGENIUS_C2H", limits = {{1000, 5}}},
                            {code = "ACTION_INVITE_TOHOST", limits = {{5000, 1}}},
                            {code = "SIMPLE_ACTION_SEND_TOHOST", limits = {{300, 1}}},
            			},
                        ugc7000limit = {{1000, 200}}
					},
				},
            },
        },
        move_sync_config = {
            move_sync_on_uins = {918258047,1784040240, 1878048624, 1038333279, 1873800777},
            move_sync_off_uins = {259505398, },
        },
    },

    -- server特定gm 可使用gm指令
    server_gm =
    {
        1249086286, -- lsj
        782091413,  -- wangxiong
        651000019,  --zhouqi
        936983964,  --zhouqi
    },
    -- 使用mod下载缓存
    use_mod_cache = 1,
    --  上报在线信息得间隔（秒）
    report_online_time = 600,
    -- test
    patch_setting = {
        bsdiff_open = 1,                    --差分开关 0 关闭， 1打开
        patch_url = "http://cs-patch.mini1.cn:8890",--patch server地址
        download_count = 1000,                --下载次数超过标准才进行差分
    },
    -- 灰度版本转换
    grey_exchange = {
    },

}
