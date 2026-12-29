-- utf-8 --
{  
    ver = '0.12.5',
	_file_desc_ = "version_0",

    s7    = 1,
	s7_V2 = 1,
    webp  = 1,
    gzip  = 1,
    
    switchOf64Day = false, --64屏蔽功能的开关

    CloudGamingTimeout = 45, --云服联机/云服调试客户端超时时长

	BusinessRealNameSwitch ={     --商业化实名开关
        Subscription = {           --订阅实名
                apiids = "1,7,45,999", 
                version_min = "1.3.0", 
                startime = "2021-08-01 00:00:00",
                endtime = "2022-08-30 00:00:00", 
                city = "*",
                realname = 1,      --0关闭 1开启
        },
 
        Askfor_Skin = {            --装扮代付实名
                apiids = "1,7,45,999", 
                version_min = "1.3.0", 
                startime = "2021-08-1 00:00:00",
                endtime = "2022-08-31 00:00:00", 
                city = "*",
                realname = 1,      --0关闭 1开启
        },
        
        Askfor_MiniCoin = {        --迷你币代付实名
                apiids = "1,7,45,999", 
                version_min = "1.3.0", 
                startime = "2021-08-1 00:00:00",
                endtime = "2022-08-31 00:00:00", 
                city = "*",
                realname = 1,      --0关闭 1开启
        },
        
        Askfor_BP = {              --bp卡代付实名 
                apiids = "1,999", 
                version_min = "1.3.0", 
                startime = "2021-08-1 00:00:00",
                endtime = "2022-08-31 00:00:00", 
                city = "*",
                realname = 1,      --0关闭 1开启
        },                
  },
----------------------------------------------------------------------------
	-- 最佳拍档配置
	partnerCfg = {
		-- 开关配置
		switch = {
			-- 个人中心【最佳拍档】入口
			playerCenter_entry = {
				Open = 1, -- 0.关闭 1.开启
				version_min = '1.23.0',
			},
			-- 个人中心【最佳拍档】双人展示
			playerCenter_RoleShow = {
				Open = 1, -- 0.关闭 1.开启
				version_min = '1.23.0',
			},
			-- 好友页【最佳拍档】入口
			friend_entry = {
				Open = 1, -- 0.关闭 1.开启
				version_min = '1.23.0',
			},
			-- 好友页【最佳拍档】添加关系选项
			friend_relation = {
				Open = 1, -- 0.关闭 1.开启
				version_min = '1.23.0',
			},

			-- 添加关系页选项
			relations = {
				-- 【挚友】
				[1] = {
					Open = 1, -- 0.关闭 1.开启
					version_min = '1.23.0',
				},
				-- 【知己】
				[2] = {
					Open = 1, -- 0.关闭 1.开启
					version_min = '1.23.0',
				},
				-- 【姐妹】
				[3] = {
					Open = 1, -- 0.关闭 1.开启
					version_min = '1.23.0',
				},
				-- 【兄弟】
				[4] = {
					Open = 1, -- 0.关闭 1.开启
					version_min = '1.23.0',
				},

			},
		},
		maxCount = 4,
		reportLen = 360, -- 单位s
		levelScore = {
			[1] = 100,
			[2] = 600,
			[3] = 2000,
		},
		relasion_level = {
			[1] = {
				[1] = {
					level = 1,
					name = '挚友',
					icon = 'Partners_icon01',
					award_id = 1,
				},
				[2] = {
					level = 1,
					name = '挚友',
					icon = 'Partners_icon01',
					award_id = 1,
				},
				[3] = {
					level = 1,
					name = '挚友',
					icon = 'Partners_icon01',
					award_id = 1,
				},
			},
			[2] = {
				[1] = {
					level = 1,
					name = '知己',
					icon = 'Partners_icon04',
					award_id = 1,
				},
				[2] = {
					level = 1,
					name = '知己',
					icon = 'Partners_icon05',
					award_id = 2,
				},
				[3] = {
					level = 1,
					name = '知己',
					icon = 'Partners_icon06',
					award_id = 3,
				},
			},
			[3] = {
				[1] = {
					level = 1,
					name = '姐妹',
					icon = 'Partners_icon07',
					award_id = 1,
				},
				[2] = {
					level = 1,
					name = '姐妹',
					icon = 'Partners_icon08',
					award_id = 2,
				},
				[3] = {
					level = 1,
					name = '姐妹',
					icon = 'Partners_icon09',
					award_id = 3,
				},
			},
			[4] = {
				[1] = {
					level = 1,
					name = '兄弟',
					icon = 'Partners_icon10',
					award_id = 1,
				},
				[2] = {
					level = 1,
					name = '兄弟',
					icon = 'Partners_icon11',
					award_id = 2,
				},
				[3] = {
					level = 1,
					name = '兄弟',
					icon = 'Partners_icon12',
					award_id = 3,
				},
			},
		}

	},

 		-- 需要屏蔽的avatar部件颜色的ModelID
	ShieldPartsSkinColorCfg = {
        --version_max = "1.24.0",
        ModelIDList  = {
            [82] = true,    -- 巡游警长鞋子
			[83] = true,    -- 巡游警长裤子
			[84] = true,    -- 巡游警长衣服
			[85] = true,    -- 巡游警长表情
			[86] = true,    -- 巡游警长头饰
			[638] = true,   -- 侦查小队
			[412] = true,    -- 爱心创口贴
			[1967] = true,    -- 华夫饼
			[1994] = true,    -- 超能大作战
			[1995] = true,    -- 超能短裤
      }
    },

    ----------------------------------------------------------------------------
	--bugly是否上报valuemap的开关
	bugly_valuemap_cfg = {
		apiids = '1,2,999,69',
		version_min = "1.26.0",
	},

	--语音转文字
	speechRecognizeCfg = {
                version_min = "1.20.10",
                apiids = '999',
        },


-- 新聊天系统配置
pushchat = { pushchannel=1, pushlb = "https://chatpush.mini1.cn:19602" , uins="*", apiids = "1,110,79,3,34,11,12,45,2,121,45,7,36", allopen=1 },
chatpushmsg = { msgurls = "https://chatpush.mini1.cn:19602", apiids = "9999", allopen = 0 },


--组队客户端开关，默认关闭
team = {
	uin_list = '935963178,845164719,623047860,1182271222,918296141,856757223,2222,1313764525,1310035266,1316440036', --uin 列表
	version_min = '1.1.5',  -- 最低版本
	open = 1, -- 1 打开 0 关闭
},

----------------------------------------------------------------------------------------------------------------
-- achieve参数校验
ach_check_param_cfg = {
    check_key = 'mini1_achieve'	
},

----------------------------------------------------------------------------------------------------------------
------回流系统开关
	back_conf = {
       apiids_no = '9999', version_min = "0.50.0",   
	},

-------------------------------------------------------------

recharge =      --充值支付sdk分渠道屏蔽
{
  close_list = "32,38,39,40,41,42",
},
-------------------------------------------------------------


--删除账号历史记录按钮不显示开关
delete_history_btn_option = { apiids = '53', version_min = "0.49.0",},


----------------------------------------------------------------------------
	-- 快手绑定相关
	kuaishou_bind = { 
		version_min = "0.49.0",
        version_max = "1.20.6",
		Loginshow = 1,  -- 1时入口展示， =0时关闭
        onshow = 1,     -- onshow=1入口展示, onshow=0关闭
        action = 1,     -- 跳转绑定页面 
        jpg = "beijingtu1",		-- 背景图素材
	},


----------------------------------------------------------------------------
	-- ios 手Q 登录屏蔽内容0关闭；1开启
	ios_qq_login = {
	PullQQFriendData = 1,       --拉取好友列表好友数据
    QQFriendList = 1,           --手Q同玩好友列表
    mainQQFriend = 1,           --主界面侧边好友栏
    roomInviteQQFriends = 1,    --房间内邀请手Q好友按钮
    homeQQFriend = 1,           --家园手Q同玩好友列表
    QQSharePic  = 1,            --分享图片
    QQWaterSharingEntrance = 1, --浇水分享入口
    mainQQMembershipIcon = 1,   --主界面会员图标
    QQMembershipIcon = 1,--个人中心会员图标
	},
    ios_qq_ver={version_min="0.51.0"},

    ios_qq_bind = { 
        -- ios迷你号登录绑定QQ相关
        onshow = 1,     -- 用于控制QQ图标入口icon展示, onshow=1入口展示, onshow=0关闭
        action = 1,     -- 跳转， action=1跳转绑定并拉起QQapp进行授权绑定 
        red_mark={--配置开启,不配置默认不显示红点
                cd=86400,--刷新间隔,以秒为单位
                count=1,--周期内红点展示次数
               
         },
	},

----------------------------------------------------
--国内游密语音开关
yume_voice_option = { apiids = '999,34', version_min = "0.49.0",},

yume_room_voice_option = { apiids_no= '6', version_min = "0.49.0",},
	--组队语音开关
	team_voice_switch = {

	-- 注册多少天能够打开麦克风
	register_time_limit = 7,
	--渠道开关
	apiids_no= '299',

	},

voice_no_audit = {apiids= "2,121,5,7,12,36,31,13,100,3,11,45,89,128,35,32,34,4,6,8,9,10,14,15,16,17,18,19,20,21,29,30,32,33,37,38,39,40,41,42,43,44,47,49,50,101,200,999,122,109,53,99,51,199,399,123,60,302,61,22,24,345,69,124,65,64,71,74,62,303,73,72,70,68,67,66,63,75,127,126,125,85,86,76,102,410,112,113,90,77,78,402,79,87,129,91,80,54,81,116,82,83,84,88,92,93,94,299,117,118,95,96,97,52,114,55,56,57,58,992,119,59,28,991,130,131,132", version_min = "0.49.0",}, -- 不送审的渠道配置

--是否打开youme防沉迷开关 1就打开 0就关闭
--如果打开就是limit_rule_login.limit_rule时间段才能使用 
    yume_voice_limit_rule_open = 1,
--youme变声配置参数 一共6个
youme_magic_voice_info = {
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoDAhlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDh53WhvKvgNa3g5+Rh7auh5aB0ceCQxhEC00WMxYGRHtXFF8XF0sGEQgEBFJBSRBAV1YPAwVWeFlVURANGgJcDExBChQLVUsfVQtTXwtaQA1aUVEAVwxbBwpcEAkMBxQeEUYERwNVQVkbRGQVOxAFU0V0Ug0VAkQPfQcLRUsbBQcQS1E0NnQpJwFSBGI6algJB3ZNMVUiRAAVfls8AzQAAFxvFGAOSw4NaFUMIwhdWwd4AylTCFxbfxNccW9iB2UPDQEdIyAADA1sEFZ1VhJdJQN2DS1zAncKEkgVIU4tZ1VxUQB0L1kpAnhEGy8uIwNzdF0xAw1fBFpgYHRtWS1GOCZPMzgFfikAFzwAdzV3DiALaFwpBiIHNjZACCgzJGJjfwc8GjNNURBLd3cIEgZgfHNWEBcGAwR0TQVFZRNRYyszblFSUUVQDmocZA4sa1JUeHRaUWZUHww2bQwUKw4HZ0RiFVQlDgdMcWVEVyExAlt1UxVNTVthbl5CYVNUBlcZFGhcJU11UxZZHnsPFVN+G3dAHzUPQxhEFFQDEgMMRF8RDFQZQEsaEG9RRkZZRwMAFBlGFxdaUhoCFgcDDVMBU1RcSFdTVVBLDFEFXE8BB1QEH1EHC1YFBAAKV15VBxRP\",\"innerUserId\":\"694370621701812225\"}",
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoDBRlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDh4j0hMODjPmLS9SY5dyx5NyOvIGX0tDeydH91YrfvxAfFApAFm0QBkt9UEZZR0dDU0dVUlIFFBQaRFNUUwBUBCxZCARECkcFVwscQQ1MWwcdS1kJUwZdBRJXCwUAB1NfXFcLURBXCgcbGBYUAhdTXRQPRjNbagVOSQF3Um0kUDE4TAcuAV5QDlEjdVQIVFJWaXlzAwQbGyIJTVILDDthXQVXBlxUSiohdVFtIBoGRGIDByMIG0RRbw9HHWZpEH4EKQ1TBCdmD1NiU1QBVkoOAUNrcS1GC04KKFMDKysBX0VwYTJdIE9QFlp2WR4tUVcGfh4IEldlTEJeH0tASS5aMyUAVjY8XysXFzdQASBwHS1rWlg2exYFXhMIMR83NnkAdWUIGjpJJ1thZgU8Cy1Eex0BCQcNeEZ0TUxldgxQACYxaQEWF0FXERc0X0k2Fn4qRUUNBUoOcw0cYRc+JwEESmYFAXAEdTNUAEYEFDozdlEdQQ4LBAFQW04fA0B+WFo4VG0zB15hNglUU3dxBAFEMGdHUl1AA3IlHn0qTTQxe2UFBAJ6DHATImxfBSwnKmdSXkQVUgECTllWTl5FeTFCUw8OPSsNWSYRbzRFCCl1Ug4DXWAVUwABUQtuICpXVVpzHFM9fBcNMxZdZmE9BhFwdV9lKlAFGHpsXVdmZQECajERVysHVEUjFFE2Bl9UfVk4XFsHVWMgbDMzdwNXUQ0BeQRFKgQWbgErSX1NTzs8Vnh4bAhAThFGVFlAVFhKDBFbUxRHEh9DMwNKRAgaUwkUThFHQQ1WQw5EUQxXVFdRAFYeAFBQVxVXVA5QGVxSUwUdU1ZdVVNRUgoNDAJTGhw=\",\"innerUserId\":\"694370621701812225\"}",
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoDBBlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDhazShMWAgNa3g5+Rh7auhaeF0ceCQxhEC00WMxYGRHtXFF8XF0sGEQgEBFJBSRBAV1YPAwVWeFlVURANGgJcDExBChQLVUsfVQtTXwtaQA1aUVEAVwxbBwpcEAkMBxQeEUYERwNVQVkbRGQVOxAFU0V0Ug0VAkQPfQcLRUsbBQcQS1E0NnQpJwFSBGI6algJB3ZNMVUiRAAVfls8AzQAAFxvFGAOSw4NaFUMIwhdWwd4AylTCFxbfxNccW9iB2UPDQEdIyAADA1sEFZ1VhJdJQN2DSgEKkYMEUoAPC43BHwBRgIFMFAPIFxbB1wQN3gAc1cpIBRhQl9qDANRVgV5MiRyEE4rcw4XdzAFXjp9QzELAmMiSFh9HjFXMjQJUgMGf2QWdgZZMQ4Wenc1EQp1QX8MUzETXlRhXn9DAWgKXConVjQ4EWEgH2sIAgFTWnMFQXttHQo0BzMuYioNKw5DfXVHEAEYASc6UlFNF0wgdGUGRBILO3FeaklFB0dpEVQNFQogKhdCAQpwAHx5F1tyBkZFRQsPQxhEFFQDEgMMRF8RDFQZQEsaEG9RRkZZRwMAFBlGFxdaUhoCFgcDDVMBU1RcSFdTVVBLDFEFXE8BB1QEH1EHC1YFBAAKV15VBxRP\",\"innerUserId\":\"694370621701812225\"}",
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoDBxlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDh4j0hN+EjPmLS9SY5dyx5NyOvIOm1tDeydH91YL3nt2Pv0cZQFcWF2xHURYqARAKFEAXBxACBggOFh4VSABQCgNfAC8HXQBEAkRRVw8XTw1GX1FKSwxZBwNRARAKClVXV1MIWgNWBxFWXVBGT0dCUURUCUBYEUZoSWxHAFsSclcNT1QTUXVWX0oVSA4ES0VWZmJwKHNYAFA+YDEIDldyS2ZRJkUESSVaY1JjUlEKa0FjWRcPDGJXAH9fCl4PLwUsU1IKDCEbDSVgPFRuDFYPGnF0BA1ZNUICKQxJDSJTcgt6ZSpNMWoEW05WXShbVGh0GQEzEzZfAg9uAAdnTi19Mgx8NAtRCT0PWlREeklDWhVVVkQhdylTDFV6FTQHJn0dRAE2Bg8KLFRufU4DAQB6AEN/CSEBRHJUUAZEZwwMXgBVViQ4TXsLHmEkZEAHXk4RB2EHB1oyVw5VC1AOPyxidFh4CmwFCigtV1ZlDg8hCnJCUhUYF1xTVlBfXnpzDwAXWl4pNzNgBxMBKUF0IwlaAXtnZS9cUBsDDndTM1YQUFhAC0cZQEgPAk1SWxYORwgBGhcXGxFlU0oaDhAGCEMfQxdNDAVECkdTDFMAClAPUk8FB1FRH1UDUQAVWldTVBtXUA9SBABcUVYBBFBGHg==\",\"innerUserId\":\"694370621701812225\"}",
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoDBhlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDhJXGhMKaitqwgaaPhoGbi6yB0/CajojvRhRACRAXY0FWRCxRQAJBFkpRRlVTVQQSGhcUAwFYV19delNaXUMJQwFXCE8fXxALXUhLVQ9YUQtQRFsNUQRQAwlXAwgBEVlbVxRJFxJZEQJUFg5GEzVDaEMCBxEjBVlPCUYFcgtYQRIYDgMTFQQwNnwqcwFWD2w6YFxfUHYYYQEnSAQXI1psVGQAV1o7STYPSllaNQJddVsOXFMsVH4HUldZdRxQIms7BG4LDl9IJyAID1lsFF17VhhZc1R2WHgfNFUmLVczRQdBXEp+IFdSNXpRbiIUInEJAldTNwUDU2tsewdbTTgGKA56IRVWdgQTcFRnegMKbCxiVFIndCBiEQwJLAgjE3VTHB0JeCZ5Ww8KbXA+JQ8Cfl4ACQMWGFcPEwF4bwlXZSgQYFcJLANQAFMQZlklQ2MjA0FTJkpOBxMSChseAwpeQUFgImM4YTkhdXYGLipcQGEZZSY2W0FXDm1iBmRBSl8zK3NQGVd4AilLXlFhJ05xCkRkTBBaKwBbRhRAFgkCQlRcRAgXWAlPQUpNRzIGFxAKFARUQE4RQ01RUBANGlQHVFAKV1cCHVNTXVMfDFUOUk8LAwJTHwRXX1MJAAJXVg4CVxQY\",\"innerUserId\":\"694370621701812225\"}",
	"{\"effectInfo\":\"GEdTXFpaEzYQWldUbF1fUhpbAFFOGgQRFlsAHxpcEGEtbHsnBgoAInFRciNTDVBeJ1ZzAQoDJnZVD1InCg1yIFtSAAUHDFxbIHAFDhoYEFVKAF0FQAJHLjZgKkQURFFIF2ZXEFBaXRJXQw5EBUoPUFFOQApSFEkXB14FBlpAfQBBXwoCDxlGBwxXYlFVURANCVcEU1AKUlBTAElEXhRXXSRWRC5aX10QEFtPRAZdBQ8LN19fVhRfBU4aBg1dYF0JBkcIABoXDREkQVNdfltAe1EMWhVAAgMACkMAGxREW0skS1MHEQhAFkcEGEQNSzIHHAZSEAlQBFkRXU9BVFtQAQ9HCBJmdyEvUgMUFBpaU1pdQwlDiqj4iei5jPmLiY6wh5yFi5iq3fuBhqDOi4TrRElBWUdHYxZQEHEHQQMWQRcGFwMABgNGTkBDV1tTVVVSdgBeBEACRwIJXUsfVxNfXUxAWw9SVV0HRA5dBQFcBwsKAlhWQVkMUUAUQRNYRlUJQV8QdhkFIVBWV10LV04HVFcrZlAkSBE5CkQ1MwteQW8bdFpQXGhjIQoSUVIlXgclLTlAVGAHA29NfQIxXXp1BzYvQwNCRBAxVl51Sl5kAnlLUAEUOF8BEDJBFgFiDWdAMWBkAAJkB1Z+JV0kNg8bDlUoWgdbAhxhMWs6C1NAX0sPCGJ8VEMTDglXZXZifmh/d1RkFFNCMwgkBlMifklWSBZuAw5CQAEjQlZmKAUMNzMmJWBEVEI0XRANFjtPeV4CBjNlU35TN1RaVUJpd25eGEgVXTcEeh8ALHwnK1kAA2ALAGwWZBl2VHMjXCQSWhc8UzRsaxh3E2dWcgUNC3xhFw8THQlvdDMAJHRBXXNmWUdBF0EHNlQwKSh5VD93X0F/GHdkIAoCXTNnOG5RPV41FgBRWUNxfj8DDXoLUgFuDDNIXX5CfF1WWiNpBBNgW2tYQlBjLlBuEDkNdgtWbSpTSQMORzNLd1YzfyZ+EilaElZUJ18EUmxRbzN/KRJVYkRTKSkLEhoXFA4DR1BXSlkQDQlNERIbSzMEFBJfRAlWEBRATEMLVxAORgdVAVRWClQCSFUDVwYbUQJVXE5bCAIDSQYGCwcHVwBQVwsGXBpJ\",\"innerUserId\":\"694370621701812225\"}",
},
--------------------------------------------------------------------------------------------

punisher  = {
     voice = {
        Engine = 'yitu',
        returnAllText = false,
	    callback = { --只能配IP 这个会给第三方调用，网关要加密机制才能过
			[1] = "http://47.106.195.9:8800/",
            [2] = "http://47.106.195.9:8800/",
			[3] = "http://47.106.195.9:8800/",
			[4] = "http://47.106.195.9:8800/",
			[5] = "http://47.106.195.9:8800/",
			[6] = "http://47.106.195.9:8800/",
			[7] = "http://47.106.195.9:8800/",
			[8] = "http://47.106.195.9:8800/",
			[9] = "http://47.106.195.9:8800/",
			[10] = "http://47.106.195.9:8800/",
		},
		
     }
},
-------------------------------------------------------


	subscribe = {
 		appid_no = '52,36,8,17,18,19,7,55,7,12',
        version_min = '0.32.0',
        option1 = {
        pic1_url = 'https://webpicture.mini1.cn/20230928/11281438434fb4-98b9-f8fe-de13-23c08f079db3.jpg',
        action = 0,
        id=20220920001,
 action_url = 'https://mp.weixin.qq.com/s/ztA7dq94Pimk0sp9xp_WtQ'
        },
        option2 = {
        pic2_url = 'https://webpicture.mini1.cn/20230928/1128271e32a14f-4549-0076-e25f-b7a5ba902aca.jpg',
        action = 0, --0打开链接，1打开小程序
id=20220920001,
        action_url = 'https://weibo.com/p/100808baecf17ac680463795ea5e91e07bd392'
        }
},

		Special_rechageguide_apiids = "9999",   --特殊档位充值引导
		Normal_rechageguide_apiids = "1,45,110,999",       --普通档位充值引导



	-- 进入房间load页面
        loading_room_list = {
                [1] ={path= 'https://webpicture.mini1.cn/20250630/1622588024c203-1975-690f-4474-172b277c12eb.jpg',md5 = '9d7c246bf2b0e6de70b5efea1623e098',},--冰原
                [2] ={path= 'https://webpicture.mini1.cn/20250630/1622587834db3d-3671-d5a6-e629-182e75a0fe81.jpg',md5 = 'a104677934788cba5611042bfaabf9f2',},--天空
                [3] ={path= 'https://webpicture.mini1.cn/20250630/1622588607efae-0819-212b-fe62-5affe9d97968.jpg',md5 = '8d4a8eb1765e9eb9c92dc8edf243aa93',},--紫色
		        [4] ={path= 'https://webpicture.mini1.cn/20250630/1622587cbb4026-2aef-ee6e-cee0-be11ebbc1ffd.jpg',md5 = '86c1d3dc3ed4ca1838fd12f733ec9a64',},--海底
		        [5] ={path= 'https://webpicture.mini1.cn/20250630/162257851e2c8b-d541-12cb-83c9-85ada594f853.jpg',md5 = '3d4cc0ac2046009e16a94cfde03b1c36',},--沙漠              
               
               -- [1] ={path= 'https://webpicture.mini1.cn/20230728/11252309175f72-7666-416e-3c30-f04481cbdf8e.jpg',md5 = '496892CE15D1319C4DC888EBF1C23CEB',},--冰原1
               -- [2] ={path= 'https://webpicture.mini1.cn/20240318/161226e3dfca18-4706-8114-cd85-c6a10180c46c.png',md5 = '91A199E87C3C24DE3764BB16F42C831D',},--春桃
                --[3] ={path= 'https://webpicture.mini1.cn/20240318/1612266d1a580c-20c2-1ee7-798e-0887479c462c.png',md5 = 'A05DC35B7670745D9C3B9C8979D91BB2',},--枫树
                --[4] ={path= 'https://webpicture.mini1.cn/20240318/161226436f3dd6-3be1-4950-458b-50370c2789cb.png',md5 = '599F6F4DBDC0A81DB00907F2E51BBC02',},--冬松
                --[5] ={path= 'https://webpicture.mini1.cn/20240318/161226d9e9f352-e8ce-4d17-e00c-e996b3aac97a.png',md5 = '3DF320E4DFF4CE170A085827CB5F055D',},--入画来
                --[6] ={path= 'https://webpicture.mini1.cn/20240318/1612267053bd4c-502c-9a6c-feec-f160b7797a48.png',md5 = '105422886B15671C90DCA09BB1A6CEFC',},--竹子
                --[7] ={path= 'https://webpicture.mini1.cn/20230412/16191207d6e8ac-6665-3a56-ad7f-42c22adc5d73.jpg',md5 = '275EE1A987337E3962C47DB1DD6C24AA',},--防诈骗
                --[6] ={path= 'https://image.mini1.cn/d/20211018/6031ac23507d19be784f6f0d6fdcc397.png',md5 = 'BF0348F191B36D0C4ABA5639BC85AC0C',},--莺初空侯
                --[5] ={path= 'https://image.mini1.cn/d/20210609/35d46864ad0385d3e57969fb8682299e.jpg',md5 = 'ECD4BF9841880277F7901930BAE93A7D',},--小龙人
                --[6] ={path= 'https://image.mini1.cn/d/20210708/553d734c38ee51aa4b36ccab488955da.jpg',md5 = '040A5984F1D224C3B6A76A882BAC6542',},--白雪
                --[8] ={path= 'https://image.mini1.cn/d/20210926/f15f86c4ae517789215379a5aaa26144.png',md5 = 'E05913AF2AE01A752F268646F4FFB49D',},--龙响无双
                --[1] ={path= 'https://image.mini1.cn/d/20210624/6cec8c0dee8e47dfa1717cb74690f2b2.jpg',md5 = '59E5735B09FA6BF9F680EBB9A6BCFF63',},--白天鹅
                --[10] ={path= 'https://image.mini1.cn/d/20211203/b4576494b035d281024e2591dc408959.png',md5 = '1069FFD24F32BE98497F6F3675ADBD26',},--花小楼音乐版本
        },

	gift = {
		giftpack = 1,		--商店礼包标签总开关 0:关闭, 1:开启
    	        icon = 0,		--主页面icon入口开关 0:关闭, 1:开启
		redpoint = 0		--红点配置 0:关闭, -1:只显示一次, 大于0:每日显示次数
  	},

    clear_cache_day = 0, --每2天检查一次文件清理
    clear_cache_split_time = 5, -- 删除次数

	not_open_wdesc_check = {},

	collaborationmodeon = 1, -- 协作模式开关 0：关闭，1 打开
	mapRoomInviteFriend = { day=1 },    --房间协作模式邀请好友

	shouq_share_url = "https://speed.gamecenter.qq.com/pushgame/v1/detail?appid=101891640&_wv=2164260896&_wwv=448&autodownload=1&autolaunch=1&autosubscribe=1",

	---外包审核人员名单
    outer_checker_uin = {

		  ad_list = ',1187519858,899993838,1120,1007,1122,1123,1126,3000,924587058,919332008,1025503668,936983964,333778370,1193044893,1127,1002,1006,1009,1012,1013,1584871257,1631655887,916443617,651000019,1709732035,1709875078,1709875591,1709874427,1709874413,1709874173,1709874122,1519173418,1709881573,1677012875,1709881584,1592790067,1709882552,1709882294,1709880793,1706392220,10006,1780536427,916435058,916440969,918228621,918243078,918920898,918929841,916427610,916572530,477757,923464540,930287110,926447940,926451860,930286026,940607581,930288528,930237783,930287742,923491552,930290782,926446853,930249757,930293128,926447019,1853198406,1029,1016,1893753388,1880550260,1229074145,1792225795,1854093272,2028144780,2028145222,2028145620,',

          list = ',1584871257,1193044893,1030890971,930190653,830756533,1025503668,842127314,915289568,915291355,915292099,915292750,915293729,915294505,916402129,916401912,916401451,916401971,916401966,916401428,916423193,916427610,916440969,916420115,916401290,916401802,916431825,916437764,916426582,916158521,916435058,916548909,916553384,916555486,916561556,916548859,916562432,916554440,916569252,916545302,916550058,916545176,916567987,916545193,916547025,916549200,916545827,916549392,916550635,916545142,916545936,916572530,916574912,916545719,916553099,917538663,916566790,918228621,918242370,918242726,918240873,918240868,918241047,918241612,918243839,918241278,918241946,918242498,918240016,918243078,918244232,918243673,918243081,918243224,918243595,918251534,918251700,918251172,836557926,54672794,551043713,918466268,918466275,918929757,918920898,918929841,916443617,918929419,1123,923432019,923448414,923461352,923472359,923464540,923467902,923485590,923378463,923491552,923495170,923475719,923494182,923483026,918893146,444039195,925160505,925152074,925151752,925150230,925148619,925149037,925150605,925152636,925149688,925149422,925149782,925149330,925149842,925155413,925830861,925830166,925827763,925828591,925830542,925826644,925827047,926448193,926452472,926447975,926447082,926451860,926447111,926447388,926447491,926447940,926447133,926446776,926447919,926446853,926447019,926452427,930287110,930286873,930286026,930287742,930276794,930233788,930285551,930288528,930290782,930287128,930222705,930258737,930294242,930249757,930288174,930230495,930236796,930286292,930232165,930289500,930237783,930236680,930237077,930289650,930243586,930292852,930232468,930219915,930232735,930229708,930238620,930293128,930298893,936991322,936982720,936985001,936983895,936982536,936982100,936982730,936983458,936981636,936983441,936993531,936991200,936982742,936982237,936988881,936982571,936982420,936984368,936982575,936981742,936994941,936998273,936990574,936990930,936158286,928587500,936996026,936992975,927441552,734676122,205154734,940589549,940595853,940598606,940601688,940604280,940607581,944098253,944100477,944098996,944101416,944103266,941359087,942352038,941048478,941066546,941364126,941339733,940911217,549418580,942423778,941273492,940648071,942632798,943935685,941043882,946761516,946767851,946767079,946759240,946761435,946760085,942429056,946772303,946770635,946761574,943903011,946760836,946762249,944102382,944103279,944101790,944101302,944099004,944096715,944098296,981861671,981861199,981860358,981861378,981861015,981864898,981860907,981861308,981861183,981865065,981862947,981860043,981860566,981863195,981862830,981862957,981978159,981977168,981979268,981977878,333778370,936983964,1359276003,1359268047,1359470401,1359461879,1359473282,1359262484,1359257950,1359252025,1359468406,1359242744,1359232735,1359225803,1124,1127,1002,1006,1009,1012,1013,956632807,1584871257,1631655887,1701,1031,651000019,1709732035,1709875078,1709875591,1709874427,1709874413,1709874173,1709874122,1519173418,1709881573,1677012875,1709881584,1592790067,1709882552,1709882294,1709880793,1706392220,10006,1780536427,1407098483,477757,1853198406,1029,1016,1893753388,1880550260,1229074145,1854093272,2028144780,2028145222,2028145620,',

    },


	---云服名单
    rent = {
        open   = { 

		creator_limit = 1,
		creator_level=1,
		version_min = "0.46.0",


super_uin_list=',1111,1002,1107,1116,1801,1802,1803,1804,3000,12345,6572072,35503670,44677194,47169354,49794529,54672794,55738089,60232966,60898120,61280110,66598105,69335698,70583267,71272345,75566813,80962046,90881363,93072165,100707850,125493789,127540287,129551957,133065093,138987457,166295839,171311346,173281052,173600454,178797511,184397935,186195449,201777924,213979447,214195151,216908010,224595419,228213882,237566000,239271549,240958547,248039716,251440940,252990833,253237739,263243638,276439174,285560538,294488241,295314707,296697502,317338346,324951505,326020153,332760640,339264983,344319088,356292446,357549297,365402739,373154296,380803544,381888541,388087004,402370046,405440466,408964201,411975677,418420014,427975596,428900496,432716548,439974161,457022162,496946777,500051571,507777290,508254243,517600728,518383104,524600235,525725754,526765756,527965353,528278703,531689399,542411358,542423725,551709947,553192419,554374284,560288281,560905969,562507218,562669549,571415917,573541505,573794616,580194546,584288354,588931754,597068322,602837258,606364252,606598718,608457905,610802565,615400577,640195899,644047817,645534127,652154453,653403259,658172681,659235078,661323033,664900771,666229742,667399021,671732235,680512752,684732917,688290450,688372224,691421251,692447834,693023302,697298200,712282459,714110350,716308168,724249619,737780848,754154576,755047331,757092014,762928261,766063353,766698162,767283301,767997200,768392967,777950913,779420140,780941129,782942469,787699922,791100670,791356920,794507831,797468815,806544685,811444717,811793259,812027975,814056758,816222140,816357195,818966586,831135954,836341955,837555421,839953136,842310084,845032829,845336164,845618245,847333569,850890035,852212106,853958464,855672110,856747050,857613456,857968988,862679145,863792469,865501345,869043264,872888961,873878745,882819242,883252159,889882922,906299789,909402482,914524635,916216533,916315743,917117335,920724683,923389801,928281485,931167460,935400906,936056268,937218065,937540467,939698935,945179438,945514393,952173832,958697524,959598508,963485684,574411704,307415187,856783182,758885450,598249497,849852287,622224508,114816170,267057242,669131572,228075118,215322259,526817466,184241644,324109595,128794341,99867258,598121392,915060672,367297452,486569776,778000906,545599509,243625490,264570429,202333416,853958464,667399021,779420140,845618245,276439174,831135954,418420014,920724683,248039716,75566813,766698162,332760640,295314707,836341955,41776014,42571455,65263553,65977552,199150126,290212462,314557278,459957378,479226302,524842851,571653126,618201891,697560128,771889855,809010051,812025861,915706427,633785487,747623337,136917629,104960968,119610772,715456824,331436040,66611238,427582094,177593944,758511498,852131015,232912220,173993884,431493235,510942121,639391650,785021318,918662695,630894161,839188502,811035620,909750492,720110007,485486207,786247118,397845431,771838300,75822519,910310801,132935433,663660224,666787577,387661930,67680733,533832753,283420494,211470481,474377906,429241393,619066660,101770418,828795060,397431619,536503691,55554497,591501105,721926497,70328763,86575127,376225167,541750253,760796390,382251873,795802005,416710603,168242161,484416277,919663366,95972638,728632573,34288208,636894672,773732580,78523613,763521179,972398699,55260522,674541093,93473272,416734441,240585109,774018088,738560376,170448313,738877475,270844675,793078109,964876642,1106,1118,1211281,232104594,330633856,398270106,400196753,402315353,404821023,441212959,473369394,506582077,577528825,642380660,645093560,758140391,782091413,791062307,831770145,860034610,872573526,897907663,899993838,973793431,106388253,631786517,540728142,965232583,41486676,796489600,1005,1160171,30236610,114092637,114523223,122400159,226184572,260235586,279456004,293834998,326025695,393704994,403294525,439789920,456108411,462945885,507859417,570827966,596687652,638100119,755088353,848122812,963824296,114092637,226184572,85596893,62639965,250129950,815254163,539531702,173859713,632256464,592346720,412960141,688796551,839276580,160669,576397023,300713978,938822897,512723585,771762254,763550151,482286988,38601394,783795750,572213658,750964047,27737849,838575453,575806287,932149363,725688300,829154406,304875059,773785241,458549275,656437094,592346720,548394797,921330011,571459177,561669769,541088495,824458313,122295913,158674416,67409011,862849897,655298894,557104797,442411478,660647597,713749691,504802466,841622661,567591106,103618128,516362975,776331747,29332319,655849304,534151930,210085545,492469161,749605088,320792885,863396974,295680577,237805940,333876212,462945885,48493740,646783199,598044503,555359556,919801040,572315237,678593452,124889340,296356614,701661750,691418777,750014765,450364414,622190606,77529257,868419449,576656857,832983106,255956500,828239583,671056589,658166042,690636971,939079684,412984770,889064632,784653475,580284371,307130255,245380467,266424380,78482499,221439658,813750803,477724022,651031162,124758032,848869432,108273715,767786176,654212519,209790407,823363026,536546341,902185548,607510039,630626253,783671206,783671206,878269470,736355762,729671644,686051304,729561914,988059992,105922073,459650017,326971147,109546904,128805212,686051304,822647524,464027261,944457372,754431237,641585625,963253043,963391757,987756187,989372456,991276283,991292910,991300565,991308698,991316152,1026010785,1063969583,', 

},     --入口可见


        buy    = { apiids="9999" },     --可以购买
        search = {},                    --可以在联机大厅搜索
		ignore_wid_bind = 1,	--是否忽略绑定的地图id
        send_activity_room = 0,        --是否推送活动赠送的房间

		buy_room_max = {
			[1] = 100,
			[2] = 100,
			[3] = 100,
			[4] = 100,
			[5] = 100,
			[6] = 100,
			upper = 100,  ---更高等级的开发者
			none = 100,    ---非开发者
		},
    },
	rider_unlock = {    --坐骑展示开关
        ['4838 '] = {     --，幻海星鳐
    		version_min = "1.62.0",
            version_max = "9.9.0"},	   
        ['4836 '] = {     --，雪镜冰宫
    		version_min = "1.61.0",
            version_max = "9.9.0"},	   
        ['4834 '] = {     --，甜灵南瓜兜风车
    		version_min = "1.60.0",
            version_max = "9.9.0"},	   
        ['4823 '] = {     --，浮光月华
    		version_min = "1.59.0",
            version_max = "9.9.0"},	   
        ['4810 '] = {     --，星芒小帚
    		version_min = "1.58.0",
            version_max = "9.9.0"},	   
        ['4808 '] = {     --，童趣蹦蹦杆
    		version_min = "1.56.0",
            version_max = "9.9.0"},	   
        ['4806 '] = {     --，幻光闪电兔
    		version_min = "1.55.0",
            version_max = "9.9.0"},	   
        ['4804 '] = {     --，庆典扭扭车
    		version_min = "1.54.0",
            version_max = "9.9.0"},	   
        ['4800 '] = {     --，麋鹿冲冲
    		version_min = "1.53.3",
            version_max = "9.9.0"},	
        ['4723 '] = {     --，麋鹿冲冲
    		version_min = "1.53.0",
            version_max = "9.9.0"},	
         ['4792 '] = {     --幻雪双响铃
    		version_min = "1.51.5",
            version_max = "9.9.0"},	
         ['4790 '] = {     --超能战狮
    		version_min = "1.51.0",
            version_max = "9.9.0"},	
          ['4784 '] = {     --水调歌头
    		version_min = "1.50.0",
            version_max = "9.9.0"},	
         ['4773 '] = {     --糖果屋
    		version_min = "1.49.0",
            version_max = "9.9.0"},	
         ['4771 '] = {     --栖梧天巡辇
    		version_min = "1.48.0",
            version_max = "9.9.0"},	
        ['4760 '] = {     --战争机器
    		version_min = "1.47.0",
            version_max = "9.9.0"},	
         ['4749 '] = {     --晶蝶幻盾盒
    		version_min = "1.46.0",
            version_max = "9.9.0"},	
        ['4745 '] = {     --牡丹芳华
    		version_min = "1.45.1",
            version_max = "9.9.0"},	
	    ['4743 '] = {     --乐游鸭观光车
    		version_min = "1.44.0",
		version_max = "9.9.0"},	
        ['4741 '] = {     --彩梦灵蚺
    		version_min = "1.44.0",
		version_max = "9.9.0"},
		['4723 '] = {     --圣诞
    		version_min = "1.93.0",
		version_max = "9.9.0"},
		['4721 '] = {     --天蝎
    		version_min = "1.42.30",
		version_max = "9.9.0"},
		['4719 '] = {     --逸韵飞鸢
    		version_min = "1.41.0",
		version_max = "9.9.0"},
		['4717 '] = {     --四驱坐骑
    		version_min = "1.40.10",
		version_max = "9.9.0"},
		['4715 '] = {     --煌泉坐骑
    		version_min = "1.40.0",
		version_max = "9.9.0",
        },
		['4713 '] = {     --购物车坐骑
    		version_min = "1.39.0",
		version_max = "9.9.0",
        },
		['4703 '] = {     --购物车坐骑
    		version_min = "1.36.0",
		version_max = "9.9.0",
        },
		['4701 '] = {     --步撵坐骑
    		version_min = "1.35.0",
		version_max = "9.9.0",
        },
		['4697 '] = {     --葫芦坐骑
    		version_min = "1.34.0",
		version_max = "9.9.0",
        },
		['4695 '] = {     --啼听
    		version_min = "1.34.0",
		version_max = "9.9.0",
        },
		['4689 '] = {     --战狼传说
    		version_min = "1.33.0",
		version_max = "9.9.0",
        }, 
		['4687 '] = {     --先行者
    		version_min = "1.33.0",
		version_max = "9.9.0",
        }, 
		['4685'] = {     --大块头
    		version_min = "1.33.0",
		version_max = "9.9.0",
        }, 
		['4681'] = {     --飞马
    		version_min = "1.33.0",
		version_max = "9.9.0",
        }, 
		['4677'] = {     --锦鲤
    		version_min = "1.33.0",
		version_max = "9.9.0",
        }, 
		['4671'] = {     --贝壳
    		version_min = "1.32.0",
		version_max = "9.9.0",
        }, 
		['4667'] = {     --秋千
    		version_min = "1.31.0",
		version_max = "9.9.0",
        }, 
		['4664'] = {     --音乐盒
    		version_min = "1.30.0",
		version_max = "9.9.0",
        }, 
		['4661'] = {     --核桃
    		version_min = "1.29.0",
		version_max = "9.9.0",
        }, 
		['4659'] = {     --天禄
    		version_min = "1.29.0",
		version_max = "9.9.0",
        },   
		['4655'] = {     --邂逅甜心
    		version_min = "1.28.0",
		version_max = "9.9.0",
		},
		['4653'] = {     --山川云海
    		version_min = "1.27.0",
		version_max = "9.9.0",
		},
		['4649'] = {     --粽叶筏
    		version_min = "1.26.0",
		version_max = "9.9.0",
		},
		['4647'] = {     --咕噜兽
    		version_min = "1.25.0",
		version_max = "9.9.0",
		},
		['4645'] = {     --庆典之书
    		version_min = "1.24.0",
		version_max = "9.9.0",
		},
		['4643'] = {     --变形车
    		version_min = "1.24.0",
		version_max = "9.9.0",
		},
		['4631'] = {     --妆盒
    		version_min = "1.23.0",
		version_max = "9.9.0",
		},
		['4635'] = {     --雪花
    		version_min = "1.23.0",
		version_max = "9.9.0",
		},
		['4627'] = {     --兔子
    		version_min = "1.23.0",
		version_max = "9.9.0",
		},
		['4527'] = {     --尼东洛洛
    		version_min = "1.20.10",
		version_max = "9.9.0",
		},
		['4524'] = {     --环海洛洛
    		version_min = "1.20.10",
		version_max = "9.9.0",
		},
		['4559'] = {     --帝皇驹
    		version_min = "1.20.10",
		version_max = "9.9.0",
		},
		['4623'] = {     --飞天猪
    		version_min = "1.20.5",
		version_max = "9.9.0",
		},
		['4617'] = {     --滑板
    		version_min = "1.19.0",
		version_max = "9.9.0",
		},
		['4613'] = {     --步撵坐骑
    		version_min = "1.19.0",
		version_max = "9.9.0",
		},
		['4609'] = {     --月饼
    		version_min = "1.18.0",
		version_max = "9.9.0",
		},
		['4605'] = {     --孔雀
    		version_min = "1.17.0",
		version_max = "9.9.0",
		},
		['4575'] = {     --海外坐骑
    		version_min = "9.9.0",
		version_max = "9.9.0",
		},

	},

    upload_map_auth_notice = { apiids_no="2,121,5,7,12,36,31" }, --上传地图提示实名制验证

    upload_cm_auth_notice = { apiids_no = '2,121,5,7,12,36,31' }, --上传资源工坊商品提示实名制验证

	download_cm_goods_count = { apiids_no = '9999' },--资源工坊下载商品次数限制开关

    res_shop_firstpage = { officialnum = 0},--资源工坊首页显示几个官方商品

	ad_trigger_tips_switch = { 
	
	super_uin_list = '1000,1154525,899993838,1003809027',
	apiids_no = '9999'
	
	}, --新版触发器广告弹窗开关（若关闭则使用旧版广告弹窗）

    ADBoxSwitch = {
		uin_list = '477666,6666,605665639,1080218912,430161702,136035308,58198642,6238955,1425213659,1874452372,244073994,593658991,965667731,1177476277,1854087536,952103528,521863506,1080201540',
    },
    -- 控制触发器的广告是否弹出确认弹框的白名单
	
	ad_trigger_tips_time = 15, 	--新版触发器广告弹窗停留时长（0永久显示，大于0进行倒计时）

    video_trigger_switch = {

    super_uin_list = '1026305855,1182271222,918296141,1002,1004,1234,1014',
    uin_list = '1000',
	apiids_no = '9999',    

	}, --触发器播放视频接口开关

     video_trigger_URL = {
        domains = {
            "mdownload.mini1.cn",
            "minioss.miniaixue.com",
            "minioss.mini1.cn",
            "prod%-env%-cloud%-resshop.mini1.cn",
            "video%-vod.mini1.cn",
        },
    url = 'https://vt1.doubanio.com/202201061717/34f04e31c7086ac606ef69f05ae88e5b/view/movie/M/402810881.mp4,https://player.alicdn.com/video/aliyunmedia.mp4,https://s3.amazonaws.com/senkorasic.com/test-media/video/caminandes-llamigos/caminandes_llamigos_720p.mp4,https://mnweb.mini1.cn/game/other/videos/HWah1bFHCK.mp4,https://mdownload.mini1.cn/latest/BXDT.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part01_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part02_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part03_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part04_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part05_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part06_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part07_20220119_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part08_20220127_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part09_20220127_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part10_20220127_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part11_20220127_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/huayuchengxing/part12_20220127_onekeybatch.mp4,https://kfz-static.mini1.cn/videos/video1.mp4,https://kfz-static.mini1.cn/videos/video2.mp4,https://kfz-static.mini1.cn/videos/video3.mp4,https://kfz-static.mini1.cn/videos/video4.mp4,https://mdownload.mini1.cn/latest/juexing1.mp4,https://mdownload.mini1.cn/latest/juexing2.mp4,http://ws-mdownload.mini1.cn/party/20220302174947.mp4,http://vt1.doubanio.com/202202221551/ab8f7e89482cbbf930e1fee48335447b/view/movie/M/402860512.mp4,http://mnweb.mini1.cn/game/other/videos/HWah1bFHCK.mp4,http://player.alicdn.com/video/aliyunmedia.mp4,http://ws-mdownload.mini1.cn/party/20220225165153.mp4,http://ws-mdownload.mini1.cn/party/20220302174947.mp4,http://ws-mdownload.mini1.cn/party/20220308155451.mp4,http://ws-mdownload.mini1.cn/party/20220310152107.mp4,http://ws-mdownload.mini1.cn/party/20220310161020.mp4,http://ws-mdownload.mini1.cn/party/20220310164934.mp4,http://ws-mdownload.mini1.cn/party/20220310181537.mp4,http://ws-mdownload.mini1.cn/party/20220311153151.mp4,https://mdownload.mini1.cn/latest/huacheng/zhounianqing.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_001.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_002.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_003.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_004.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_005.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_006.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_007.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_008.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_009.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_010.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_011.mp4,https://mdownload.mini1.cn/latest/huacheng/1/H1_012.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_001.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_002.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_003.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_004.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_005.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_006.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_007.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_008.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_009.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_010.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_011.mp4,https://mdownload.mini1.cn/latest/huacheng/2/H2_012.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_001.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_002.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_003.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_004.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_005.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_006.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_007.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_008.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_009.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_010.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_011.mp4,https://mdownload.mini1.cn/latest/huacheng/3/H3_012.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_001.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_002.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_003.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_004.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_005.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_006.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_007.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_008.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_009.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_010.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_011.mp4,https://mdownload.mini1.cn/latest/huacheng/4/H4_012.mp4,http://ws-mdownload.mini1.cn/party/20220316175056.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_001.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_002.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_003.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_004.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_005.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_006.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_007.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_008.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_009.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_010.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_011.mp4,http://mdownload.mini1.cn/latest/huacheng/1/H1_012.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_001.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_002.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_003.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_004.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_005.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_006.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_007.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_008.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_009.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_010.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_011.mp4,http://mdownload.mini1.cn/latest/huacheng/2/H2_012.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_001.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_002.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_003.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_004.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_005.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_006.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_007.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_008.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_009.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_010.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_011.mp4,http://mdownload.mini1.cn/latest/huacheng/3/H3_012.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_001.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_002.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_003.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_004.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_005.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_006.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_007.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_008.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_009.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_010.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_011.mp4,http://mdownload.mini1.cn/latest/huacheng/4/H4_012.mp4,http://mdownload.mini1.cn/latest/juexing1.mp4,http://mdownload.mini1.cn/latest/juexing2.mp4,http://mdownload.mini1.cn/latest/huacheng/zhounianqing.mp4,http://mdownload.mini1.cn/latest/juexing1.mp4，http://mdownload.mini1.cn/latest/juexing2.mp4，http://mdownload.mini1.cn/latest/huacheng/zhounianqing.mp4,http://mdownload.mini1.cn/latest/huacheng/juexing.mp4,http://mdownload.mini1.cn/latest/huacheng/0323juexing.mp4,http://mdownload.mini1.cn/latest/huacheng/0323zhounianqing.mp4,http://mdownload.mini1.cn/latest/huacheng/5g.mp4,https://kfz-static.mini1.cn/videos/6th-anniversary/1-6th-anniversary.mp4,https://kfz-static.mini1.cn/videos/6th-anniversary/2-%E5%B0%8F%E5%AE%9D-%E6%89%93%E4%B8%8D%E8%B4%A5%E7%9A%84%E5%B0%8F%E5%BC%BA.mp4,https://kfz-static.mini1.cn/videos/6th-anniversary/3-%E5%85%AC%E7%8C%AB%E5%92%AA-%E7%9B%B8%E9%81%87%E7%9B%B8%E7%9F%A5.mp4,https://kfz-static.mini1.cn/videos/6th-anniversary/4-%E8%BF%B7%E4%BD%A0%E4%B8%96%E7%95%8C%20%E5%94%90%E8%AF%97%E5%AE%8B%E8%AF%8D%E5%A4%A7%E8%B5%9B_batch.mp4,http://mdownload.mini1.cn/latest/huacheng/5G.mp4,http://mdownload.mini1.cn/latest/huacheng/hangtian.mp4,https://kfz-static.mini1.cn/videos/%E8%A7%89%E9%86%92%E9%A2%84%E5%91%8A%E7%89%87/1%E8%A7%89%E9%86%92%E9%A2%84%E5%91%8A%E7%89%871.mp4,https://kfz-static.mini1.cn/videos/%E8%A7%89%E9%86%92%E9%A2%84%E5%91%8A%E7%89%87/1%E8%A7%89%E9%86%92%E9%A2%84%E5%91%8A%E7%89%872.mp4,https://kfz-static.mini1.cn/videos/other/1%E5%92%AA%E5%92%95%E5%90%88%E4%BD%9C%E7%8E%A9%E6%B3%95%E5%AE%A3%E4%BC%A0%E8%A7%86%E9%A2%91~1.mp4,https://kfz-static.mini1.cn/videos/other/5%E6%90%9E%E7%AC%91%E7%89%87%E6%AE%B5~1.mp4,https://kfz-static.mini1.cn/videos/awakenTrailer/1.mp4,https://kfz-static.mini1.cn/videos/awakenTrailer/2.mp4,https://kfz-static.mini1.cn/videos/other/migu_collaborator.mp4,https://kfz-static.mini1.cn/videos/other/funny.mp4,http://kfz-static.mini1.cn/videos/awakenTrailer/1.mp4,http://kfz-static.mini1.cn/videos/awakenTrailer/2.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part02_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part03_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part04_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part05_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part06_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part07_20220119_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part08_20220127_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part09_20220127_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part10_20220127_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part11_20220127_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/huayuchengxing/part12_20220127_onekeybatch.mp4,http://kfz-static.mini1.cn/videos/video1.mp4,http://kfz-static.mini1.cn/videos/other/migu_collaborator.mp4,http://kfz-static.mini1.cn/videos/video2.mp4,http://kfz-static.mini1.cn/videos/video3.mp4,http://kfz-static.mini1.cn/videos/video4.mp4,http://kfz-static.mini1.cn/videos/other/funny.mp4,http://kfz-static.mini1.cn/videos/teaching/Baby_building.mp4,http://kfz-static.mini1.cn/videos/teaching/Baby_trigger.mp4,http://kfz-static.mini1.cn/videos/anchor/banxian1.mp4,http://kfz-static.mini1.cn/videos/anchor/banxian2.mp4,http://kfz-static.mini1.cn/videos/anchor/banxian3.mp4,http://kfz-static.mini1.cn/videos/anchor/banxian4.mp4,http://kfz-static.mini1.cn/videos/anchor/banxian5.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye1.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye2.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye3.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye4.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye5.mp4,http://kfz-static.mini1.cn/videos/anchor/heiye6.mp4,http://kfz-static.mini1.cn/videos/anchor/juanjuan1.mp4,http://kfz-static.mini1.cn/videos/anchor/juanjuan2.mp4,http://kfz-static.mini1.cn/videos/anchor/juanjuan3.mp4,http://kfz-static.mini1.cn/videos/anchor/juanjuan4.mp4,http://kfz-static.mini1.cn/videos/anchor/juanjuan5.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer1.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer2.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer3.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer4.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer5.mp4,http://kfz-static.mini1.cn/videos/anchor/maoer6.mp4,http://kfz-static.mini1.cn/videos/anchor/mitang1.mp4,http://kfz-static.mini1.cn/videos/anchor/mitang2.mp4,http://kfz-static.mini1.cn/videos/anchor/mitang3.mp4,http://kfz-static.mini1.cn/videos/anchor/mitang4.mp4,http://kfz-static.mini1.cn/videos/anchor/mitang5.mp4,http://kfz-static.mini1.cn/videos/anchor/yangzhi1.mp4,http://kfz-static.mini1.cn/videos/anchor/yangzhi2.mp4,http://kfz-static.mini1.cn/videos/anchor/yangzhi3.mp4,http://kfz-static.mini1.cn/videos/anchor/yangzhi4.mp4,http://kfz-static.mini1.cn/videos/anchor/yangzhi5.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin/UI.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin/chufaqi.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin/weisou.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin02/dixing.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin02/fangkuaifuzhi.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin02/lanntu.mp4,http://kfz-static.mini1.cn/videos/jiaoxueshipin02/zidingyishijiao.mp4,http://mdownload.mini1.cn/latest/huacheng/fabuhui.mp4,http://mdownload.mini1.cn/latest/huacheng/juexingceshi1.mp4,http://mdownload.mini1.cn/latest/huacheng/dianyingfabuhuidiyiban.mp4,http://mdownload.mini1.cn/latest/huacheng/dianyingfabuhuidierban.mp4,http://mdownload.mini1.cn/latest/huacheng/dyfbhaaa.mp4,http://mdownload.mini1.cn/latest/huacheng/DYFBHCCC.mp4,http://mdownload.mini1.cn/latest/huacheng/DYa.mp4,http://mdownload.mini1.cn/latest/huacheng/DYb.mp4,http://mdownload.mini1.cn/latest/huacheng/DYc.mp4,http://mdownload.mini1.cn/latest/huacheng/DYc.mp4,http://mdownload.mini1.cn/latest/huacheng/DYd.mp4,http://mdownload.mini1.cn/latest/huacheng/DYe.mp4,http://mdownload.mini1.cn/latest/huacheng/DYS.mp4,http://mdownload.mini1.cn/latest/huacheng/DYZ.mp4,https://minioss.miniaixue.com/videos/720p/e38c8093e916842540de405466587238.mp4,http://mdownload.mini1.cn/latest/huacheng/飞书20230227-175217.mp4,http://mdownload.mini1.cn/latest/huacheng/20230526-143215.mp4,http://mdownload.mini1.cn/latest/huacheng/shengri1.mp4',
    apiids_no = '9999',
    version_min = '1.1.0',

	}, --显示板播放视频接口白名单链接
    
	message_trigger = {
		creator_level = 1,
		super_uin_list = '1026305855,1192980047,1466926862',
		--apiids = '9999',
    }, -- 触发器云服广播白名单

    trigger_skin= {
        creator_level = 1,
		--apiids = '9999',
		super_uin_list = '1026305855,1182271222',
    }, -- 触发器设置指定玩家的外观

trigger_api_SkinTrialShop = {
		uin_list = '605665639,477666,6666,1882913268,1776713966,596687652,1023,2027255572,744747135'
    },--触发器API白名单开（皮肤试用商店的两个接口）同时控制3.0中打开皮肤、坐骑购买接口

trigger_api_MapTagTransfer = {
		uin_list = '477666,1466926862,477706,1118247136,1369657518,1271257006,1791409129,1791344191,1791343843,779878329,1792364258,1851908957,1226732651,1851586459,1851909905,1865495485,305567098,1797216177,581558,1986182066,1853053915,535477328,163178948,885240318,1851007623,1851971495,1969826685,1909924809,1791590407,1243434255,139705252,1023,1839425904,873331227,148305615,90743774,1046',
    },--触发器API白名单开（控制地图+标签传送白名单）


trigger_api_SendGiftsToFriends = {
		uin_list = '605665639,477666,6666,1882913268,1182271222,1023',		
		--apiids_no = "9999", 
    },--触发器API白名单开（控制赠送好友礼物白名单）
trigger_api_MiraclesEventsPage = {
		uin_list = '1111,605665639,477666,6666,1882913268,1182271222,1780530861,1271257006,1316409178,965667731,149314886,1854087536,4444444,430161702,699545923,779878329,864141360,1234,1552821451,1287432977,1994544401,1794891644,1234,1986182066,1854093272,1023',
    },--触发器API白名单开（打开奇迹大厅活动白名单）

		trigger_api_UploadActData = {
		uin_list = '1023,6666,763202085,1023,5574778698,328540644,605665639,1046',
		--apiids_no = "9999", 
    },--触发器API白名单开（控制活动数据上传接口白名单）

		trigger_api_ReportOfficeActivateData = {
		uin_list = '1023,6666,763202085,1023,5574778698,328540644,605665639,1046,1889141555',
		--apiids_no = "9999", 
    },--触发器API白名单开（控制活动数据上传新接口白名单new）


trigger_map_broadcast_id = {
		broadcast_list = 'm176093101917812,m176120943837666,m176069532014658,m176120745064570,m176093039340565,m176120841030633',
        region_list = "11,12,13,14,15,16"
    },--触发器广播id和区域id（打开奶龙集卡活动白名单）

triggerUIEventFilterSwitch = {
		--apiids_no = "9999",  --开启所有
		uin_list = '477666',
    },
--【废弃】控制触发器中UI按钮点击和动画播放事件是否过滤

triggerUIEventFilterSwitchV2 = {
		apiids_no = "9999",  --开启所有
		--uin_list = '477666',
    },
--控制触发器中UI按钮点击和动画播放事件是否过滤


LuaApi3_InternalApi = {
		uin_list = '1987055850,6666,477666,1854087536,605665639,1124283157,4444444,2015009454,953123588,2027255572,1023,328540644,57916222,1904246602,557477698,1854025791',
		--apiids_no = "9999",
    },--3.0lua内部API白名单开
trigger_api3_MapTagTransfer = {
		uin_list = '6666,477666,605665639,1987055850,1851971495,1466926862,477706,1118247136,1791590407,1243434255,139705252,1023,964876642,264161587,382530487,1427174478,1438221230,1440567021,1839425904,873331227,148305615,90743774,1046,304843,1316409178',
    },--触发器API白名单开（控制地图+标签传送白名单）
LuaApi3_Item_GetGunBaseDesc = {
		uin_list = '1987055850,6666,477666,1993602385,1854087536,1466926862,477706,1023',
		--apiids_no = "9999",
    },--3.0lua获取枪描述白名单开
LuaApi3_Player_SetCameraShake = {
		uin_list = '1987055850,6666,477666,1854087536,605665639,1124283157,4444444,2015009454,953123588,1023',
		--apiids_no = "9999",
    },--3.0控制镜头摇晃接口白名单开

LuaApi3_Player_OpenShopSkinBuyDialog = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222,744747135',
		--apiids_no = "9999",
    },--3.0控制获取玩家皮肤购买
LuaApi3_Player_GetSkinlist = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222,744747135',
		--apiids_no = "9999",
    },--3.0控制获取玩家皮肤列表

LuaApi3_CustomUI_SetSysSettingBtnVisible = {
        uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
                --apiids_no = "9999",
    },--3.0控制玩家能否设置系统设置按钮可见性
LuaApi3_CustomUI_GetElementAttrValue = {
        --uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
                apiids_no = "9999",
    },--3.0控制获取元件属性白名单
LuaApi3_CustomUI_GetUIViewAttrValue = {
         --uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
               apiids_no = "9999",
    },--3.0控制获取界面属性白名单


LuaApi3_World_AddGameTimes = {
		--uin_list = '1987055850,6666,477666,1854087536,605665639,1124283157,4444444,2015009454,953123588,1023',
		apiids_no = "9999",
    },--3.0控制增加时间接口

LuaApi3_Player_DelMapShopBackOrder = {
    --uin_list = '477666,1000077763,734677002,1000093541,605665639,1000041207,1000041660,1000051122,1271257006,1865495485,6666,1000009217,1000095898,605665639',
    apiids_no = "9999",
},--3.0控制处理商城订单补发货功能

LuaApi3_Player_GetPersonInfo = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222,1023',
		--apiids_no = "9999",
    },--3.0获取玩家个人信息
LuaApi3_Player_GetFriendList = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--apiids_no = "9999",
    },--3.0获取好友列表
LuaApi3_Player_OpenMiniShopPage = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--apiids_no = "9999",
    },--3.0打开商店指定页面
LuaApi3_Player_OpenMiniShopItemPage = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--apiids_no = "9999",
    },--3.0打开商店指定物品
LuaApi3_Player_OpenMiniShopWarehousePage = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--apiids_no = "9999",
    },--3.0打开商店仓库
LuaApi3_Player_GetHorseRealID = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--apiids_no = "9999",
    },--3.0获取坐骑
LuaApi3_Item_CreateBindItemInBackpack = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--piids_no = "9999",
    },--3.0创建绑定道具至玩家背包
LuaApi3_Player_GetBlockAtlasInfo = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--piids_no = "9999",
    },--3.0跳转方块图鉴
LuaApi3_Player_GetSkinSeatInfos = {
		uin_list = '477666,605665639,6666,605665639,2027255572,1182271222',
		--piids_no = "9999",
    },--卢瑶的接口
Component_ShowRange= {
                    uin_list = '477666,1000077763,734677002,1182271222',
                    --apiids_no = "9999",
        },--3.0控制组件显示隐藏的白名单
LuaApi3_debugtimelog= {
		--uin_list = '1987055850,6666,477666,1854087536,605665639,1124283157,4444444,2015009454,953123588,2027255572,1023,328540644,57916222,1904246602,557477698,1854025791,744747135,994332456'
		piids_no = "9999",
    },--3.0控制耗时日志开关是否显示
MapLuaApi_Actor_ChangeCustomModel = {
                Map_list = '17451057789287,17446762821991,7877298561508,92750563504255,19091665108048,92823577948287'
    },--修改外观接口白名单，配置内地图可绕过商业化检测，设置所有外观
LuaApi3_World_SetChunkRectAlwaysLoaded= {
		uin_list = '605665639,1234,1909924809',
		--piids_no = "9999",
    },--地图区块常驻锁定接口

LuaApi3_Player_MarkPerspectiveOutline = {
		uin_list = '477666',
		--piids_no = "9999",
    },--3.0透视玩家开关


ModpackCloudValueSwitch= {
		uin_list = '1987055850,6666,477666,1854087536,605665639,1124283157,4444444,2015009454,953123588,2027255572,1023,328540644,57916222,1904246602,557477698,1854025791,1683057638,744747135',
		--piids_no = "9999",
    },--3.0控制玩家云变量是否显示整合包云变量

Gamerule_FollowFriendsMoving = {
		uin_list = '605665639,477666,6666,1882913268,1182271222,1226370545,1553212898,1111',
    },--玩法设置白名单开（控制是否显示跟随好友移动的开关）
Gamerule_CloudComponent = {
		apiids_no = "9999",  --开启所有
		--uin_list = '1000008852  ,1000074698,1000077763,734677002,1000093541,605665639,1000041207,1000041660,1000051122,1271257006,1000045088',
    },--世界的云服组件在选择器中白名单权限（白名单内才会显示）


        UGC_CharacterMovementOptimize = {
    all_open = 0, -- 1：全量开启；0：按白名单开启
    Map_list = '78603422870450,80264348828882,7422032028132,69363722308066,69307887733218,10992900016611,78069743872866,1597991995699,2277662017447,44788068277574,62827672686511', -- 地图 ID，逗号分隔

    -- Map_tag_list = '4',
    --地图子分类TAG  1= 推荐作品, 2=冒险, 3=创造, 4=对战, 5=电路, 6=解密, 7=跑酷, 8=其它 9=录像
      
}, -- 新角色移动算法白名单

wall_touch_jump_grace_duration = 0.1, --蹭墙跳跃宽限时间 [0, 0.5]

 triggerADSwitch={apiids_no = '9999'},   
--触发器广告开关
   triggerStoreSwitch = {apiids_no = '9999'},
--触发器商店开关
   triggerGoodsSwitch = {apiids_no = '9999'},
--触发器商品开关
   npcShopSwitch={ 
      creator_level = 0},
--生物商店广告按钮开关
   npcShopShowSwitch= {},
--生物商店广告开关
    UI_edit_switch = {

    	super_uin_list = '1000', --uin列表
    	version_min = '1.2.0', --最低版本号
    	apiids_no = '9999', --全渠道打开
    	open = 1, --开关，0为关闭，1为打开

},   --UI编辑开关
   Picture_Library_switch = {

     super_uin_list = '1000', --uin列表
    	version_min = '1.2.0', --最低版本号
		creator_level = 1,
    	--apiids = '9999', --内网渠道打开
    	open = 1, --开关，0为关闭，1为打开

},   --自定义图片库


    resource_Picture_Upload = {
        upload_num = 4000,
        upload_size = 6291456000,
		upload_size_single = 3145728, -- 默认限制3 * 1024 * 1024
        super_uin_list = '1026305855,1682140943,1000029517,17777,845164719,1234,1004,731528656,864141360,141910436,1271257006,1769944901,730134196,864185050,864150166,775033736,779878329,779878191,792399802,1479101377,1728890257,1788236982,139705252,1792364258,730134196,900339071,551762897,1785373503,1925187095,1968933443,1046', -- 白名单
        superuin_upload_num = 3000,
        superuin_upload_size = 6291456000,
		superuin_upload_size_single =3145728, -- VIP默认限制3 * 1024 * 1024
    }, ---图片上传限制白名单

   Dev_wiki_link = {

	jichushezhiWiki = "https://dev-wiki.mini1.cn/cyclopdeia?wikiMenuId=1857&wikiId=1304&from=10&portrait=1",
	TriWiki = "https://dev-wiki.mini1.cn/courses/1154?from=10&portrait=1",
	LuaWiki = "https://dev-wiki.mini1.cn/courses/1156?from=10&portrait=1",			
    chajiankuWiki = "https://dev-wiki.mini1.cn/cyclopdeia?wikiMenuId=1857&wikiId=1305&from=10&portrait=1",
	kaifazhedaojuWiki = "https://dev-wiki.mini1.cn/cyclopdeia?wikiMenuId=1&from=10&portrait=1",
},   --开发者学院链接

   Custom_Midi_Switch = {

     super_uin_list = '1447313758,1402057358,1402174841,202207812,918296141,523822201,663029416,228348274,673938990', --uin列表
	 --uin_list = '1000003360,205086491,734676328,734675022,17777,1000045152,734674692,1000007807,734676608,1000041285,734578482,1000041255,918296141,523822201,228348274,1769944901,673938990',
	--version_min = '1.2.0', --最低版本号
	--creator_level = 3,--3级及以上开发者开放
	--open=1,--开关，0为关闭，1为打开
    apiids_no = '9999',--全量


},   --自定义midi上传功能

 Custom_Midi_Entry_Switch = {

     super_uin_list = '1447313758,1402057358,1402174841,663029416,477666', --uin列表
	 --uin_list = '1000003360,205086491,734676328,734675022,17777,1000045152,734674692,1000007807,734676608,1000041285,734578482,1000041255,918296141,523822201,1682140943,1611128847,1788236982,673938990,477666,1619976496',
    apiids_no = '9999',--全量


},   --自定义midi入口
     Custom_Audio_Switch = {
      super_uin_list = '1000,1026305855,845164719,856757223,1275696650,1154525,1436447631,1126,1005,1407025667,1402057358,1402174841,1454126655,1014,1002,1479100382,1479100411,1479101306,1479101337,1479101351,1479101367,1479101377,1479101395,1479101420,1479101431,1479101454,1479101465,1479101470,1479101484,1479101494,1479101508,1479101522,1479101534,1479101543,1479101578,1479101592,1479101620,1479101636,1479101643,1479101673,1479101683,1479101694,1479101723,1479101733,1479101745,1479101763,1479101784,1479101795,1479101808,1479101825,1479101853,1479101891,1479101897,1479101910,1479101928,1479101938,1479101950,1479101961,1479102028,1479102228,754443663,1234,1621151012,484335529,198158240,1682140943,1611128847,1107,1788236982,1788336358,1136400041,228348274,1788169600,1627446933,1775132372,1245882463,1800635767,1271257006,1182271377,85811892,1118247136,1024759701,1226732651,1807241619,2373181,73923894,1970280,1316409178,145068730,1205138057,1265866377,1795514620,1026929435,1521917796,610088,1183107198,1792364258,1682102936,414220953,1201977464,965667731,1265762444,73923894,1287432977,673938990,1803372391,264161587,1836001148,414220953,1795008686,1444361941,1744101987,1074669093,79245228,1427174478,394877902,1226709522,557477698,1802087552,15477421,123333474,477666,403499,1282897788,1758659089,596687652,1177476277,558426242,1617121251,1820387040,1778979600,521863506,1845506420,1331345338,1609805886,1835260711,1795514620,2370711,1845141448,2362178,1842747731,1479101522,1844206526,521863506,328540644,557104797,1182309432,1457315482,1192547675,1724636302,139705252,1472861860,612700,40619945,1851503166,961368692,1846044332,612700,1791088124,962931025,1545438572,900339071,477666,1619976496,308836469,443170125,944972520,347468416,1831538901,1791343843,1791344191,1791409129,1542784412,1778596867,4444444,1846044332,994332456,1021469239,611407,1831542723,118818238,234184734,1497270628,709893003,1852672027,112978022,734178523,550979103,528278703,84351529,70443711,699578575,1729984945,1795514620,1530544262,953123588,1702480054,65593443,1682102936,727668155,1839582668,653834330,105553218,1179614647,129026649,129026649,1706764897,596687652,139705252,122400159,586737502,193866135,545713610,832208653,353215822,1853237999,57916222,1849316695,1853377458,1837258994,1539217419,1552821451,1599080156,93563615,1778663356,2222,47757,782091413,1844119287,1226771348,1865495485,1487480545,919332008,1402057358,1776001,551863899,1200090040,1851839866,1620346266,1904772181,1998521327', --uin列表
      --uin_list = '1000',
      --apiids = '999',
      version_min = "1.33.0",
      creator_limit = 1,
      
},   --自定义音频开关

     Disable_TriggerID = {

          ID =  '477666,1030021,1030022,3160001,3160002,3160003', --Item列表
          
          apiids = '110',

}, --触发器屏蔽广告开关

    triggerItemOpenDevStore = {

        -- super_uin_list = '', --uin列表
        -- uin_list = '1000029517,1000009217,1000,734674922,734675745,1000036699,1026010785',
        apiids = '999',

    }, -- UI开发者商店

   music_trigger_switch = {

     super_uin_list = '1026305855,1426714052,1402174841,1102,1402057358,1428557907,1416678989,1428736065,1362094748,15477421,900339071,1345319556,1006,607470791,942837368,607470791,276869238,1159250919,343011226,744747135,40619945,1402057358,1402174841,1024759701,40619945,471132331,223830089,308836469,917824725,5269274,1126,484335529,1234,1611128847',
     --uin_list = '1000,623046845',
	 apiids_no = '9999', --全开
     --creator_level = 3,    

	}, --触发器音乐库接口开关

    showUGCSwitcher = {

	apiids_no = '9999', --全渠道开

    }, -- 工具升级进入地图后切换按钮开关

      showUGCSelector = {

	apiids_no = '9999', --全渠道开


    }, -- 工具升级创建地图时选择新老模式界面开关

   iqiyi_event_switch = {

     super_uin_list = '1026305855,1182271222,1364351270,845164719,1438196254,1004',
     uin_list = '1000',
	 apiids = '999', --仅开999渠道 

	}, --爱奇艺触发器事件开关

   display_board_switch = {

     super_uin_list = '1026305855,1182271222,1364351270,845164719,1118480303,1154525,1436447631,1431202369,1438196254,1004,1126,1002,1245882463,1182271222,1003809027',1226771348,1451154369,1103,808342345,1002,842180093,879491781,158087577,874216562,302015213,149314886,1271888865,418062998,1078551,77000031,328540644,308836469,602649352,681525566,405195631,391254142,77843989,355196595,307834875,396857727,1211281,260235586,57784194,271830299,883688373,835912772,19375663,214090550,355472368,174493726,54473067,936441247,86970724,145068730,257093154,133213732,673791076,139072032,40095300,139705252,2576116,223810260,414220953,274496134,393262271,304843,276869238,731528656,40619945,864141360,493508306,1080732679,5269274,958497472,784363540,83873221,958497351,1080736527,92375007,57916222,66173425,
     --uin_list = '1000',
	apiids_no = '9999', --全开
     --creator_level = 3,

	}, --显示板功能开关

   display_board_video = {

     super_uin_list = '1002,1014,1015,6666,477666,959099,6104945,20383340,20383340,25807460,29568648,32488847,35322237,37291030,43461242,45017821,47713237,57567738,58578725,59777363,59905520,59905520,63535272,74949569,77155400,80664526,85579079,91804304,91804304,92881064,97517457,99773755,102242153,105359766,107005323,107005323,112387545,116373151,117533436,126461743,128192450,129026649,142325768,142325768,147773802,149138542,150574027,158087577,159745896,159745896,164682138,165395432,171102431,173201147,173241508,177967351,187640121,192213214,192213214,202333416,204684514,206757274,206757274,215883435,221620178,223688979,223704615,228348274,229143479,232355292,232355292,233881356,240769705,243151632,243151632,244820622,248757469,248757469,248930937,255082686,259787114,266655055,271912536,271912536,281950408,286116069,291276366,297590453,297590453,299523398,299523398,301393263,305057650,305057650,305057650,309146579,313664133,315666836,326278632,330721872,332639046,338518090,345982817,355472368,358063232,358976269,381177693,390154143,393564738,394486362,400415944,400415944,406737606,412680726,418062998,418062998,418182289,420628889,421016994,424318036,424318036,424318036,424389317,427211166,432067729,432067729,436474073,439422755,441212959,444618926,453097693,453097693,453169855,454214721,454214721,455639034,459614361,473369394,479018444,495737101,495737101,510842292,514293775,528278703,530155404,534861847,535477328,535741474,537119561,541415412,541905928,542873534,546082567,549204149,551762897,551762897,552568816,552568816,556436268,556436268,560865489,562165526,562165526,562165526,562968816,563056070,575231423,578463434,586737502,589855404,590769418,591883110,591898201,595558286,595558286,595565932,595565932,596849585,605619166,605619166,607613134,609691177,612991752,619599649,619599649,629095734,629214450,629214450,631317678,633219760,636968783,638544421,638729276,650230159,650705830,651126334,651129131,654478487,670279181,674613937,675394223,677857127,684032471,684032471,684032471,686375703,686375703,686718124,688353724,688353724,688353724,688965693,691843119,692271838,697815536,703438001,705839403,707063601,711301067,716347921,720070963,728616681,730566566,730638485,730638485,731854074,732833093,732833093,734588406,735584710,735584710,741324276,746968302,751626692,752475941,752475941,752475941,756618497,760493418,765856741,767875243,771895002,772804145,780454580,780878097,781830994,781830994,782273708,788204652,794507831,795863964,797962316,801237843,808342345,809522266,809827277,814341821,814842432,816620656,817169805,817169805,817169805,819554311,821104346,822484433,824137482,827875129,829714845,831223144,831223144,832551053,832551053,834339101,837275031,837287937,838687384,839587321,841077649,842969738,844596636,844596636,845164719,845480824,845496602,851810019,857580311,857580311,857580311,857875434,857891620,858383642,863792469,863792469,864937431,869110526,869460420,869460420,869971446,869971446,871710241,873863547,874216562,879491781,881974868,883427090,885723484,887400048,900478989,902179223,905183416,906966827,910100412,910957968,913912348,918173432,918580760,919643468,919643468,935280249,937973953,938159074,944317198,947217443,947922482,951940636,958277815,958277815,959043200,959043200,959313066,962023978,962023978,962822408,964534923,964534923,970265413,974398587,975274214,978087654,988873139,995996349,999489298,1003809027,1007682270,1009666984,1012391753,1017212163,1022387026,1022387026,1031067932,1036484337,1036903700,1036903700,1037040857,1048439158,1050291973,1050291973,1051045722,1054909812,1057591485,1059501871,1060001772,1061087463,1067451695,1067451695,1071447900,1078781076,1079376904,1081073785,1083819027,1087280197,1090417378,1091330168,1091821478,1096335193,1098765560,1100495609,1101083838,1101083838,1106980573,1106980573,1106980573,1107181555,1112540074,1115115032,1125738654,1126636805,1129416913,1132208938,1132208938,1132208938,1132397000,1134764815,1134764815,1136400041,1136859828,1142258564,1156847406,1156847406,1159522917,1159522917,1160898646,1161543363,1161543363,1172273229,1172399152,1177778414,1179614647,1188070765,1188623702,1199772440,1205256815,1207211151,1207557216,1216817743,1218265687,1225690007,1226771348,1234366846,1235600277,1235600277,1237883166,1242655937,1267069449,1268237971,1276324818,1276324818,1276650033,1277735174,1279784648,1286084597,1289990922,1289990922,1290408194,1290933193,1291304188,1299836929,1299942547,1299942547,1299942547,1300820007,1305325425,1305325425,1315025467,1316723084,1317497094,1318693731,1319334362,1319334362,1326290048,1333065979,1364351270,1378740335,1379133875,1385833881,1397242786,1399622335,1400938688,1400938688,1401390366,1401952782,1402999912,1405386940,1413638747,1416649257,1420581083,1430295022,1430295022,1431467096,1431596088,1431771832,1432235730,1433320191,1436447631,1441508931,1441508931,1443481435,1443498058,1444510264,1444510264,1447214121,1449319367,1451154369,1451154369,1454110161,1454126655,1454173331,1455775133,1457403953,1457662956,1457942900,1463379270,1464446614,1468069910,1468069910,1468586850,1469276393,1470621410,1470621410,1476962245,1476962245,1477731404,1478638291,1478783429,1490355449,1491932056,1496567390,1496567390,1500415862,1502083370,1502083370,1513898976,1514140859,1514140859,1514419674,1526353342,1530287216,1530423300,1537206872,1537206872,1537206872,1537679387,1542339099,1544419859,1547451002,1547481905,1547481905,1549120438,1552553909,1552553909,1554037731,1557238340,1565573778,1565573778,1565730392,1569314803,1571275422,1572775149,1575756567,1575840387,1578187545,1579307600,1579728399,1585111324,1585111324,1586050768,1593087628,1594155737,1596830721,1597754575,1602462225,1603616308,1603616308,1603730007,1604216202,1604447769,1604732831,1604732930,1604735797,1604742876,1606580576,1610403330,1616156805,1616996663,1618080471,1621151012,1632498728,1639379964,1641448846,1642040078,1653565994,1653622155,1653649889,1654349627,1657712110,1820804745,2373166489,2053472,1795514620,1182271222,1200090040,1792222630,1854025791,2003301611',
     --uin_list = '1000',
	 creator_level = 3,
	 apiids = '9999', --仅开999渠道     

	}, --显示板视频选项开关

   display_board_UI = {

     super_uin_list = '1026305855,1182271222,1364351270,845164719,1154525,1436447631,1226771348,1451154369,1103,808342345,1002,842180093,879491781,158087577,874216562,302015213,149314886,1271888865,418062998,1078551,77000031,328540644,308836469,602649352,681525566,405195631,391254142,77843989,355196595,307834875,396857727,1211281,260235586,57784194,271830299,883688373,835912772,19375663,214090550,355472368,174493726,54473067,936441247,86970724,145068730,257093154,133213732,673791076,139072032,40095300,139705252,2576116,223810260,414220953,274496134,393262271,304843,276869238,731528656,40619945,864141360,493508306,1080732679,5269274,958497472,784363540,83873221,958497351,1080736527,92375007,57916222,66173425,1136400041',
     uin_list = '1000',
	 apiids = '999', --仅开999渠道   

	}, --显示板UI选项开关

   display_board_iqiyi = {

     super_uin_list = '1026305855,1182271222,1364351270,845164719,1154525,1436447631',
     uin_list = '1000',
	 apiids = '999', --仅开999渠道   

	}, --显示板爱奇艺选项开关

   display_board_sound = {

     super_uin_list = '1026305855,1182271222,1014,1103,1002,1234,1136400041',
     --uin_list = '1000003360',
	 apiids = '9999',    

	}, --显示板声网选项开关

    triggerPlayAD = {
creator_limit = 1,
    	--apiids_no ='9999'

    }, -- 触发器播放广告白名单

	Player_Rank = {

        super_uin_list = '1026305855,1154525',
        apiids = '9999',

    }, -- 排行榜白名单

    triggerItemOpenDevStoreNew = {

        super_uin_list = '1466926862,477706,1026305855',
        -- uin_list = '1000003360',
       apiids_no = '9999'

    }, -- 【打开开发者商店(新)】在全局触发器和UI编辑器触发器的开关

    triggerItemOpenTopPurchase = {
    creator_level = 1,
    	--apiids_no ='9999'

    }, -- 【显示商品购买窗口】在全局触发器和UI编辑器触发器的开关

    triggerItemBlackList = {

        --super_uin_list = '1000',
        --uin_list = '1000',
        apiids = '9999'

    }, -- 开发者接口黑名单

    Switch_Mode = {

        super_uin_list = '1331345338,477666,1026305855,1154525,477666,477706,1466926862',
        --uin_list = '1000003360',
        apiids_no = '9999'

    }, -- 转为高级创造按钮开关

    trigger_data = {

        super_uin_list = '1182271222,1479101897,1070310928,1395903690,1569116624,1316409178,1682140943,1182684703,1167326364,1416270724,1136400041,1445471098,1426845612,1724070151,1215587607,1261046217,1205256815,1665588613,1617118570,1024759701,1271257006,145068730,149314886,1249103236,1182684703,1167326364,1194153668,1183107198,1024759701,962767,414220953,1060001772,276869238,40619945,1665588613,1569314803,1593087628,1603730007,1604447769,1604732831,1604735797,1604732930,5269274,952103528,730134196,1249103236,1611128847,779878329,779878191,1182271377,1665588613,1000033890,1787187794,1226370545,900339071,1282897788,1792121479,1226771348,1026305855',
        -- uin_list = '1000003360',
		-- creator_level = 1,
        -- apiids = '9999'

    }, -- 触发器和积木块数据上报接口白名单

    triggerItemOpenDevStoreTab = {
     super_uin_list = '1026305855,1280136988',
	 apiids_no = '9999'


},--打开开发者商店指定页面白名单

    -- avatar 下载优化开关
	avt_download_switch = 1,

    Security_Input_Switch = {
       apiids = '9999' , --对所有渠道关闭屏蔽功能
	   --super_uin_list = '1402057358',
       Item_Input_Switch ={ apiids_no = '9999' },
       Component_Input_Switch = {apiids_no = '9999' },
       Trigger_Input_Switch = {apiids_no = '9999' },
       Resource_Input_Switch = {apiids_no = '9999' },
	   Advanced_Trigger_Input = {apiids_no = '9999' },
	   Advanced_Resource_Input = {apiids_no = '9999' },


    }, -- 安全审核输入框屏蔽总开关

        isCloud_map = {

        super_uin_list = '1391941592,1026305855,1226771348,1015,1526490485,1454110161,1403575631,1063969583,1269068723,1438196254,1571818686,845164719,1038333279,1167326364,1182684703,1213845791,1317320850,1211346315,1234,1014,1182271222,1479101620,1002,1103,149314886,1118247136,982616035,145068730,1416270724,5269274,623459,49190752,796489600,1271257006',
        -- uin_list = '1000003360',
        creator_level = 1 ,
        --apiids = '999'

    }, -- 开发者云服调试白名单


	resource_plugin_package_switch = { apiids_no = '9999',super_uin_list="1000,6666,226258,304843,367190,622711,1078551,1154525,1171247,2576116,2889310,3014881,3639521,5269274,5564296,6276318,6581014,10973758,12763744,12816828,15477421,16739652,16919883,17848464,18613295,18970656,20248589,20366948,20549154,20933993,22453305,22664405,23587237,23894652,24133113,24716139,29981011,30424864,31196602,32451177,32596640,34510118,35398374,39824620,40095300,40619945,40636486,40870724,41133364,41221021,41586156,42753305,43358727,45434863,45716054,48192232,50040658,52206368,52994064,54473067,54699054,55449103,56040411,57916222,58137947,60914470,62639113,63412239,64714474,65466266,65910835,66173425,66225372,66566841,66732537,66948636,68246455,69234596,70443711,72458055,72724020,72884752,74654702,76211974,78740664,79245228,79301306,79799264,82740213,83170749,83873221,84983536,85000988,85811892,87641376,89112784,90502705,90686355,92375007,100891236,101863836,101957094,106639706,111151391,113216004,113864701,115137593,115510287,115829348,116059913,119457934,122037907,122120459,123339931,125493798,130036530,130668658,130811646,132389985,133213732,136035308,136682878,139072032,139705252,140865014,141001872,142325768,149314886,154782962,155678371,160818440,161060624,162158918,165524780,167943318,169036981,173089283,173622160,179895593,180693499,180719744,183757227,188153006,192671159,193866135,195306561,198374065,198980860,199041455,199365128,202734803,203000630,207612011,209703653,213347530,213979477,214090550,218108762,219896756,222041831,223810260,223830089,226172186,234339718,235801876,235857381,240189592,243191419,244073994,257093154,274496134,276869238,277158608,284545936,284859867,295855469,297523156,299026865,308809295,308836469,314397314,316180660,320458273,328540644,333663381,343841508,347237307,349677346,356151799,356624790,366109162,383102877,385091599,386864836,389976598,391254142,393262271,400917571,404197159,405195631,408768633,412412397,414220953,425958512,430161702,432881311,433565026,434621673,443170125,443704255,457325339,471132331,474960944,480487031,493364216,494673341,496315433,502496036,523768824,523822201,523928880,525447723,527192621,529207822,535261557,541678565,542815141,545883559,546250526,547928075,557104797,558426242,559775428,566349043,567465206,571147736,571375076,572895306,597075079,598382999,602649352,605907414,614337016,617876948,618760566,623173233,627421724,627515661,673892519,678243606,681525566,688166688,899993838,1106,1024759701,782091413,394559373"},	--插件包入口开关
	
	map_plugin_entrance = { apiids_no = '9999' }, --存档页地图插件库入口开关

	resource_import_model =	{
	--apiids = '9999',
version_min = "1.42.0",
super_uin_list="1000,329120816,1126,1154525,383988632,228348274,1026305855,1479100382,1479100411,1479101234,1479101306,1479101337,1479101351,1479101367,1479101377,1479101395,1479101408,1479101420,1479101431,1479101454,1479101465,1479101484,1479101494,1479101508,1479101522,1479101534,1479101543,1479101578,1479101592,1479101620,1479101636,1479101643,1479101673,1479101683,1479101694,1479101723,1479101733,1479101745,1479101763,1479101784,1479101795,1479101808,1479101825,1479101853,1479101891,1479101897,1479101910,1479101975,1479101938,1479101961,1479102228,1479106665,808342345,1136400041,1084383892,133213732,237630209,66890090,1548548075,237610578,630423944,1234,1002,1682140943,1015,1271257006,145068730,1611128847,1167326364,1182684703,149314886,1445471098,1024759701,730134196,1769944901,731528656,864141360,864185050,779878329,779878191,493508306,744747135,1097760456,1249103236,1205137312,1200016179,1088094604,1205256815,1665588613,1215587607,1084916569,2294668518,1248778959,1226712684,1188717234,1147875382,1226732651,1282897788,1724070151,1238186092,1580787926,1445471098,1426845612,1686089367,1769957931,1463207760,1248537204,1097761200,1463162618,1463208872,1728890257,557062079,1669690258,1728637889,952103528,1788236982,1788336358,1236330631,1727891610,1728637889,5269274,796489600,1728890257,1316409178,160669,1792121479,1727577039,936441247,1794891644,1795527915,1791029674,1100290062,1249534061,1248538272,711311,276869238,900339071,1727698986,1265866377,1080218912,1780530861,1617121251,1026929435,1775132372,1552821451,1539217419,1644917945,1599080156,8843990,1030445648,1210487805,1078551,775033736,1804203283,1787055887,1787187794,1262683741,1788169600,1791343843,1542784412,40619945,1201977464,1369657518,1292419401,2362178,85811892,1182271377,1163681779,1682102936,141910436,1758109576,1795008686,842180093,73923894,1177736958,328540644,57916222,161060624,457325339,535261557,265385313,139705252,859254028,792399802,864150166,1345319556,76211974,15477421,1521917796,610088,1701,1046,1031,557062079,1792364258,965667731,1265762444,73923894,701452202,1118247136,1287432977,673938990,264161587,1758659089,1457315482,1828891820,1825446248,1836092496,33843,1074669093,1487480545,1226709522,20383340,1059637944,1512043420,112978022,1836001148,1177476277,10006,730566566,1472861860,1187333091,1522194317,1522201432,1182309432,1385200331,1522199008,1330532223,1844931643,557477698,8777980,1085814226,1788191678,961368692,1712665265,2370711,1791409129,1791344191,1192547675,1846044332,1479101522,6666,1240973759,1080732679,1085814226,1845506420,1331345338,1609805886,1835260711,1795514620,2370711,1845141448,2362178,1842747731,1479101522,1844206526,1837040121,557477698,1791083650,1724636302,1318873520,79172494,314953380,1767737402,518027780,1791088124,612700,873331227,1479101522,123333474,6666,1851415415,1851417039,1851417466,1851417812,1851503166,1619976496,1226386354,1182271222,2259,2222,233333,477604,1253270532,1683057638,443170125,1854025791,477666,1837176454,1226771348,1803372391,1778596867,1545438572,1211209867,1855526899,403499,1846044332,1063434341,1192898841,1269542382,4444444,1072985906,1021469239,611407,959099,118818238,234184734,1497270628,709893003,1852672027,112978022,734178523,550979103,528278703,84351529,70443711,699578575,1729984945,1795514620,1530544262,953123588,1702480054,65593443,1682102936,727668155,1839582668,653834330,105553218,1179614647,129026649,129026649,1706764897,596687652,139705252,122400159,586737502,193866135,545713610,832208653,353215822,1853237999,1853377458,1837258994,93563615,1844119287,1194153668,1831542723,1083906743,1851908957,1851549987,1851909905,768566664,400415944,1854087536,570827966,1862954560,773941164,749594840,1007682270,352175962,919332008,1865495485,1629532962,97517457,1776001,638355779,230945269,60914470,1319334362,1620344507,1182271222,1067606927,911211,1199834334,1199831602,811311,1794988888,333338,315220,493178439,73965477,2222222,1677168243,1234,1014,1876834322,1847228963,1230097416,1874308316,1851976672,1851971495,1874357977,581558,1109729695,1200360877,1879866547,988464218,53359340,1815694456,408308229,428611037,622729,893380004,541415412,1879542888,402370046,725053877,924517904,1178824302,776106709,35322237,259859962,1655366930,907835452,668210222,976523319,1797492585,1422336674,863361454,24716139,66225372,1227096641,913912348,1399622335,900859931,404142872,122024306,882562471,617589043,1371214694,240470104,1104172325,1410348390,1812574300,1872523463,1823090286,1442543419,405195631,1207366147,179506398,327545653,1118697375,159745896,506382904,58198642,601002,1499956067,1852352887,1444028115,1630948941,687399142,801237843,636965548,1661064988,290671214,72505376,1463575024,1454399109,343661595,907935225,480971735,1858322721,1635802924,1069307602,1235797511,593235732,1205301304,310144274,1622551635,701139160,294737825,1792421423,925589617,1785674581,549126820,1738411423,418067780,1872273268,1852315018,419619956,593646,452879955,1520268177,1178639975,450263954,1815694456,1805355109,1390800210,530714700,1703086641,1178639975,1788366176,826839613,421420585,581530210,1458947406,1084654072,532290450,186194,636938783,1821098569,1751624578,55442234,382600370,1316527990,432067729,1249433764,1851779380,636968783,1682672845,1832371787,59905520,1857284834,1079376904,1614813315,566789620,1411362805,343598424,1235116369,219748514,1882395357,1883255355,1001632690,1413788870,8277356,1111186541,380720751,561270161,1747851585,1775891109,1599699769,1089423107,772802243,17926683,1826914674,1161502739,846378672,1267175044,1711745573,619646638,1588198953,307421374,64324186,1326051270,787190025,1399092829,1801948909,1111,1011802767,1637145736,852386173,1182781590,1822574830,294155093,1830079623,1689492384,1885612457,1855367147,674777588,919870304,1672907346,304843,308836469,1772232962,772804145,1035789425,88523978,480242328,1884580143,198374065,107934,12763744,1266528313,1751690936,1271888865,72458055,203763415,1793157410,605945,164458531,164458531,1243434255,1628964971,633011132,837217387,1886439779,1130053652,1801489038,1760698281,1682739625,1747851584,581217114,1724627745,1475837365,1413788870,542423725,1269115081,1250397193,106999333,65466266,1851463829,495737101,164017381,1802836108,366571,8845185,1217067585,1610871401,1070639711,1616992835,801346183,1876508830,513202955,941582336,1716887779,93473272,1778362114,1886439779,380720751,1856802185,826051978,1143330140,1807094587,1880578077,372006804,367697,1807885000,649560,701139160,180792317,634352047,799837748,1779429503,1342986335,961368692,987567508,35322237,83581319,1759681682,1082575971,729838133,816942690,1098881887,951886255,784363540,900587973,1015728153,70181477,1538686911,783380224,1526353342,1363511107,33765973,1851839866,875896109,895391320,627144163,761383107,96753554,1136231252,1856802185,1778663356,1425213659,1448234983,492942342,1831532749,222989957,611407,872708429,1884225442,32488847,934472612,1884157798,1884225442,924644347,1547660441,163275829,1855309,1780361308,633980338,106029970,393262271,474960944,605619166,1751624578,931550917,863361454,1346936001,593658991,1885557621,1126475637,90769958,45174330,442775118,1625533871,551762897,1836631962,1420015179,633883330,1105364373,1263478832,935806196,1127524340,150963461,1876832238,1830018594,45062304,1894963612,1895186893,942219368,531347184,966295263,1323626364,558520024,879356149,72017669,135754567,690580990,1483146259,609691177,237805940,1017373143,1861914644,262631777,976636935,1234366846,768566664,40095300,983666742,112306675,1112689900,1409707629,238175954,63130941,838874603,64485288,235801876,784558532,1252964663,917530572,740508803,1842975008,68246455,309920882,1035287944,1545943106,144271163,1769317742,1874452372,1289530971,651126334,1562328503,1478880428,401224964,1690972940,828367441,305567098,106639706,891080623,1552615092,83282,1791421845,813038347,119610772,17008721,184542707,110384985,1522198066,839871171,6238955,232532048,1080036502,1078118197,110384985,56664970,825732642,542815141,658473545,321565737,131350904,1363511107,1715230136,1620346266,193866135,16959569,1904772181,323202,1619976496,334403109,326955801,1825815996,605665639,1013293210,1000112841,1644183006,699420127,1457403953,1252964663,224595419,560737070,350973504,331475,795870127,1632194279,262514788,1475999421,1527159950,1048053893,342461740,70426138,381177693,1542569041,1437495809,226172186,1333065979,222227299,83282,272491834,929042937,100780,214349760,1207366147,317129431,1470290828,1427657240,1871585556,91422264,1072195081,1064711067,1810822055,651977787,108665501,742188637,1031472104,865141400,1251697565,158087577,670055107,1126461635,183757227,90743774,1278664123,1329263587,839871171,1421384058,613466220,1714620977,61086333,1191094216,320972712,1512261348,872702380,894678317,1206265625,1616159001,489956661,355472368,1853628836,473435370,793045737,1095114183,773894687,795266438,1738030374,1907345992,675699190,1853053915,531488199,1917068753,1800554952,1697021714,572231062,573831289,1717584156,1209412117,1552766481,92243989,507618616,442775118,1206257125,651732692,1310175740,1907117604,1135484450,1799213183,1265446416,1077407703,1084857895,79245228,756026878,859133539,382530487,1427174478,1438221230,1440567021,696132483,1025784277,1056145887,355770118,627640593,1063264719,1427174478,330721872,1324333491,442775118,1926655727,1898259667,557104797,1909549801,196695856,244820622,1533896138,1236207578,52858252,1213534862,882562471,813038347,891385904,1735742513,218970,62876902,477492384,871710241,797574084,1019586257,1860008521,1454729883,1061681218,37338655,907508790,1885693302,374336723,1013293210,1779607258,1785373503,1925187095,1968933443,1909924809,1898248294,1908981293,1898245242,1898272989,1898261680,1898259862,1898286325,1908978392,1616354887,1805108897,659410514,1896844717,275402851,1479304188,920860467,1589491306,671266672,626029629,340349488,487944397,738576194,718960,223558,1889999911,633589752,1747091715,653834330,1986182066,1986182066,1855526899,383256,2038196201,2001725184,1977166345,2040824037,1623998909,27462933,196994496,2043836768,2043836968,2042741480,2043919050,2041910910,2041911112,2043919384,469418516,1797216177,1971590187,2147485533"},				 --资源中心第三方模型导入按钮开关

    UGCTool_Advanced = 
    {
        super_uin_list = "557477698,1987055850,1993602385,605665639,1124283157,893690762,1847228963,1234,2001945593,1847228963",
        apiids = '999',
    },-- UGC工具白名单功能通用开关，包括：avt模型装备部件...

	--资源工坊入口开关
	resource_shop_switch = 
	{
		version_min = "0.46.0",	
                apiids_no='9999',
		super_uin_list="",
		--goods_price_uin_list = "",	--商品价格设置白名单
		--ads_uin_list= "",	--广告开关设置白名单
	}, 

	resource_createboard_switch = {apiids_no = '9999'}, --资源中心小程序迷你创造板同步按钮开关

	OnlineFilterCheckSwitch ={};

    func_close = {
        --change_name/community/posting/comment/chat/g_chat/map_chat/change_mapname/voice_room/pay
        close = {},
        realname = {},
        tourist_no = {},
        tourist = {
            { apiids_no = "9999,63,7,5,52,3,89,11,34,5", vermin = "0.38.0", statime = "2013-01-01 00:00:00", endtime = "2023-12-31 00:00:00", city = "*", close = { "pay,voice_room,map_chat,chat,change_name" }, },
            --游客模式
        },
    },

    --游客模式体验时间，重置天数
    tourist = {
          { title = "实名认证", city = "*",  CreateTime = "2013-01-01 00:00:00", apiids_no = "7,5,12,31,36,9999,52,85,86,66,76,2,58,13,57,61,44,29,121", timingType = 2, time = 1, cd = 15,timeEndIsClose = 0, },
    },

    anti_addiction = {
        ui_info = {
            inhibitLoginBtn1 = { name = "详情介绍", url = "https://api.miniworldbox.com/post/1259791"},
            inhibitLoginBtn2 = {},
            holidayListBtn1 = {name = "详情介绍", url = "https://api.miniworldbox.com/post/1259791"},
            holidayListBtn2 = {},
            payBtn1 = {},
        },
        limit_rule_open =1,
        limit_rule = {
            {--具体限制方案
                apiids_no ="9999,63,7,5,52,89,11,34,5",
                city="*",
                age_control = {
                    {
                        age = { min = 0, max = 7, },
                        inhibitLogin = { min = "20:00", max = "21:00", isNoShowTips=0,}, 
                        holidayList = { "2021-10-15 00:00:00 - 2021-10-17 23:59:59",},
                        onlineTimeLimit = {work = 0, holiday = 1,isNoShowTips=0,}, 
                        pay = {once = 0, amount = 0, },
                    },
                    {
                        age = { min = 8, max = 15, },
                        inhibitLogin = { min = "20:00", max = "21:00", isNoShowTips=0,}, 
                        holidayList = { "2021-10-15 00:00:00 - 2021-10-17 23:59:59",},
                        onlineTimeLimit = {work = 0, holiday = 1,isNoShowTips=0,}, 
                        pay = {once = 50, amount = 200,acc_createtime_limit ="2020-09-01", },
                    },
                    {
                        age = { min = 16, max = 17, },
                        inhibitLogin = { min = "20:00", max = "21:00", isNoShowTips=0,}, 
                        holidayList = { "2021-10-15 00:00:00 - 2021-10-17 23:59:59",},
                        onlineTimeLimit = {work = 0, holiday = 1,isNoShowTips=0,}, 
                        pay = {once = 100, amount = 400,acc_createtime_limit ="2020-09-01", },
                    },
                    {
                        age = { min = 18, max = 200, },
                        inhibitLogin = { min = "00:00", max = "23:59", isNoShowTips=0,}, 
                        holidayList = {},
                        onlineTimeLimit = {work = 24, holiday = 24,isNoShowTips=0,}, 
                        pay = {once = 100, amount = 4000, },
                    },
                },
            },
        },
        special_limit_rule = {
            {--具体限制方案
                apiids_no ="9999,63,7,5,52,89,11,34,5",
                city="*",
                age_control = {      
                    {
                        age = { min = 18, max = 500, },
                        inhibitLogin = { min = "08:00", max = "23:59",isNoShowTips= 0, }, 
                        holidayList = {},
                        onlineTimeLimit = {work = 24, holiday = 24,isNoShowTips= 0,}, 
                        pay = {once = 100, amount = 400, },
                    },
                },
            },
		},
        -- 未实名充值限制
        unrealname_recharge = {
        apiids ="9999,63,7,5,52,89,11,34,5", --限制渠道 apiids_no
		city = "*", -- 限制城市 city_no
		-- pay once 单笔充值限制 amount 每月充值限制 history 历史充值限制
		pay = {once = 110,}
		}	
    },




-----------实名不数据上报
data_unreporting_rule={ },


    ------------------------------------------------------------------------------------------------

-- card 身份证绑定校验  mobile手机绑定校验  device 设备校验
	safety_funcheck = {

	    map_share = {	--地图分享
           --审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="card" },
        --运营
			{ apiids_no="9999,52", verison_min="0.45.0",  flags="" },

	    },
	    
	    friend_chat = { 	--好友聊天
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    groups_chat = { 	--群组聊天
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    in_map_chat = { 	--地图中聊天
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },
	    
	    map_comment = { 	--地图评论
			--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    posting = {	--动态发布
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    posting_comment = { 	--动态回复
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    map_recommend = {  	--地图推荐
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	    mood_publish = { 	--心情发布
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

		custom_skin = {	--星装扮
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
		},
	    
	    rent_notice = { 	--云服公告
		--审核
			--{ apiids_no="9999,7,5", verison_min="0.45.0",  flags="" },
        --运营
	     { apiids_no="9999", verison_min="0.45.0",  flags="" },
	    },

	},



	----------------------------------------------------------------------------------------------------
updatebtn = {
	
		[45] = {
		canshow = true,--是否显示按钮
		maxversion = "1.62.0",--最高版本设置
		url="https://apps.apple.com/cn/app/id1170455562?openBrowser=1",
	},
	[1] = {
		canshow = true,--是否显示按钮
		popup=true,
		apk_size = "1600",--显示更新包大小
		maxversion = "1.62.0",--最高版本设置	
		apk_name="miniworld-Mini-1.62.0.apk",--版本名字
		apk_md5="ACF2D99F210DAF79CD3F53D68F7F3F6B",--绑定唯一值
		url="https://miniworld-apk.mini1.cn/latest/miniworldMini-wp.apk",--http
	},
	[79] = {
		canshow = true,--是否显示按钮
		popup=true,
		apk_size = "1600",--显示更新包大小
		maxversion = "1.62.0",--最高版本设置
		apk_name="miniworld-MiniWechat-1.62.0.apk",--版本名字
		apk_md5="CBEF3137C3AE7B48D6575C957F431F52",--绑定唯一值
		url="http://mdownload.mini1.cn/latest/miniworldMini-wechat.apk",--http
	},
	[81] = {
		canshow = true,--是否显示按钮
		popup=true,
		apk_size = "1600",--显示更新包大小
		maxversion = "1.62.0",--最高版本设置
		apk_name="miniworld-MiniIP-1.62.0.apk",--版本名字
		apk_md5="8F7015414C16C122AC5F79D35D018FE5",--绑定唯一值
		url="http://mdownload.mini1.cn/latest/miniworldMini-ip.apk",--http
	},
	--[56] = {
		--canshow = true,--是否显示按钮
		--popup=true,
		--apk_size = "564",--显示更新包大小
		--maxversion = "1.13.0",--最高版本设置
		--apk_name="miniworld-MiniShouQBd-1.13.0.apk",--版本名字
		--apk_md5="7EEE5B00FA155BAAAC201EB53B7E2897",--绑定唯一值
		--url="http://mdownload.mini1.cn/latest/miniworld-ShouQBd.apk",--http
	--},

},

--------------------------------------------------------------------------------------------
StrongBullet_Pop =
{
        cd=86400,  --强弹间隔
        id=23,        --唯一标识
        start_time = '2021-02-08 10:00:00',        --展示时间
        end_time = '2021-02-10 23:59:59',
		--apiids_no = "52",
        pic_url="https://image.mini1.cn/c/20210208/4585439fc7cdf000ddd2c88e9814ac1e.png",        --图片导致
        action_url = "s4_https://activities.mini1.cn/fe/cowActivity/?openBrowser=3&portrait=2",        --跳转地址
        version_max="0.51.0", --版本号限制
},


--xianan的拍脸位置
--正式环境！
StrongBullet_Pop_New =
{


--免流量
{ 
        cd=86400,  --强弹间隔 
        id=148,        --唯一标识 
        start_time = '2022-02-25 00:00:00',        --展示时间 
        end_time = '2022-03-10 23:59:59', 
        pic_url="https://image.mini1.cn/d/20211231/54c379f2b64a40481f5a99728911cdfc.png",        --图片展示 
                action=99, 
                action_url = "s4_https://h5.mini1.cn/p/free-flow/?portrait=1",        --跳转地址 
		apiids_no ="52,21,12,116,129,128,113,112,102,125,126,127,110,124,123,199,109,122,121,101,100",
        --version_min="1.2.5", --版本号限制 
               fixnum=5, 
                    },


},





--------------------------------------------------------------------------------------------
    patch = {
        {
            ver_list = "0.37.10",
            apiids = "45",
            url="http://map1.mini1.cn/map/1/patch/0.37.10/",
            fn="d6b2103451b2c4f1a160033c2deeca54",
            down_type = 0,   -- 0=偷偷下载  1=提示下载
            info_type = 0,   -- 0=不提示    1=提示重启  2=锁UI 强制重启
        },
    },


    achieve = {
        url = "http://203.195.149.58:8080",  --成就开关
        --apiids = "1,101,126",
    },

    skinIDList = {51,48,47,21,42,37,29,24,23,46},

    gchat = { version_min = "0.43.5", apiids_no="9999" },  --群组聊天开关
   

    upload_limit = {
        tree_level = 0,
        acc_create_day = 0,
        apiids_no = '9999',
    },	---上传地图限制

    


    skinIDJumpUrlist =
    {
        --需要跳转外部网页的id

        --[46]={ url="https://m.ixigua.com/video/app/user/home/?to_user_id=101242464610&format=html&utm_source=mini&utm_medium=mini_referral&utm_campaign=minishijie?openBrowser=1" },
        --[24]={ url="https://m.ixigua.com/video/app/user/home/?to_user_id=101242464610&format=html&utm_source=mini&utm_medium=mini_referral&utm_campaign=minishijie?openBrowser=1" },
        --[20]={ url="https://m.ixigua.com/video/app/user/home/?to_user_id=101242464610&format=html&utm_source=mini&utm_medium=mini_referral&utm_campaign=minishijie?openBrowser=1" },
         --[191] = { url = "https://www.ixigua.com/7055626703988752899" },

        --	     apiids = "999",
        --       apiids_no = '1',

    },


    btn = {
        community = 1,
    },

    http_error_report = {
        upload   = { rate = 100 },
        download = { rate = 10 },
        download_ok = { rate = 10 },
    },

    qqvip={
       open=1,--1开启，0关闭
       action_url="https://act.qzone.qq.com/vip/meteor/blockly/p/6288x986e7",--配置跳转链接
       red_mark={--配置开启,不配置默认不显示红点
                cd=86400,--刷新间隔,以秒为单位
                count=1,--周期内红点展示次数
               
         },
      },

    shequ = {
        url_mb2 = 'https://minichat.mini1.cn/share/communityEntrance.html?portrait=1&openBrowser=3',
        url_pc2 = 'https://minichat.mini1.cn/share/communityEntrance.html?portrait=1&openBrowser=3',
        --apiids_no = '21,132,131,130,991,28,59,119,992,58,57,56,55,114,97,96,95,118,117,299,94,93,92,88,84,83,82,116,81,54,80,91,129,87,79,402,128,78,77,90,113,112,410,102,76,89,86,85,125,126,127,110,75,63,66,67,68,70,72,73,303,62,74,71,64,65,124,69,345,24,22,61,302,60,123,399,199,51,52,99,53,109,122,121,999,200,101,100,50,49,47,45,44,43,42,41,40,39,38,37,36,35,34,33,32,30,29,20,19,18,17,16,15,14,12,11,10,9,8,6,4,2,1,9999,5,7,31,13,3',
--apiids_no="60,58,97,21,52,36,45",
apiids ="999",
createTime = "2022-12-01 00:00:00",
city = "Beijing,Dongcheng,Xicheng,Chaoyang,Fengtai,Shijingshan,Haidian,Mentougou,Fangshan,Tongzhou,Shunyi,Changping,Daxing,Huairou,Pinggu,Miyun,Yanqing",
    },


    match = {
        url_mb = 's4_https://sso.mini1.cn/ssourl/#/transit?url=https%3A%2F%2Fwss.mini1.cn%2F&openBrowser=3&portrait=1',
        url_pc = 's4_https://sso.mini1.cn/ssourl/#/transit?url=https%3A%2F%2Fwss.mini1.cn%2F&openBrowser=3',
        mb_ver = 20190103,   --移动版本
        pc_ver = 20190103,   --pc版本
        apiids_no = '9999,21,7,36,60',
versions_no = {			-- 当前关闭/打开的版本
			versions = "1.28.5",
			apiids = "45,7,12,13,36,21,2,58,1,17,55,11,15,35,10,3,34,1,110,49,66,63,65,28,44,73,67,71,57,50,80,70,84,82,21,51,92,96,94,33,69,89"
		}

    },

    red_marks = {    --游戏左下按钮红点提示

        shequ = {
            mb_ver = 20220117,   --移动版本
            pc_ver = 20220117,   --pc版本
            cd = 8640000, --每600秒一个周期
            count = 0, --周期内显示3次

        }, --社区

        match = {
            mb_ver = 20211217,   --移动版本
            pc_ver = 20211217,   --pc版本
            --apiids = "999",
            cd = 8640000,   --每600秒一个周期
            count=1,    --周期内显示3次

        },    --赛事

        subsp = {
            ver = 20230810,
            cd = 8640000,   --每600秒一个周期
            count= 1,    --周期内显示3次
        },    --订阅


    },


    play_map_report_url = "https://shequ.mini1.cn:8081",
    proxy_url = "https://shequ.mini1.cn:8081",

    cloud_rentUrl = "http://shequ.mini1.cn:8080",
    cloud_url = "http://cs-gsmgr.mini1.cn",
    dev_cloud_url = "http://developer-gsmgr.mini1.cn",
    cloud_apiUrl = "http://cs-apiserver.mini1.cn",
    cloud_resshop = "http://cs-resshop.mini1.cn:80",
    cloud_server_gsmgr_url = "http://cs-gsmgr-bgp.mini1.cn",

    first_page_cache_time = 600,

    alert_no_pass = {
        apiids = '1,2,3,4,5,6,8,9,10,11,13,14,16,17,18,19,20,29,30,31,32,33,34,35,37,38,39,40,41,42,43,44,49,50,51,60,64,65,69,71,74,62,70,72,73,63,66,67,68,75,22,24,53,200,99,45,81',
    },--设置密码的弹窗

        inside_game = {
            --对内分享
            title = '每日分享',
            content =  '暑期嘉年华，欢乐无极限。各种精彩活动等着你来参与！',
            pic_url = 'https://image.mini1.cn/c/20200828/sq190626.png',
            action = 99,
            action_url = 'https://activity.mini1.cn/activity_share/20190627/',
        },

        outer_game = {
            --对外分享
            title = '迷你世界QQ版',
            content = '与QQ好友一起畅玩沙盒世界',
            pic_url = 'https://image.mini1.cn/c/20200907/7f60b2ede67db9ae56b7851342eff78d.png',
            action = 99,
            action_url = 'https://youxi.vip.qq.com/m/act/c2feb51aff_mini1_551360.html?_wv=1&_wwv=4',
        },




    priority_jump = {
        apiids = '21',
        version_min = '0.37.0',
        version_max = '0.99.0',
        [21] = "https://imgcache.qq.com/club/themes/mobile/middle_page/index.html?url=https%3A%2F%2Fqzs.qq.com%2Fopen%2Fmobile%2Ftransfer-page%2Findex.html%3Fid%3D3%26dest%3Dtmast%253A%252F%252Fappdetails%253Fselflink%253D1%2526appid%253D42286397%2526extradata%253Dscene%253Aplayingcard%26via%3DFBI.ACT.H5.TRANSFER3_MARKET_YINGYONGBAO_COM.TENCENT.ANDROID.QQDOWNLOADER_5848_QDTQ",
    },

    forum_jump = {
        apiids = '21',
        version_min = '0.37.0',
        version_max = '0.37.0',
        [21] = "https://imgcache.qq.com/club/themes/mobile/middle_page/index.html?url=https%3A%2F%2Fqzs.qq.com%2Fopen%2Fmobile%2Ftransfer-page%2Findex.html%3Fid%3D88%26dest%3Dhttps%253A%252F%252Fqzs.qq.com%252Fopen%252Fbaymax%252F16%252F11116_2ffdad27caa713cbd2f66c7e13b9bbe3_0.html%26via%3DFBI.ACT.H5.TRANSFER88_MARKET_YINGYONGBAO_COM.TENCENT.ANDROID.QQDOWNLOADER_5848_MNSJ",
    },

    zhibo_btn   = {    --直播按钮开关
        --apiids_no = '52,32,13,6,7,999,2,129,36,109,101,102,122,124,125,121,123,127,126,110,100,128',
        apiids = '9999',
        url_mb  = 's4_http://live.mini1.cn?openBrowser=2&portrait=2',
    },

        devcenter_btn = { -- 创作中心按钮
        --apiids = "1,110,999",
        apiids_no="",
        version_min = '1.12.0',
 versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""
		}
    },

	raceSystemCfg = {
	    url = "http://159.75.243.39:3071/"
    },

    AR_show_pic         = { apiids_no = '9999',	},   --AR图片是否展示
    ARControl_lobby     = {	apiids = '9999',	},
    ARControl_store     = {	apiids_no = '9999',	},
    ARControl_store_pc  = {	apiids_no = '9999',	},
    ARControl_store_mb  = {	apiids_no = '9999',	},

    ARControl_switch_bg = {	apiids = '9999', },             --实时切背景
    ARControl_close_mobile_type = {'aabb', 'bbcc', 'ccdd' },   --禁止AR列表
    AR_pic_url = 'https://mnxgc.mini1.cn/v2/',   --AR跳转url
    AR_wiki_url = 'https://mnxgc.mini1.cn/v2/', --引导url

    AR_place_pc = {	apiids_no = '9999',	},  --AR坑位pc
    AR_place_mb = {	apiids_no = '9999',	},  --AR坑位移动

    qq_hall_btn = {
        apiids       = '101',
        start_time   = '2019-07-29 00:00:00',
        end_time     = '2019-08-29 23:59:59',
        url          = 'http://act.qqgame.qq.com/a20190704dwk/index_p.html?openBrowser=1',
    },


    creator_buy_inside = {
        apiids_no = '9999',   --开发者商城内购
    },

    creator_buy_config = {
		passcard_level = 4,
        apiids_no = '9999',   --开发者商城设置
    },

	creator_remind = {                --开发者提示
        url = "http://www.mini1.cn", --外链
    },

	--工作室客户端开关, 默认开启
    work_space = {
		version_min = '1.1.5',  -- 最低版本
	    open = 1, -- 1 打开 0 关闭
uin_linst='918243081,918242726,925830542,925828591,925830166,918240016,918251700,923432019,926448193,936982720,916545719,936158286,916426582,916420115,936982100,916550058,936991200,1592072730',
        --apiids = '1,13,110,2,121,47,58,45,7,36,12,8',
    },

    show_fps = {
        apiids_no = '9999',
    },

    statisticByWorld = {
        apiids_no = '9999',
    },

    experter_push_map= {
        apiids_no = '9999',
    },

    posting_btn  = { apiids_no = '9999', },  --动态按钮打开
    posting_pic  = { super_uin_list="1000,1103,1101,1102,1109,2315,540640612,611535474", apiids='9999' },  --动态可传图

	 --可发布gif,跳转
	posting_link = { super_uin_list="1000,1103,1101,1102,1109,2315,540640612,611535474,1344179371", apiids='9999' },

    open_tips = { apiids_no='9999' },

    share_game_invite_link = {
        url = "https://activity.mini1.cn/joinGameRoom/",    --好友分享快速进入游戏
        apiids_no = '9999',
    },

--迷你队长账户1000的菜单栏
    new_player_wiki = {
        url = "https://www.mini1.cn/xszl?portrait=1", --新手资料
        apiids_no = '21,5,13,54,36,7,3,2,121,129,52,',
    },


    scene_fallback = { apiids_no = '9999', },   --编辑场景还原

    open_word_search = { apiids_no = '9999', },   --文字搜索功能开关

    skinlist = {
        {
            id = 2,
            skinname = 'bulitin2',
            desc = '21751',
            downloadurl = '',
            savepath = "bulitin:ui/mobile/texture2/",
            md5 = '',
            active = true, ---当前是不是使用
            enable = true, ---当前皮肤是不是有效
        },
        {
            id = 3,
            skinname = 'networkskin3',
            desc = '21752',
            downloadurl = 'http://map1.mini1.cn/map/1/skins/ui3.zip',
            downloadurl2 = 'http://map1.mini1.cn/map/1/skins/ui3_18.zip',
            savepath = "networkskin:data/http/skins/networkskin3.zip",
            md5 = '967298478d65f1d16e104c996a71389f',
            md52 = '397f721e48434b7d9d569d174ca72ecd',
            size = 8,
            active = false,
            enable = true,
        },
        {
            id = 4,
            skinname = 'networkskin4',
            desc = '21753',
            downloadurl = 'http://map1.mini1.cn/map/1/skins/ui4.zip',
            downloadurl2 = 'http://map1.mini1.cn/map/1/skins/ui4_18.zip',
            savepath = "networkskin:data/http/skins/networkskin4.zip",
            md5 = '07818c4c9b82062e967f0a08930c84ab',
            md52 = '73b53a852a551228a1c3d42288b01bf8',
            size = 8,
            active = false,
            enable = true,
        },
    },



    --迷你抽盒机开关
		mini_lottery = {
			pc_links = 
			{
				{
					apiids_list = {999},
					url = "s4_https://mall.miniworldstory.com/?portrait=2&openBrowser=3",
					isBroswerUrl = false
				},
			},
			mobile_links = 
			{
				{
					apiids_list = {999},
					url = "s4_https://mall.miniworldstory.com/?portrait=1&openBrowser=3",
					isBroswerUrl = false
				},
					{
					apiids_list = {999},
					url = "s4_https://mall.miniworldstory.com/?portrait=1&openBrowser=3",
					isBroswerUrl = false
				},
			},
			
			apiids_no = "1,2,4,5,6,8,9,10,11,14,15,16,17,18,19,20,29,30,31,32,33,35,37,38,39,40,41,42,43,44,47,49,50,53,51,60,61,22,24,69,65,64,71,74,62,73,72,70,68,67,66,63,75,85,86,89,76,90,77,78,79,87,91,80,54,81,82,83,84,88,92,93,94,95,97,55,56,57,59,28,110,100,101,200,121,122,109,199,123,124,127,126,125,102,112,113,128,129,116,117,118,114,119,7,13,36,99,399,302,345,303,410,402,299,992,991,58,21,96,999999,45,99999,3,34,12",
		},


	-- 万人号+买卖账号
	multi_user = {
	   switch=1, --0代表关闭，1代表打开

       times=80,--代表异常次数
 
       Number_limit_white_uin = "1182270234,1113,6666,1828521548",--用逗号隔开

	   apiids_no='9999,60,999,44,500,'--代表修改密码上线渠道
	},

	-------------地图标签------------
    active_maptag = {
    },

    ------------关闭上传界面的话题选中----
    close_shareTopicSelect = true,
	close_share_TagSelect = false,

	--右上角主页面活动入口

    --正式环境！

	action_conf=
	{
{
                -- 家园果实
                id=6,
                icon = 'https://image.mini1.cn/c/20210125/5476faf7cf37c4a4d208adfb9020929a.png',
                nameid = 41158,
				start_time='2023-01-29 15:00:00',
			    end_time='2023-04-27 23:59:00',
				apiids_no = "999",
				version_min = "0.52.0",
				cd=86400,
				check_size='24.47',
        },





    	{
                -- 实名认证
                id=5,
                icon = 'https://image.mini1.cn/c/20200807/4483c79f6f57e37a9bd54d4e8702074e.png',
				start_time='2020-08-19 00:00:00',
			    end_time='2022-12-30 23:59:59',
                nameid = 32526,
                apiids_no = "2,121,5,7,12,36,31,9999,1,999,12,132,131,130,991,28,59,119,992,58,57,56,55,114,52,97,96,95,118,117,299,94,93,92,88,84,83,82,116,81,54,80,91,129,87,79,402,128,78,77,90,113,112,410,102,76,89,86,85,125,126,127,110,75,63,65,66,67,68,69,70,72,73,303,62,74,71,64,65,124,69,345,24,22,61,302,60,123,399,199,51,99,53,109,122,121,999,200,101,100,50,49,47,45,44,43,42,41,40,39,38,37,36,35,34,33,32,30,29,20,19,18,17,16,15,14,13,12,11,10,9,8,6,4,2,1,5,7,31,13,21,3",  
        },


		
	},


revive = {
     ad_id = 2,                      --广告位id
     version_min = "0.53.5",           --最低版本号
     apiids ="1,2,3,6,7,10,11,12,13,15,21,33,34,36,39,45,49,50,55,56,57,58,60,61,63,64,65,66,69,70,71,72,73,74,78,79,80,82,83,84,90,91,92,93,94,96,97,999",      --防止没有广告的渠道
     revive_probability = 1,       --复活按钮出现概率,填1为百分百出现，填0为不出现
     stringid_t = "按钮文案标题",       --按钮文字描述
     stringid_n = "按钮文案内容",       --奖励悬浮窗描述
     reward1={ --第一套奖励
     day_min=0, --生存数区间
     day_max=10,
     item1 = {11004,1,0.01},--item={道具ID，数量，概率}
     item2 = {11014,1,0.01},
     item3 = {11024,1,0.01},
     item4 = {11034,1,0.01},
     item5 = {12231,1,0.02},
     item6 = {12232,1,0.02},
     item7 = {12233,1,0.02},
     item8 = {12234,1,0.02},
     item9 = {11001,1,0.02},
     item10 = {11002,1,0.02},
     item11 = {11003,1,0.02},
     item12 = {11011,1,0.02},
     item13 = {11012,1,0.02},
     item14 = {11013,1,0.02},
     item15 = {11021,1,0.02},
     item16 = {11022,1,0.02},
     item17 = {11023,1,0.02},
     item18 = {11031,1,0.02},
     item19 = {11032,1,0.02},
     item20 = {11033,1,0.02},
     item21 = {11580,1,0.01},
     item22 = {12001,1,0.01},
     item23 = {12002,1,0.01},
     item24 = {12003,1,0.01},
     item25 = {12004,1,0.01},
     item26 = {12050,1,0.01},
     item27 = {12051,1,0.01},
     item28 = {12201,1,0.01},
     item29 = {12202,1,0.01},
     item30 = {12203,1,0.01},
     item31 = {12204,1,0.01},
     item32 = {12205,1,0.01},
     item33 = {12225,1,0.01},
     item34 = {12211,1,0.01},
     item35 = {12212,1,0.01},
     item36 = {12213,1,0.01},
     item37 = {12214,1,0.01},
     item38 = {12221,1,0.01},
     item39 = {12222,1,0.01},
     item40 = {12223,1,0.01},
     item41 = {12224,1,0.01},
     item42 = {12498,1,0.01},
     item43 = {12501,1,0.01},
     item44 = {12502,1,0.01},
     item45 = {12503,1,0.01},
     item46 = {12504,1,0.01},
     item47 = {12505,1,0.01},
     item48 = {12507,1,0.01},
     item49 = {12508,1,0.01},
     item50 = {12509,1,0.01},
     item51 = {12510,1,0.01},
     item52 = {12511,1,0.01},
     item53 = {12512,1,0.01},
     item54 = {12515,1,0.01},
     item55 = {12517,1,0.01},
     item56 = {12519,1,0.01},
     item57 = {12520,1,0.01},
     item58 = {12521,1,0.01},
     item59 = {12523,1,0.01},
     item60 = {12524,1,0.01},
     item61 = {12525,1,0.01},
     item62 = {12529,1,0.01},
     item63 = {12531,1,0.01},
     item64 = {431,1,0.01},
     item65 = {432,1,0.01},
     item66 = {433,1,0.01},
     item67 = {434,1,0.01},
     item68 = {435,1,0.01},
     item69 = {436,1,0.01},
     item70 = {437,1,0.01},
     item71 = {438,1,0.01},
     item72 = {439,1,0.01},
     item73 = {440,1,0.01},
     item74 = {441,1,0.01},
     item75 = {442,1,0.01},
     item76 = {443,1,0.01},
     item77 = {444,1,0.01},
     item78 = {401,1,0.01},
     item79 = {402,1,0.01},
     item80 = {416,1,0.01},
     item81 = {404,1,0.01},
     item82 = {405,1,0.01},
     item83 = {400,1,0.01},
     },
     reward2={--第二套奖励
     day_min=11,--生存天数
     item1 = {11004,1,0.01},--item={道具ID，数量，概率}
     item2 = {11014,1,0.01},
     item3 = {11024,1,0.01},
     item4 = {11034,1,0.01},
     item5 = {12231,1,0.02},
     item6 = {12232,1,0.02},
     item7 = {12233,1,0.02},
     item8 = {12234,1,0.02},
     item9 = {11001,1,0.02},
     item10 = {11002,1,0.02},
     item11 = {11003,1,0.02},
     item12 = {11011,1,0.02},
     item13 = {11012,1,0.02},
     item14 = {11013,1,0.02},
     item15 = {11021,1,0.02},
     item16 = {11022,1,0.02},
     item17 = {11023,1,0.02},
     item18 = {11031,1,0.02},
     item19 = {11032,1,0.02},
     item20 = {11033,1,0.02},
     item21 = {11580,1,0.01},
     item22 = {12001,1,0.01},
     item23 = {12002,1,0.01},
     item24 = {12003,1,0.01},
     item25 = {12004,1,0.01},
     item26 = {12050,1,0.01},
     item27 = {12051,1,0.01},
     item28 = {12201,1,0.01},
     item29 = {12202,1,0.01},
     item30 = {12203,1,0.01},
     item31 = {12204,1,0.01},
     item32 = {12205,1,0.01},
     item33 = {12225,1,0.01},
     item34 = {12211,1,0.01},
     item35 = {12212,1,0.01},
     item36 = {12213,1,0.01},
     item37 = {12214,1,0.01},
     item38 = {12221,1,0.01},
     item39 = {12222,1,0.01},
     item40 = {12223,1,0.01},
     item41 = {12224,1,0.01},
     item42 = {12498,1,0.01},
     item43 = {12501,1,0.01},
     item44 = {12502,1,0.01},
     item45 = {12503,1,0.01},
     item46 = {12504,1,0.01},
     item47 = {12505,1,0.01},
     item48 = {12507,1,0.01},
     item49 = {12508,1,0.01},
     item50 = {12509,1,0.01},
     item51 = {12510,1,0.01},
     item52 = {12511,1,0.01},
     item53 = {12512,1,0.01},
     item54 = {12515,1,0.01},
     item55 = {12517,1,0.01},
     item56 = {12519,1,0.01},
     item57 = {12520,1,0.01},
     item58 = {12521,1,0.01},
     item59 = {12523,1,0.01},
     item60 = {12524,1,0.01},
     item61 = {12525,1,0.01},
     item62 = {12529,1,0.01},
     item63 = {12531,1,0.01},
     item64 = {431,1,0.01},
     item65 = {432,1,0.01},
     item66 = {433,1,0.01},
     item67 = {434,1,0.01},
     item68 = {435,1,0.01},
     item69 = {436,1,0.01},
     item70 = {437,1,0.01},
     item71 = {438,1,0.01},
     item72 = {439,1,0.01},
     item73 = {440,1,0.01},
     item74 = {441,1,0.01},
     item75 = {442,1,0.01},
     item76 = {443,1,0.01},
     item77 = {444,1,0.01},
     item78 = {401,1,0.01},
     item79 = {402,1,0.01},
     item80 = {416,1,0.01},
     item81 = {404,1,0.01},
     item82 = {405,1,0.01},
     item83 = {400,1,0.01},
     item84 = {11005,1,0.001},
     item85 = {11015,1,0.001},
     item86 = {11016,1,0.001},
     item87 = {11025,1,0.001},
     item88 = {11035,1,0.001},
     item89 = {12005,1,0.001},
     item90 = {12241,1,0.001},
     item91 = {12242,1,0.001},
     item92 = {12243,1,0.001},
     item93 = {12244,1,0.001},
     item94 = {409,1,0.005},
     item95 = {412,1,0.005},
     item96 = {126,1,0.005},

     },

-- 新版复活位广告奖励
    ad_reward_switch = 1,                --新版奖励开关
    ad_reward_daily_limit = 10,          --每日奖励上限
	ad_reward = {
		[1] = {                          --第1套奖励
			day_min = 0,                     --生存数区间
			day_max = 10000,

			--item={道具ID，数量，权重, 下发方式(0=生存背包,1=下发至仓库,2=下发至定制)}
			item   = {
[1]={11004,1,1,0},
[2]={11014,1,1,0},
[3]={11024,1,1,0},
[4]={11034,1,1,0},
[5]={12231,1,2,0},
[6]={12232,1,2,0},
[7]={12233,1,2,0},
[8]={12234,1,2,0},
[9]={11001,1,2,0},
[10]={11002,1,2,0},
[11]={11003,1,2,0},
[12]={11011,1,2,0},
[13]={11012,1,2,0},
[14]={11013,1,2,0},
[15]={11021,1,2,0},
[16]={11022,1,2,0},
[17]={11023,1,2,0},
[18]={11031,1,2,0},
[19]={11032,1,2,0},
[20]={11033,1,2,0},
[21]={11580,1,2,0},
[22]={12001,1,2,0},
[23]={12002,1,2,0},
[24]={12003,1,2,0},
[25]={12004,1,2,0},
[26]={12050,1,2,0},
[27]={12051,1,2,0},
[28]={12201,1,2,0},
[29]={12202,1,2,0},
[30]={12203,1,2,0},
[31]={12204,1,2,0},
[32]={12205,1,2,0},
[33]={12225,1,2,0},
[34]={12211,1,2,0},
[35]={12212,1,2,0},
[36]={12213,1,2,0},
[37]={12214,1,2,0},
[38]={12221,1,2,0},
[39]={12222,1,2,0},
[40]={12223,1,2,0},
[41]={12224,1,2,0},
[42]={12498,1,2,0},
[43]={12501,1,2,0},
[44]={12502,1,2,0},
[45]={12503,1,2,0},
[46]={12504,1,2,0},
[47]={12505,1,2,0},
[48]={12507,1,2,0},
[49]={12508,1,2,0},
[50]={12509,1,2,0},
[51]={12510,1,2,0},
[52]={12511,1,2,0},
[53]={12512,1,2,0},
[54]={12515,1,2,0},
[55]={12517,1,2,0},
[56]={12519,1,2,0},
[57]={12520,1,2,0},
[58]={12521,1,2,0},
[59]={12522,1,2,0},
[60]={12523,1,2,0},
[61]={12524,1,2,0},
[62]={12525,1,2,0},
[63]={12529,1,2,0},
[64]={12531,1,2,0},
[65]={431,1,2,0},
[66]={432,1,2,0},
[67]={433,1,2,0},
[68]={434,1,2,0},
[69]={435,1,2,0},
[70]={436,1,2,0},
[71]={437,1,2,0},
[72]={438,1,2,0},
[73]={439,1,2,0},
[74]={440,1,2,0},
[75]={441,1,2,0},
[76]={442,1,2,0},
[77]={443,1,2,0},
[78]={444,1,2,0},
[79]={401,1,2,0},
[80]={402,1,2,0},
[81]={416,1,2,0},
[82]={404,1,2,0},
[83]={405,1,2,0},
[84]={400,1,2,0},
[85]={20503,1,2,2},
[86]={20504,1,2,2},
[87]={20505,1,2,2},
[88]={20509,1,2,2},
[89]={20510,1,2,2},
[90]={20511,1,2,2},
[91]={20513,1,2,2},
[92]={20514,1,2,2},
[93]={20515,1,2,2},
[94]={20516,1,2,2},
[95]={20517,1,2,2},
[96]={20518,1,2,2},
[97]={20519,1,2,2},
[98]={20520,1,2,2},
[99]={20521,1,2,2},
[100]={20531,1,2,2},
[101]={20533,1,2,2},
[102]={20534,1,2,2},
[103]={20535,1,2,2},
[104]={20536,1,2,2},
[105]={20537,1,2,2},
[106]={20551,1,2,2},
[107]={20553,1,2,2},
[108]={20560,1,2,2},
[109]={20584,1,2,2},
[110]={20589,1,2,2},
[111]={20591,1,2,2},
[112]={20629,1,2,2},
[113]={20630,1,2,2},
[114]={20631,1,2,2},
[115]={20632,1,2,2},
[116]={20633,1,2,2},
[117]={20634,1,2,2},
[118]={20635,1,2,2},
[119]={20636,1,2,2},
[120]={20637,1,2,2},
[121]={20638,1,2,2},
[122]={20639,1,2,2},
[123]={20640,1,2,2},
[124]={20641,1,2,2},
[125]={20642,1,2,2},
[126]={20643,1,2,2},
[127]={20644,1,2,2},
[128]={20645,1,2,2},
[129]={20646,1,2,2},
[130]={20647,1,2,2},
[131]={20648,1,2,2},
[132]={20649,1,2,2},
[133]={20650,1,2,2},
[134]={20651,1,2,2},
[135]={20741,1,2,2},
[136]={20742,1,2,2},
[137]={20743,1,2,2},
[138]={20744,1,2,2},
[139]={20745,1,2,2},
[140]={20746,1,2,2},
[141]={20747,1,2,2},
[142]={20748,1,2,2},
[143]={20749,1,2,2},
[144]={20750,1,2,2},
[145]={20751,1,2,2},
[146]={20752,1,2,2},
[147]={20753,1,2,2},
[148]={20754,1,2,2},
[149]={20788,1,2,2},
[150]={20789,1,2,2},
[151]={20790,1,2,2},
[152]={20791,1,2,2},
[153]={20792,1,2,2},
[154]={20793,1,2,2},
[155]={20794,1,2,2},
[156]={20795,1,2,2},
[157]={20796,1,2,2},
[158]={20797,1,2,2},
[159]={20032,2,2,1},
[160]={20038,2,2,1},
[161]={20036,2,2,1},
[162]={24817,2,2,1},
[163]={24816,2,2,1},
[164]={24810,2,2,1},
[165]={24807,2,2,1},
[166]={20037,2,2,1},
[167]={24803,2,2,1},
			},
		},
	},
	
 },



	
	ar_factory_btn ={apiids_no = '9999,60',},   --星工场
	ar_drawing_btn ={apiids_no = '9999',},   --星装备
	ar_motion_btn  ={apiids_no = '9999',},   --星舞动
	ar_motion_seat ={apiids_no = '9999',},   --星舞动坑位


    --商城推荐
    shop_recommend = {
skinTagsLimits = 
{
    {
            ids = {63},
            apiids = "110,1,81,79,45",
    },
    {
            ids = {78},
            apiids = "999",
    },
},
        rollingCommendSkins =
        {
            {type = 1,id = 30,name = "柳仙儿返场",picUrl = "https://image.mini1.cn/c/20200924/57b03136fdf55c24e2f6db7c6efe8f0a.png",picId = 10023},
            {type = 2,id = {733,732,731,730},name = "山海寻梦",picUrl = "https://image.mini1.cn/c/20200924/4d783111e09091fcec6a66a16e830c77.png",picId = 10024},
            {type = 1,id = 79,name = "巫塔",picUrl = "https://image.mini1.cn/c/20200904/def8c9dc8d8549ad894d746296765ac0.png",picId = 10022},
            {type = 2,id = {719,720,718,717,721,485},name = "蒸汽朋克",picUrl = "https://image.mini1.cn/c/20200820/dd39e0912f04559739f544a54378cd7b.png",picId = 10021},
        },
        groupCommendSkins =
        {
           {
                title = "中秋喜乐，与你共渡",
                version_min = "0.48.0",
                skins = {
                    { type = 1, id = 81, tag = 4 },
                    { type = 1, id = 69, tag = 2 },
                    { type = 2, id = { 733,732,731,730 }, tag = 0 },
                    { type = 2, id = { 725,726,727,728 }, tag = 0 },
                }
            },
           {
                title = "彩虹旋风×龙行世界",
                version_min = "0.46.0",
                skins = {
                    { type = 1, id = 70, tag = 2 },
                    { type = 1, id = 72, tag = 2 },
                    { type = 2, id = { 696,697,698,506 }, tag = 0 },
                    { type = 2, id = { 699,693,694,695,411 }, tag = 0 },
                }
            },
           {
                title = "端午祝福",
                version_min = "0.44.0",
                skins = {
                    { type = 1, id = 69, tag = 2 },
                    { type = 1, id = 70, tag = 2 },
                    { type = 2, id = { 666,667,668,669 }, tag = 0 },
                    { type = 2, id = { 660,661,662,663,664,665 }, tag = 0 },
                }
            },
           {
                title = "童话剧场",
                version_min = "0.42.0",
                skins = {
                    { type = 1, id = 62, tag = 2 },
                    { type = 2, id = { 627,635,636,485 }, tag = 0 },
                    { type = 2, id = { 632,633,634,619,380 }, tag = 0 },
                    { type = 2, id = { 628,629,50,286,505 }, tag = 0 },
                }
            },
           {
                title = "周年梦幻",
                version_min = "0.41.5",
                skins = {
                    { type = 1, id = 60, tag = 2 },
                    { type = 1, id = 40, tag = 2 },
                    { type = 2, id = { 194,624,622,623,618 }, tag = 0 },
                    { type = 2, id = { 619,620,621,503 }, tag = 0 },
                }
            },
           {
                title = "花语幻梦",
                version_min = "0.41.5",
                skins = {
                    { type = 1, id = 59, tag = 2 },
                    { type = 2, id = { 591,592,593,594 }, tag = 0 },
                    { type = 2, id = { 595,596,597,379 }, tag = 0 },
                    { type = 2, id = { 598,600,601,602 }, tag = 0 },
                }
            },
            {
                title = "玲珑送福",
                skins = {
                    { type = 2, id = { 532, 538, 530, 409 }, tag = 0 },
                    { type = 2, id = { 537, 535, 533, 352, 68 }, tag = 0 },
                    { type = 2, id = { 534, 540, 464, 354 }, tag = 0 },
                    { type = 2, id = { 531, 539, 529, 506 }, tag = 0 },
                }
            },
            {
                title  = "初冬之愿",
                skins =
                {
                    {type = 2,id = {525,517,467,513,505},tag = 0},
                    {type = 2,id = {522,515,504,466,360},tag = 0},
                    {type = 2,id = {409,521,518,514,437},tag = 0},
                    {type = 2,id = {523,516,508,434,411},tag = 0},
                }
            },
            {
                title  = "伦敦漫步",
                skins =
                {
                    {type = 2,id = {524,502,520,512},tag = 0},
                    {type = 2,id = {519,438,507,445,503},tag = 0},
                    {type = 2,id = {424,505,510,508,507},tag = 0},
                    {type = 2,id = {423,509,405,387,504},tag = 0},
                }
            },
            {
                title = "古风情怀",
                skins =
                {
                    {type = 1,id = 24,tag = 2,langs = "2,4,5,7,12",version_min = "0.38.0"},--type1皮肤，2avatar后台配置的主题
                    {type = 2,id = {302,361,351,371},tag = 0},--部件ID
                    {type = 2,id = {446,442,352,436},tag = 0},--标签tag无=0，限时=1，热卖=2，特惠=3，典藏=4
                    {type = 2,id = {363,354,375,359},tag = 0},
                }
            },
            {
                title = "童话世界",
                skins =
                {
                    {type = 1,id = 37,tag = 2},
                    {type = 2,id = {385,379,438,392,415,398},tag = 0},
                    {type = 2,id = {394,323,401,396,390},tag = 0},
                    {type = 2,id = {283,284,285,286,292},tag = 0},
                }
            },
            {
                title = "潮流前线",
                skins =
                {
                    {type = 2,id = {193,304,318,311,164,298},tag = 0},
                    {type = 2,id = {415,200,410,421,419},tag = 0},
                    {type = 2,id = {409,305,422,418,437,136},tag = 0},
                    {type = 2,id = {425,382,420,417,412,414},tag = 0},
                }
            },
            {
                title = "长乐未央",
                skins =
                {
                    {type = 1,id = 20,tag = 2},
                    {type = 1,id = 21,tag = 2},
                    {type = 2,id = {470,475,351,277,356},tag = 0},
                    {type = 2,id = {379,469,464,474,324,476},tag = 0},
                }

            },
            {
                title = "万圣惊魂",
                skins =
                {
                    {type = 2,id = {485,494,496,489,499},tag = 0},
                    {type = 2,id = {498,486},tag = 0},
                    {type = 2,id = {491,497,488,500},tag = 0},
                    {type = 2,id = {487,433,408,207,434,472},tag = 0},
                }
            },
            {
                title  = "海滩假日",
                skins =
                {
                    {type = 1,id = 32,tag = 2},
                    {type = 2,id = {35,36,37,38,39,40},tag = 0},
                    {type = 2,id = {41,43,44,45,46,190},tag = 0},
                    {type = 2,id = {213,195,316,80,191},tag = 0},
                }
            },
            {
                title  = "国风荟萃",
                skins =
                {
                    {type = 2,id = {292,473,374},tag = 0},
                    {type = 2,id = {364,350,373,303},tag = 0},
                    {type = 2,id = {68,69,70,71,72,73},tag = 0},
                    {type = 2,id = {63,64,65,66,67},tag = 0},
                }
            },
            {
                title  = "刺客联盟",
                skins =
                {
                    {type = 1,id = 45,tag = 2},
                    {type = 1,id = 46,tag = 2},
                    {type = 2,id = {335,354,369,366,359,326},tag = 0},
                    {type = 2,id = {79,358,368,353,367,68,324},tag = 0},
                }
            },
            {
                title  = "远洋海风",
                skins =
                {
                    {type = 2,id = {308,323,313,303,300},tag = 0},
                    {type = 2,id = {217,309,411,314},tag = 0},
                    {type = 2,id = {86,316,211,217,191},tag = 0},
                    {type = 2,id = {174,194,315,310,218},tag = 0},
                }
            },
            {
                title  = "暖黄革命",
                skins =
                {
                    {type = 2,id = {195,430,205,213},tag = 0},
                    {type = 2,id = {189,204,198,405,218,300},tag = 0},
                    {type = 2,id = {201,203,214,462,327},tag = 0},
                    {type = 2,id = {202,179,182,216,191},tag = 0},
                }
            },
            {
                title  = "职业畅想",
                skins =
                {
                    {type = 1,id = 44,tag = 2},
                    {type = 2,id = {82,83,84,85,86},tag = 0},
                    {type = 2,id = {26,27,29,30},tag = 0},
                    {type = 2,id = {113,114,115,116,117,136},tag = 0},
                }
            },
        },

        skinTags =
        {
            --皮肤分组标签
            {
                title = "热卖",
                id = {81,75,30,80,72,70,69,62,59,29},
            },

            {
                title = "武侠系列",
                id = {20,46,45,8,13,57,43,21,23,24},
            },

            {

                title = "魔法系列",
                id = {33,32,41,39,37,77,79},
            },

            {
                title = "迷萌系列",
                id = {47,4,3,1,26,5,27,61,60,63,55},
            },


            {
                title = "科幻系列",
                id = {51,48,40,42,44,28,68,67},
            },

            {
                title = "冒险系列",
                id = {11,18,19,14,17},
            },

            {
                title = "经典",
                id = {49,36,35,34,6,16,15,7},
            },
            {
                title = "变形金刚",
                id = {74,52,53,58,64,65,66},
            },
            {
                title = "小马宝莉",
                id = {71},
            },
            {
                title = "节日限定",
                id = {31,22,9,50,10,54},
            },
            {
                title = "新春限定",
                id = {25,2,38,12,56},
            },
        },


    },

	open_friendgift = { apiids = '1,110,69,65,64,71,74,62,73,72,70,68,67,66,63,75,76,112,113,77,78,81,79,45,999' }, --商城好友赠送功能开关


--地图模板化开关
templated={
	map_templated_switch = 2,  	--填1全部开 填2仅开白名单 填3全部不开    
    for_learning_only = {},  	--可上传仅供学习地图的白名单 
    buyout = {6666,1106},	--可上传买断制和仅供学习地图的白名单
    official = {1280136988,1154525,1175094554,754443663,1052808151,1026305855,6666,733997332,1124283157,623047860,845164719,1175094554,557477698,1000,1023,782091413,477757,193866135,1987662806,1993602385,744747135,1847228963,535477328,228348274,1046,1454126655,1971590187,1466926862},--可上传官方模板地图的名单/整合包发布权限

    forbidden = 1,				--禁用云服使用二次创作的地图开服 0不禁用 1禁用
	},

--存档数据互通开关
data_communication = {
    switch = 1,			--填1全部开 填2仅开白名单 填3全部不开
    white_list = {523822201,918296141,856757223,952103528,925756319,700096705,1024759701,899993838,1126,630718072,2222,978429425,149314886,276869238,5269274,304843,1078551,2576116,5269274,5564296,12816828,20933993,31196602,40619945,54473067,66732537,70443711,72458055,78740664,82740213,92375007,101863836,123339931,125493798,136682878,139072032,139705252,149314886,165524780,167943318,202734803,243191419,244073994,274496134,276869238,308836469,343841508,391254142,404197159,405195631,414220953,432881311,474960944,523768824,567465206,602649352,697730551,704839260,731528656,925756319,758583605,733997332,1077654877,1088465516,1025167797,937446528,958214999,1035638108,1063634892,1055820437,958497472,958497351,958497663,974128811,977883228,1026025574,1067145837,1067147654,1067144660,917676928,953121534,927077469,917680145,1071333758,993190741,1056337648,1065127220,1071446502,1077650413,1077502997,1077791114,1070500598,1077784511,1080953368,1080823834,1080813820,1051125078,1063589818,981966019,1078373699,1071227074,1087954897,1087921702,1019103946,1055814680,1056128497,1056145887,1055972250,1070726140,1059303653,1063176561,1063172991,711144941,773106570,1057616945,1011534294,918901679,1063170942,1063163943,1063478843,893316052,1063170918,1063815151,717929863,644400740,694900810,770466413,475622289,397547486,493243879,356151799,1063415676,356151799,480918060,1070629499,1070456742,1070629924,1070442903,193866135,555974156,1030403447,328540644},	--存档数据互通功能白名单
    free_quantity = 10000,	--玩家可免费上传游戏数据存档数量
	},
---------------------------------------------------新实名配置
opennewauth = 1,			-- 是否使用新实名配置方案,1:是,0:不是 
	newauthcheck = {
		title = "新版实名认证配置",
		
		--广告方案A-F
		setup_ads_A = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021001},
		setup_ads_B = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021002},
		setup_ads_C = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021003},
		setup_ads_D = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021004},
		setup_ads_E = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021005},
		setup_ads_F = {showpic = "",gift = "22428:1,22429:1,22399:1",url="",id=5101052021006},
		
		--实名制配置字段 触发点-广告方案
		program1 = { triggerid = "1-B,2-B,3-B,4-B,6-B,7-B,8-B,9-B,10-B,11-B,12-B,13-B,14-B"},
		program2 = { triggerid = "1-B,2-B,3-B,4-B,6-B,7-B,8-B,9-B,10-B,11-B,12-B,13-B,14-B"},        
		program3 = { triggerid = ""},
		
		--渠道配置
		appid = 
		{ 
			-- 默认渠道10000，1
			id_10000 = 
			{
				-- 30%新用户使用program1方案，70%新用户使用program2方案
				newuser = "30-program1,70-program2",
				
				-- 100%存量用户使用program1方案
				exgistuser = "100-program1",
				time = "1627981041"
			},
			-- 特定渠道配置
			id_101 = 
			{
				newuser = "30-program1,70-program2",
				exgistuser = "100-program1",
				time = "1624595789"
			},
          

		}
	},
------------全民创造节-----------
active_hottopic={
	date = 1625068800,
	{id = 353454,content="团队竞技训练营",remarks=""},
	{id = 332933,content="模板地图二创",remarks=""},
	{id = 315171,content="打工模拟器",remarks=""},
    {id = 273958,content="突出重围",remarks=""},
    {id = 152272,content="模拟日常生活",remarks=""},
	{id = 177739,content="冰雪狂欢，激燃冬日",remarks=""},
    {id = 172840,content="迷你欢乐大亨",remarks=""},
	{id = 172838,content="欢乐时光",remarks=""},
	{id = 149846,content="进击的土块",remarks=""},


	
	

	

},
------------音乐播放器-----------
music_player = 
    {
        super_uin_list = "",
        black_cid_list = {17922898527442},
        mode = "1,2,3",
        world_type = "4,5",
        default_setting = 2,
        default_allow_insert = 1,
        show_allow_insert = "1,2",
        recommend_list= {314746447,325159330,319362035,303437993,212676452,337922188,305446050,244497931,305351943,310985384,284945036,287872029,324206840,307890882,289284084,270426158,288440146,280652228,246017346},
        new_recommend_list= {314746447,325159330,319362035,303437993,212676452,337922188,305446050,244497931,305351943,310985384,284945036,287872029,324206840,307890882,289284084,270426158,288440146,280652228,246017346},
    },
------------地图派对功能设置-----------
map_party_setting = {
        super_uin_list = "",
},
---------------------------------------------------地图上传详情页面配置
map_upload_page = {
	name_limit = 13,
	desc_limit = 1000,
	addcover = {
		open = 1,
		width_min = 512,
		height_min = 288,
		width_max = 2048,
		height_max = 2048,
		size_limit = 5120,
		tip_type = 1,
	},
	[100] = {
		useful = 0,
		num_limit = 9,
	},
	[1] = {
		useful = 1,
		num_limit = 9,
	},
	[2] = {
		useful = 1,
		num_limit = 9,
	},
	[3] = {
		useful = 1,
		num_limit = 9,
	},
	[4] = {
		useful = 1,
		num_limit = 9,
	},
	[5] = {
		useful = 1,
		num_limit = 9,
	},
	[6] = {
		useful = 1,
		num_limit = 9,
	},
	[7] = {
		useful = 1,
		num_limit = 9,
	},
	[101] = {
		useful = 1,
		num_limit = 9,
	},
}, 

-- 游戏内帧数自动调整相关
fps_setting = {
        fps_down = 25, -- 低于此帧数时降级
        fps_up = 999, -- 高于此帧数时升级
        fps_time = 20 -- 维持秒数
    },

	outman = {
		time = {1622537148,1630399548},
		mapId = {16307990824038,49152631519701,20135965934567,24387152847332}
	},

	gate_name = '21miniwGate2',

--个人中心改版配置
profile_revision = {
	switch = {							-- 个人中心总开关
		apiids_no = "",			        --不可以展示的渠道
		version_min = "1.08.0"			-- 最小展示版本
	},

	purchase_show_coin = 10,				--买展示位金额

	max_show_num = 10,						--最大拥有展示位数量
},

ShopNewestTextTip = {
    switch = 1,                           -- 功能开关：1开启，0关闭 
    apiids_no = "9999",					-- 渠道id    apiids = /apiids_no =
	version_min = "1.07.0",			-- 版本号    version_min = /version_max =
    show ={
     num = 2,
     weight ={"battlePass","fruits","gacha","gift","skin","avatar","horse"},
    },
    fruits = {
		ver = 20211109,					-- 对应的id 			id不同视为新的
		start_time = "2021-11-29 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-12-05 23:59:59",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 43200,        -- 文字提示间隔时间(秒, int)           
              count = 28,       -- 文字提示次数   
              text = "最强音浪更新上线",  --文字提示内容
              countdown = 1638633601,  --倒计时开始时间
              priority = 0,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  
         cd = 43200,        -- 文字提示间隔时间(秒, int)           
         count = 28,       -- 文字提示次数   
         text = "最强音浪更新上线",  --文字提示内容
    },
	-- 皮肤上新
	skin = {
		ver = 20211002,					-- 对应的id 			id不同视为新的
		start_time = "2021-10-20 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-10-31 00:00:00",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 300,        -- 文字提示间隔时间(秒, int)           
              count = 2,       -- 文字提示次数   
              text = "新皮肤上线",  --文字提示内容
              countdown = 1634745601,  --倒计时开始时间
              priority = 1,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  	
	},
	-- avatar上新
	avatar = {
		ver = 20211002,					-- 对应的id 			id不同视为新的
		start_time = "2021-10-20 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-10-31 00:00:00",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 300,        -- 文字提示间隔时间(秒, int)           
              count = 2,       -- 文字提示次数   
              text = "新定制装扮系列",  --文字提示内容
              countdown = 1634745601,  --倒计时开始时间
              priority = 1,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  
	},
	-- 坐骑
	horse = {
		ver = 20211002,					-- 对应的id 			id不同视为新的
		start_time = "2021-10-20 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-10-31 00:00:00",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 300,        -- 文字提示间隔时间(秒, int)           
              count = 2,       -- 文字提示次数   
              text = "坐骑更新",  --文字提示内容
              countdown = 1634745601,  --倒计时开始时间
              priority = 1,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  
	},
	-- 扭蛋
	gacha = {
		ver = 20211002,					-- 对应的id 			id不同视为新的
		start_time = "2021-10-20 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-10-26 12:00:00",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 300,        -- 文字提示间隔时间(秒, int)           
              count = 2,       -- 文字提示次数   
              text = "扭蛋产出更新",  --文字提示内容
              countdown = 1634745601,  --倒计时开始时间
              priority = 1,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  	
	},
	-- 礼包
	gift = {
		ver = 20211002,					-- 对应的id 			id不同视为新的
		start_time = "2021-10-20 00:00:00",  	-- 开始时间(string)  	example "2021-08-20 23:59:59"
		end_time = "2021-10-28 00:00:00",		-- 结束时间(string)  	example 同上
        contents = {         -- 提示内容配置  
              cd = 300,        -- 文字提示间隔时间(秒, int)           
              count = 2,       -- 文字提示次数   
              text = "商城礼包更新-字数比较多情况",  --文字提示内容
              countdown = 1635231600,  --倒计时开始时间
              priority = 1,  -- 优先级：1优先展示文字，0优先展示倒计时
                },  
	},
},



 --个人中心-创作者中心屏蔽开关
	PlayerCenterCreatorSwitch = {
		apiids_no = "999,5,21,7,52,36",
        version_max = "2.0.0"
	},
	--地图下载时是否强制请求一次地图信息
	forceReqMapInDownload = 0,
	--2.0导流配置
	diversion = {
		onshow  = 0,							--0代表入口关闭,1代表入口开启

		apiids  = "999",						--渠道控制
		
		version_min = "1.7.2",  				--版本号控制

		task = {
			[1] = {
					name = '登陆触发运营消息',
					content = '花光迷你币？这个地图你玩过吗？来迷你基地，看看【大家都在玩】什么？',
					weekly = 1,
					event = 1,
					target = 1,
			},
			[2] = {
					name = '最近玩伴升级邀请',
					content = '和你一起玩过游戏的 XXX 向你发出邀请，前往迷你基地一起玩！',
					daily = 1,
					event = 2,
					target = 1,
			},
		},
		urlTab = {
			dzgdw 	= "https://sen-access.mini1.cn/r/zB", 	--固定位
			dzyqxx 	= "https://sen-access.mini1.cn/r/JB", 	--游戏邀请消息
			dzdsxx	= "https://sen-access.mini1.cn/r/EB", 	--运营消息
			hyxx	= "https://sen-access.mini1.cn/r/BB",	--好友消息
			hyyq	= "https://sen-access.mini1.cn/r/FB",	--游戏邀请
			zjwb	= "https://sen-access.mini1.cn/r/XB",	--最近玩伴
			hysq	= "https://sen-access.mini1.cn/r/2B",	--好友申请
			jqqx	= "https://sen-access.mini1.cn/r/KB",	--进群申请
		},
	},

--哪些渠道不显示向父母求助按钮
Askparents_appid_no  = {31,52,21,36},

    --向家长求助使用方案，两个选项，old就是朱兴龙那一套老方案点击发送到微信中，new就是罗文琦的那套新方案打开一个h5页面，在h5页面里面做引导
    Askparents_programme = 'old',

--是否启用家长守护模式，false就是不启用，那么即使在迷你守护中添加了时长和充值限制，APP也不会真的去限制他
parents_guard = true,

   --找回账号链接
     find_account_link   = 's4_https://h5.mini1.cn/act/c5m/account-appeal/#/home?openBrowser=3&portrait=1',  
   --找回账号方案
   find_account_option_new_apiids = {apiids = "7,12,13,36,1,132,131,130,991,28,59,119,992,58,57,56,55,114,97,96,95,118,117,299,94,93,92,88,84,83,82,116,81,54,80,91,129,87,79,402,128,78,77,90,113,112,410,102,76,89,86,85,125,126,127,110,75,63,66,67,68,70,72,73,303,62,74,71,64,65,124,69,345,24,22,61,302,60,123,399,199,51,52,99,53,109,122,121,999,200,101,100,50,49,47,45,44,43,42,41,40,39,38,37,36,35,34,33,32,30,29,20,19,18,17,16,15,14,12,11,10,9,8,6,4,2,1,9999,5,7,31,13,3",
	version_min = "1.08.5",
},
  
    --忘记密码开关
    forgotPwd_option_new_apiids={
         appids_no="21,36",
       version_min="1.08.5"
        },
    --忘记密码H5页面
   forgotPwd_h5link = 's4_https://h5.mini1.cn/act/c5m/account-appeal/#/password?openBrowser=3&portrait=1',
    
    --账号申诉开关
   complaint_option_new_apiids={
         appids_no="21",
       version_min="1.08.5"
        },
    -- 账号申诉H5页面
    complaint_account_link = 's4_https://h5.mini1.cn/act/c5m/account-appeal/#/appeal?openBrowser=3&portrait=1',

   --哪些渠道要开启人脸认证，以及人脸认证最大可尝试次数，超出次数依旧没有认证成功会直接不让登陆
   face_detect_appid_yes = {},
   face_detect_Maximum = 5,
   -- 人脸识别是否开启abtest，0是关闭ab测试，开启的渠道都要人脸识别，1是开启ab测试，只有一部分需要人脸识别
    face_detect_abtest = 1,
   --渠道号控制
	face_detect_ios_version_min = '1.8.0',
	face_detect_android_version_min = '1.8.0',

      --隐私协议版本号，每次法务更新了隐私协议之后都需要更新，命名规则：年+月+日+时
      privacy_agreement_version = '202609151900',


limit_rule_login_open = 1, -- 登录配置开关
limit_rule_count_down=30,--防沉迷弹窗关掉倒计时，默认30秒 
limit_rule_login = {
	tips_msg = "亲爱的冒险家，根据国家游戏防沉迷规定，18岁以下的未成年人仅能在法定节假日和每周五、周六、周日20:00 ~ 21:00玩游戏。",
anti_addiction_link = {
  --哪些渠道不显示查看我的实名信息按钮
        show_myRealName_information_appid_no = {36,31,13,21}, -- 括号里面是不显示的渠道
	-- 防沉迷弹窗不显示迷你编程的深度链接的有哪些渠道，审核状态填写5,7,12,13,36，运营状态全都删除
 anti_addiction_minicodeDeeplinlk_appid_no ={36,13,21,6,7,12}, 
	--防沉迷弹窗不显示迷你基地的深度链接的有哪些渠道，审核状态填写5,7,12,13,36，运营状态全都删除
	anti_addiction_minichatDeeplinkt_appid_no = {31,21,36,13,44,11,28},
	--配置弹窗的中的内容，以及哪些文字需要使用特殊颜色显示，以及跳转地址
	minicode_meg = "您已被认证为未成年玩家，在上述时段之外不能进入游戏，请合理安排游戏时间，保证您的身心健康。",
	minichat_meg = "",
	minicode_meg_link_phone = "https://www.mini1.cn/official-service-center/#/?openBrowser=3",
	minicode_meg_link_windows = "https://www.mini1.cn/official-service-center/#/?openBrowser=3",
	minichat_meg_link = "",
    --https://sen-access.mini1.cn/r/y
},
	limit_rule = { -- 防沉迷时长限制规则列表
		apiid_no = {5,7,12,31,36,85,86,299,76,2,58,13,57,61,44,29,121,6},--审核期间和运营期间配置一样	
		apiid_priority_game = {13},  -- 优先使用游戏的实名进行防沉迷，如果没有再使用渠道的年龄来防沉迷
		[1] = {
            login_min_age_60 = 13, -- 60抖音云渠道小于13岁，不让登录（特殊的）
			login_min_age_60_tips = '亲爱的冒险家，根据国家法律规定，14岁以下未成年人玩游戏需经家长同意，祝开心生活，健康成长。', -- 60抖音渠道≤13岁不让登陆文案描述

			-- 常规渠道登陆限制
			age = {min=0,max=17},
			-- 每天的禁止登录时段
			allow_time = {
				[1] = {min='20:00',max='21:00'},
			},
			-- 每周可以登录的日期
			allow_week_day = {5,6,7},
			-- 指定节假日允许登录
			allow_day = {'2026-10-01','2026-10-05','2026-10-06','2026-10-07'}, 	
			-- 不允许登录的日期
			not_allow_day = {'2026-09-20','2026-10-10'},
		},
	},


		-- 指定渠道登录限制，例如字节云，在配置的时候需要注意，上面的要配置，这里的也要配置，字节比较严，他直接不允许13岁及其以下孩童进入游戏
		appoint_apiid_60 = {
			age = {min=14,max=17},
			-- 可登录时间段
			allow_time = {
				[1] = {min='20:00',max='21:00'},
			},
			-- 每周可以登录的日期
			allow_week_day = {5,6,7},
			-- 指定节假日允许登录
			allow_day = {'2025-10-01','2025-10-02','2025-10-06','2025-10-07','2025-10-08'}, 
			-- 不允许登录的日期
			not_allow_day = {'2025-09-28','2025-10-11'},
},
	-- 登录版本限制
	version_rule = {
		appoint_apiid = {
			[5] = '1.2.0', --  鸿蒙渠道版本号小于等于1.2.0无法继续使用，后续维护的人注意，这里是一个数组，可以继续增加其他渠道
            [7] = '1.7.9', --  华为渠道，1.7.9版本以及以下的版本无法登录
            [500] = '0.1.0', -- studio最低版本是这个，
			[299] = '0.1.0', -- 299最低版本是这个，
		},
		min_version = '1.4.0', -- 其他渠道版本号小于等于1.4.0无法继续使用
		tips_msg = '版本过低，请前往应用商店升级至最新版本',
	},
},

 -- 服务器的防沉迷
    limit_rule_login_server = {
        white_uin = {1182270234,1537137067}, -- 加白服务器防沉迷的迷你号
		apiid_no = {}, -- 哪些渠道不使用任何防沉迷
		apiid = {110,1}, -- 哪些渠道使用迷你世界的防沉迷 
        apiid_strong_channel = {13,7,12,36,58,57,2,44,121,6,61},-- 强渠道，强渠道防沉迷，必须能获取到渠道的实名信息，如果获取不到渠道的实名信息，将弹出迷你世界的实名并进行防沉迷 
        channel_apiid = {121,2}, -- 哪些渠道使用渠道防沉迷+迷你世界的防沉迷
		gray_rate = 100, -- 灰度百分比
        gray_rate_2 = 50, -- 4399灰度百分比
        age = {
            min = 0,
            max = 17
        }, -- 防沉迷的年龄限制
        allow_time = {
            -- 防沉迷的时间限制
            [1] = {
                min = '20:00',
                max = '21:00'
            }
        },
        -- 每周可以登录的日期
        allow_week_day = {5,6,7},
        -- 指定日期允许登录
        allow_day = {'2026-10-01','2026-10-05','2026-10-06','2026-10-07'},
        -- 不允许登录的日期
        not_allow_day = {'2026-09-20','2026-10-10'},

        login_min_age_60 = 13, -- 60渠道小于13岁，不让登录
    },


--防沉迷充值 迷你世界
limit_rule_recharge_open = 1, -- 充值配置开关
limit_rule_recharge = {	
	limit_rule = { 
		apiid_no = {5,7,12,31,36,85,86,76,121,13,2,58,57,61,44,29,121,6}, --审核期间和正常运营期间都是一样的
	pay_min_age = 7, -- 小于等于该岁数的无法支付任何额度
		pay_min_age_tips = "亲爱的冒险家，根据国家游戏防沉迷规定，不得向不满8周岁的用户提供充值服务。",     
 -- 提示语句
       day_recharge_open=0,--按日累计充值上限开关，默认关闭限制
       limit_all_apiid_open = 1, -- 全渠道充值限制开关,1是开，0是关
	   limit_all_apiid = { -- 全渠道最多每月只能充多少钱
				amount = 50000,
			},
       limit_top_single = { --单个渠道最多每月只能充多少钱
				[7] = 5000, -- 华为渠道限制最高充值
			}, 
	   limit_channel_repay = {--强渠道未成年充值限额（包括直充、web直充、代付、充值卡充值）
				[1] = {
					age = {min = 0, max = 17},
					pay = {once = 100, day_recharge = 400, amount = 400}
				},
			},        
		[1] = {
			-- 原则，最简化，只包含年龄范围，每月的充值额度
			age = {min=8,max=15},
			pay = {once =50,day_recharge=100,amount =200},
		},
		[2] = {
			-- 原则，最简化，只包含年龄范围
			age = {min=16,max=17},
			pay = {once = 100, day_recharge=200,amount = 400 },
		},
        [3] = {
			-- 原则，最简化，只包含年龄范围
			age = {min = 18,max = 200},
			pay = {once =10000,day_recharge=5000,amount = 50000 },
		},
	},
	special_limit_rule = { -- 防沉迷规则列表
		apiid_no = {}, -- 防沉迷登录包含的渠道号(哪些渠道部做限制)
		pay_min_age = 4, -- 小于该岁数的无法支付任何额度
		[1] = {
			-- 原则，最简化，只包含年龄范围，每月的充值额度
			age = {min=0,max=17},
			pay = {once = 20, amount = 100},
		},
	},
},


--versionmax要比线上正在运行的版本号大一点才能生效
   qq_binding = { apiids = '1,4,9,10,14,15,16,18,20,22,24,28,29,30,32,33,35,37,38,39,40,41,42,43,47,49,50,51,53,54,58,59,60,61,62,63,64,65,66,67,68,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,89,90,91,92,93,94,95,96,97,99,100,109,110,112,113,114,116,117,118,119,122,123,124,125,126,127,128,130,131,132,199,200,299,302,303,345,399,402,410,991,992,999,5,11,45,34,8,17,88,52,55,57', version_max = "1.63.99",

versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""

}
},
     wx_binding = { apiids = '1,4,9,10,14,15,16,18,20,22,24,28,29,30,32,33,35,37,38,39,40,41,42,43,47,49,50,51,53,54,58,59,60,61,62,63,64,65,66,67,68,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,89,90,91,92,93,94,95,96,97,99,100,109,110,112,113,114,116,117,118,119,122,123,124,125,126,127,128,130,131,132,199,200,299,302,303,345,399,402,410,991,992,999,5,11,45,34,8,17,88,52,55,57', version_max = "1.63.99",

versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""

}
},
--QQ登录
     QQ_Entry_Option={apiids = '1,4,9,10,14,15,16,18,20,22,24,28,29,30,32,33,35,37,38,39,40,41,42,43,47,49,50,51,53,54,59,60,62,63,64,65,66,67,68,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,89,90,91,92,93,94,95,96,99,100,109,110,112,113,114,116,117,118,119,122,123,124,125,126,127,128,130,131,132,199,200,299,302,303,345,399,402,410,991,992,999,1,94,63,96,92,65,33,70,71,73,67,50,78,79,95,80,83,72,90,64,74,75,81,68,999,5,45,34,88,52,55,57,69,',
 version_max = "1.63.99",
versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""

}

},
--微信登录
     WeChat_Entry_Option={apiids = '1,4,9,10,14,15,16,18,20,22,24,28,29,30,32,33,35,37,38,39,40,41,42,43,47,49,50,51,53,54,59,60,62,63,64,65,66,67,68,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,89,90,91,92,93,94,95,96,99,100,109,110,112,113,114,116,117,118,119,122,123,124,125,126,127,128,130,131,132,199,200,299,302,303,345,399,402,410,991,992,999,1,94,63,96,92,65,33,70,71,73,67,50,78,79,95,80,83,72,90,64,74,75,81,68,999,5,45,34,88,52,55,57,69', 
version_max = "1.63.99",

versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""

}
},

--登录页账号管理
     login_btn = {
                 apiids_no = '31,52,121,101,102,122,126',
                 version_max="1.63.99",
               versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""
		}
},

   -- 游戏内账户管理入口，替换xml的AccountOpBtn
    account_setting_show_switch = {
        apiids_no = '',--加上即为不显示渠道
        version_max = "1.63.99",--等于低于这个版本号才有开关
		versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""
		}
    },
    --账号安全入口屏蔽
     show_acc_login_btn = { apiids_no="9999", version_min="1.07.0" },

    --新版本登陆页面的账号管理按钮，这个version_min在任何情况下都不需要去修改
     login_btn_new = {apiids_no = "",version_min="1.04.6"},
     --哪些渠道不显示切换账号按钮 
     Switch_other_accounts = {
apiids_no = "31,60", 
version_max = "1.63.99",
versions_no
 = {			-- 当前关闭/打开的版本
			versions ="",
			apiids = ""
		}
},
      --哪些渠道不显示账号找回按钮 ，不可以默认空数值，否则会以为你是不想要入口了！！1
       Account_Retrieval = { apiids_no = "999", version_max = "1.63.99",
versions_no
 = {			-- 当前关闭/打开的版本
			versions ="",
			apiids = ""
		}
},  
      --哪些是强渠道，该策略会影响到默认设置
       Strong_channel = {7,12},


      --充值前检测email绑定，现在这个功能已经弃用了，以后都不需要再调整了，备注时间2021年11月18日，罗文琦
      check_bind_email_recharge = { apiids = '999', },


    firstpay = {
        version_min = "1.6.0",
		icon = "https://webpicture.mini1.cn/20221214/182411041019b6-e637-54e2-876f-ad057188be14.gif",	-- 图标路径
		iconName = "累充奖励", --图标名字
    }, -- 主界面首充/续充入口开关

    friend_pay = { apiids="1,110,45,13" },  --好友代付



    qq_share = {
       qq    = { apiids_no = '56,52,60,36,21,61,68,6',version_min='0.45.5'},
       qzone = { apiids_no = '56,52,60,36,21,61,68,6',version_min='0.45.5'},
       wx = { apiids_no='56,16,54,36,11,52,60,21,61,6',version_min='0.45.0'},
        wb    = { apiids_no ='9999,52,60,36,21,61,6',version_min='0.32.1'},
        wxfriends = { apiids_no = '56,16,13,54,36,11,52,60,21,61,68,6',version_min='0.32.1'},
        minifriends = { apiids_no = '9999',version_min='0.32.1' },
        posting = { apiids_no = '',version_min='0.32.1' },
wx_wb_pub = { apiids_no ='6,7,36,31,21,58' },
 --运营状态 是否在分享图片上显示二维码
        show_QR_code = {apiids = '132,131,130,991,28,59,119,992,58,57,56,55,114,97,96,95,118,117,299,94,93,92,88,84,83,82,116,81,54,80,91,129,87,79,402,128,78,77,90,113,112,410,102,76,89,86,85,125,126,127,110,75,63,66,67,70,72,73,303,62,74,71,64,65,124,69,345,24,22,302,123,399,199,51,99,53,109,122,121,999,200,101,100,50,49,47,45,44,43,42,41,40,39,38,37,35,34,33,32,30,29,20,19,18,17,16,15,14,11,10,9,8,6,4,2,1,999,5'},
    },

	-- 渠道号实名限制登录,拿不到渠道实名信息则强制退出到登录页面
	limit_rule_channel = {
		apiid = {7},
	},


--可下载存档数配置
	downArchiveMaxNum = 100,


-- 迷你世界创作用户引流
miniedu_remindcfg = {
	-- 是否打开关闭弹窗
	openwindow = 1,
	
	-- 不生效渠道
	ignore_channel = {}, 

	-- 开放游玩结束前n分钟
	remain_time = 5,
	
	-- 弹窗的中的内容
	msg_content = "时间快到了，来「迷你编程」随时随地创作吧！还有免费官方教程助你成为编程创作大神！",
	
	-- 迷你编程下载落地页 
	links_data = {	
		link_phone = " https://course.miniaixue.com/activity?id=hanjia2&fromType=1058&utm_source=%E8%BF%B7%E4%BD%A0%E4%B8%96%E7%95%8C&utm_medium=cpm&utm_term=%E5%88%9B%E4%BD%9C%E8%80%85%E6%8F%90%E7%A4%BA%E5%BC%B9%E7%AA%97&utm_content=%E8%B7%91%E9%85%B7%E5%9C%B0%E5%9B%BE%2B%E8%B6%85%E8%83%BD%E5%AE%9D%E8%97%8F&utm_campaign=20220107-%E5%B8%B8%E8%A7%84%E5%BC%95%E6%B5%81-%E8%BF%B7%E4%BD%A0%E4%B8%96%E7%95%8C-%E5%88%9B%E4%BD%9C%E8%80%85%E6%8F%90%E7%A4%BA%E5%BC%B9%E7%AA%97-%E5%AF%92%E5%81%872-1058&_channel_track_key=m09sVNKR?openBrowser=1",
		link_windows =  "https://miniaixue.com/?openBrowser=1",
	}
},


--跳舞厅
music_config = {
	players_type = 0, --0:所有用户 1:开发者 2:工作室用户
	--creator_level = 3,
	players_look = 1, --0:不可以看到, 1:可以
--super_uin_list="1136400041,1226771348,400415944,842180093,1058088715,874216562,302015213,508282737,1271888865,418062998,123333474,15477421,900339071,228348274,1431268310,1166541129,1271888865,418062998,123333474,15477421,900339071,1281546710,1345319556,1126,1004,1002,1182271222,1402057358,1402174841,2222", 
},

--跳舞厅预点歌入口
presetmusic_config = {
	uin_list = "1402057358,1402174841,1014",
},

	--钢琴自动演奏
	piano_demo = {
		players_type = 0, --0:所有用户 1:开发者 2:工作室用户
		version_min = "1.13.0",
		autoPlay_time = "8", --单位秒
	},

----------开发者商店商品允许配置广告次数白名单------
developstore_ad_input_num = {
    uin_list = "1683057638,644583431,228348274,965667731,",
    maxTime = 2,
},

----------开发商商店皮肤商品-----------
--商店配置配置皮肤白名单
        Wares_avatar = {
        --uin_list = {1592072730,1280136988,1154525,1271257006,493508306,228348274,1445471098,1369657518,1286493493,1292427516,1292408153,558426242,1619931011,1190283800,1248778959,965667731,1080218912,1226732651,1272709445,1100290062,1097564081,1426845612,1271257006,731528656,1253158044,1177736958,1261046217,1248778959,1248778959,1292427516,1226732651,1286493493,1698546233,965667731,1194153668,1216381578,1788169600,1088891729,1157789199,1188717234,1369657518,1216381578,1248778959,1253158044,123339931,123339931,1055206814,1114997155,1591711308,1445471098,1182271377,1188717234,366109162,1463162618,965667731,1183107198,1194153668,1287432977,366109162,1619931011,1248778959,965667731,864185050,1292419401,731528656,731528656,1035287944,1247899919,864141360,965667731,1591711308,206149748,730134196,1194153668,1265866377,965667731,911211,1292427516,1369657518,1194153668,1316409178,792399802,1194153668,1248537204,1426845612,731528656,741919,1030445648,1055206814,1182271377,1591717504,792399802,1226709522,1055206814,1205137476,965667731,1248589777,1177736958,864185050,1463162618,1698546233,1330525012,731528656,731528656,67484974,1274168848,206149748,730134196,1216381578,1183107198,1183107198,1236330631,1262683741,1316409178,1286493493,1247466321,731528656,1247899919,1024759701,1024759701,276869238,730134196,731528656,730134196,1603590613,1067606927,1216381578,1055206814,731528656,1067607004,775033736,965667731,1216381578,1226732651,1292408153,775033736,414220953,1292427516,1194153668,864141360,1698546233,1286678362,1088300090,864141360,1100290062,1055206814,1591715616,1080218912,1080218912,1206635376,811311,1262683741,1238186092,1227096641,1286493493,5269274,730134196,1055206814,965667731,731528656,366109162,730134196,1253158044,1292419401,1055206814,911211,206149748,1053755629,1292419401,1385200331,1296043965,1216381578,1114997155,1192577805,1114997155,538068245,1132276897,1055206814,1591711308,1067606927,965667731,1071340785,1194153668,1055206814,775033736,1080210103,965667731,730134196,1055206814,731528656,1247398142,730134196,1035287944,864141360,1199831602,206149748,784363540,119457934,1248778959,1071340785,123339931,1665588613,741919,1055206814,1194153668,1216381578,1316409178,775033736,123339931,775033736,276869238,1157789199,1055206814,731528656,1253270532,557477698,782091413,1201977464},
        --mapid_list= {72756974342514,38445505424540,30340729197856,26955223527676,12946584251595,11189672703868,88838891886822,19131064473372,30040228000875,35588592522962,3519023686522,23670836025262,59542501281966,59572566053038,59589745922222,43685398861109,64593305592060,56978328556889,72078699587714,20037642366851,4425006598680,3557481700047,17524656851480,33111093168664,5288295025176,24782001917865,70631519274133,73565401823352},
        },
--仓库皮肤页签的白名单
        Warehouse_avatar = {
        --uin_list = {1592072730,1280136988,1154525,1271257006,493508306,228348274,1445471098,1369657518,1286493493,1292427516,1292408153,558426242,1619931011,1190283800,1248778959,1253270532,557477698,782091413,1201977464},
        --mapid_list= {72756974342514,38445505424540,30340729197856,26955223527676,12946584251595,11189672703868,88838891886822,19131064473372,30040228000875,35588592522962,3519023686522,23670836025262,59542501281966,59572566053038,59589745922222,43685398861109,64593305592060,56978328556889,72078699587714,20037642366851,4425006598680,3557481700047,17524656851480,33111093168664,5288295025176,72182469155535,33845307960211,30340729197856,30040228000875,17520444309829,10820122908686,95452450750385,5571999428524,23670836025262,45471550291408,38445505424540,46713242048254,74102331804105,64241074625231,64988398934735,64249708208380,33609345823851,43685398861109,41976413930041,32183155616659,3780765374148,65417863266954,90921950858624,11013385038673,35159760074255,31856961151666,59542501281966,25169724736138,70743655111375,38707498429596,82214387319963,81664631506075,77593934376350,38969353273763,16361122141772,3519023686522,70979811805073,31796831609522,15951874646506,87081925089018,33746523712403,12241839900798,21192562792132,90848435677969,16226752553450,38579016183683,3557481700047,32114436139923,34609710656218,56553126805833,18086838812112,18112608615888,78079245761928,68965537771791,43465933176880,33351386721171,16275222795852,86870214678644,18129787090612,19100913718980,60882427287177,33819538156435,60447370635115,64593305592060,59572566053038,17571905361604,14617090117466,74758993153978,18151725946564,31182711106164,5627834003372,45703478525392,8650064876063,12237392271952,76945394314654,70923977230225,67853485059712,99223126871994,11202501417490,77164437646750,49921610018884,32200335485843,33068201801681,46416889304830,35185236273882,42199516845818,14299644674617,97797735854932,66486825270736,4836864703952,9904262069550,84792518526480,86702710954100,75111118206644,65538122351242,12216070097022,12353509050494,2844504680583,35722505684573,14466766262106,44617406764341,37242908889937,41485820640720,70241143058703,42963582621589,12928876320661,83816563650678,99605316695732,99145756589520,18104017286836,43226154457557,97359386272655,68153757434506,77108603071902,45415715716560,19547463771100,33909541835656,33677804235667,65615431762570,31895653872747,56978328556889,74093255857032,16239685567129,64236823306492,24542637283012,45342833885232,14295349707321,64601889777498,12512328033338,43221120041008,10802943039502,77516624965022,36087906936608,31165362918688,28674281887008,40403963988848,21878564217135,44892260861533,18911979190380,99734662677057,44535802385717,58536114546458,55955564066484,77280401763742,30576837847955,18447616064976,82369248911850,31547264923316,38814872611996,56991213470025,77508035030430,58226872543083,98264762914932,17069253789933,56428572754249,23099719318219,16691538956221,65465107907210,39042367717795,16498161961741,38934993535395,69136626631957,44582892809377,77297581632926,32535968978508,97277781894031,32170270714771,94606315969777,40751843858116,77293286665630,74174860235656,29494620631735,31040694315923,12400300717748,77336236338590,49294071184848,34541374392574,56062938248884,76387028647304,45759445712944,53473542666802,86290394093684,6013738577940,27878752176270,67638393756367,93949185973489,80681083995291,60655193742725,18408230572575,26372154404254,40743253923524,65357733724810,48233799143258,74157680366472,81540077454491,61212648936328,86513803112566,35164055041551,77005523856798,74810471890384,24782001917865,70631519274133,73565401823352},
},

--全面云服测试快速匹配房间时，走一键云服接口的超时时间
allCloudABOneKeyRentTime = 15,

--聊天气泡
chat_bubble_config = {
	open = {},
},

--游戏人数上限
maprule_teamset = {
   
},
-- 截图弹出分享开关
	snapshot_switchs = {
		apiids_no = "36,21,61,68"
	},

--地图传送道具
cportal_config= {
	players_type = 1, --0:所有用户 1:开发者 2:工作室用户
	creator_level = 1,
	players_look = 1, --0:不可以看到, 1:可以
	super_uin_list= "1127,228348274,1091437957,1118,1103,1002,1004,1103,1126,1234,1014,1005,1015,1073936555,1454148318,845164719,982616035,149314886,1214217160,1317320850,1229411261,1211346315,1167326364,1182684703,1213845791,731528656,57916222,864141360,864185050,864150166,792399802,730134196,775033736,57916222,328540644,1451154369,1009,5269274,328540644,57916222,5269274,623459,49190752,1271257006,493508306,1024759701,1025167797,1182684703,1167326364,1213845791,1183107198,1206635376,1260463217,1261943386,1172998159,1199599214,1205137312,1205137476,414220953,1053755629,1055206814,1609009803,1114997155,1316409178,1287432977,1187333091,1522194317,1201977464,1521913132,1186894799,731528656,1238186092,1236330631,1580782200,1580787926,1580902672,1194153668,1272709445,1272657547,1272705906,1286554897,276869238,571147736,1086145099,811311,911211,588988,962767,106458375,864141360,864185050,792399802,864150166,1479101484,1682140943,1611128847,1606580576,1657712110,1445471098,304843,139705252,101863836,393704994,49190752,1479101377,1111,254905544,586313211,1006299126,264992774,198374065,590769418,1103,1205301304,276149488,1267603566,85705371,1769944901,1226732651,1226783998,1226709522,1226712684,1226713081,1248996989,1234353148,1147875382,1077309849,1192248888,1188717234,1192980047,507331,1026305855,1788313804,1023", 
},

commentConfig = {
	--新旧开关
	feedback_channel = {
		
	},
	--评论最大数
	max_length = 300,
    report_time = 5,
    emoticon = 1,--评论区表情包,1为开启 0为关闭
	--	老的过滤时间
    old_time = 1664121600,
	--	新输入方式开关,1为开启 0为关闭
	newinput = 0,
	--	新输入方式渠道开关
	newinput_switch = {
	apiids = '45',
}

},
-- 地图上传界面的跳转话题配置
-- text url_xx 任何一个没配 都不会显示
upArchiveTopicCfg = {
    -- apiids = "110,1,999",                 -- 总开关 (开启的渠道 注释全开)
    version_min = "1.7.0",                  -- 最小版本号
    url_mb = 's4_https://sso.mini1.cn/ssourl/#/transit?url=https://wss.mini1.cn/category/1/detail/1206/info',
    url_pc = 's4_https://sso.mini1.cn/ssourl/#/transit?url=https://wss.mini1.cn/category/1/detail/1206/info',

    text = "创作对战地图，投稿赢超多福利！",                -- 文本
},

-- 登录错误后，是否上报日志，配置成true 表示登录失败上报错误日志
login_error_report = true,

-- 账号密码错误弹出输入密码弹框开关
account_password_input_pop = {
	apiids = "9999,1,999,12,2,121,5,7,12,36,31,9999,1,999,12,132,131,130,991,28,59,119,992,58,57,56,55,114,52,97,96,95,118,117,299,94,93,92,88,84,83,82,116,81,54,80,91,129,87,79,402,128,78,77,90,113,112,410,102,76,89,86,85,125,126,127,110,75,63,65,66,67,68,69,70,72,73,303,62,74,71,64,65,124,69,345,24,22,61,302,60,123,399,199,51,99,53,109,122,121,999,200,101,100,50,49,47,45,44,43,42,41,40,39,38,37,36,35,34,33,32,30,29,20,19,18,17,16,15,14,13,12,11,10,9,8,6,4,2,1,5,7,31,13,21,3",
	version_min = "1.09.0"
},

-- 新版账号手机一键登录开关-闪验
account_mobile_quick_login = {
	apiids = "999,1,69,94,63,96,92,65,33,70,71,73,67,50,78,79,95,80,83,72,90,64,74,75,81,68",
	version_min = "1.11.0"
},

 -- 新版账号手机登录开关
    account_mobile_login = {
        apiids = "999,17,8,1,69,94,63,96,92,65,33,70,71,73,67,50,78,79,95,80,83,72,90,64,74,75,81,68,10,49",
        version_min = "1.15.0"
    },

-- 新版登录开关（loading中下拉配置）
newLoginCfg = {
	accessAppids = {999,31,12,36,58,7,13,57,2,17,8,1,69,94,63,96,92,65,33,70,71,73,67,50,78,79,95,80,83,72,90,64,74,75,81,68,10,49,44,61,21,3,55,35,15,34,51,93,11,114,110,115,112,120,134,135},               -- 新版登录总开关 (开启的渠道,,兜底为代码里accessAppids)
	defaultStrongAppids = {2,7,12,13,36,58,57,44,61},		-- 1221废弃了，新版登录强制渠道兜底开关 (代码里还有一份)
    channel_bind = {					        -- 新版渠道绑定开关
		switch = {
			apiids = "999",
		},
        max_bind_num = 3,                      -- 最大绑定数量
		bindDlgShows = {						-- 绑定界面弹出开关
			apiids = "999,12,36,58,7,13,2,57,44",
		},
        auto_quick_login = { -- 自动快速登录开关
                apiids = "57"
            }
     },
	openLog = {								    -- lua日志开关
        apiids = "",
     } ,
	new_login_2 = { -- 登陆二期开关
            apiids = "1,999,11,78,83,50,80,95,84,82,92,96,94,69,44,21,3,55,35,15,34,51,93,114,110,115,112,120,134,135,67,71",
	   versions = {  -- 渠道开启前提下，最小版本控制(版本批量控制)，大于等于开启--注意，同版本号不可以配置两行数据
				["1.15.0"] = {1},
				["1.16.0"] = {999},
                ["1.18.1"] = {11,78,83,50,80,95,84,82,92,96,94,69,67,71},
	            ["1.30.1"] = {44},
                ["1.31.0"] = {21,3,55,35,15,34,51,93},
                ["1.32.0"] = {114,110,115,112,120,134,135},
               
			}
        },
	regist_switch = {   -- 注册入口开关
			apiids = "1,999,77,114,110,115,112,120,134,135",
		},
-- [LoginManager.WAY_PASSWD]       = 1,
        -- [LoginManager.WAY_PHONE]        = 3,
        -- [LoginManager.WAY_QQ]           = 4,
        -- [LoginManager.WAY_WECHAT]       = 5,
        -- [LoginManager.WAY_KUAISHOU]     = 6,
        -- [LoginManager.WAY_APPLE]        = 7,
        -- [LoginManager.WAY_FACEBOOK]     = 8,
        -- [LoginManager.WAY_CHANNEL]      = 9,
         -- [LoginDefines.WAY_HUAWEI]       = 11,
		juhe_login = {   -- 聚合通行证登录方式配置 (渠道、版本)
			wayCfgs = { -- 分组形式
					{
						apiids = "17,8", -- 自行添加控制条件
						ways = {1,3},	  -- 方式顺序
					},
                     {
                         ways = {3,1,4,5},
                                apiids="1,69,94,63,96,92,65,33,70,73,50,78,79,95,80,83,72,90,64,74,75,81,68,10,49"
                        },
{
                         ways = {3,1,4,5,7},
                                apiids="45"
                        },
                        {
                         ways = {3,1,11},
                                apiids="6"
                        },
			},
			
			-- 邮箱生效前提：switchs开启
			email_login_switch = {   -- 邮箱登录开关 
				apiids = "8,999", -- 自行添加控制条件
			},

			apple_login_switch = {   -- apple登录开关 
				apiids = "45", -- 自行添加控制条件
			},
			
			phone_quick_login_switch = {   -- 手机一键登录
                version_min = "1.37.0",
				apiids = "69,94,63,96,92,65,33,70,73,50,78,79,95,80,83,72,90,64,74,75,81,68,10,49,45,1", -- 自行添加控制条件
                versions_no = {			-- 当前关闭的版本
                versions = "1.51.0,1.50.1,1.50.0,1.49.2,1.49.1,1.49.0,1.48.0,1.47.1,1.47.0,1.46.11,1.46.10,1.46.0,1.45.1,1.44.1,1.44.0,1.43.1,1.43.0",
                apiids = "45"
                }
			},
		},
man_machine = {
			apiids = "999,114,110,115,112,120,134",
			
		}

},


-- 绑定换绑开关
account_change_bind_switch = {
	apiids = "",
	version_min = "1.08.0"
},

    --绑定配置
account_bind={
phone_change_year=10 ,------登录手机每自然年用户可以换绑1次
phone_yanzheng_bind=10 ,--------一个手机号可以作为10个账号的验证手机
},

-- 游戏内未设置过密码的账号弹出强制设置密码
    force_setpassword_option_apiids = {
        apiids = "110,112,113,114,115,133,134,135,120",
        version_min = "1.08.0"
    },

-- oppo强制渠道登陆实验开关
    --account_force_login_test_switch = {
        --apiids = "999",
        --version_min = "1.08.0"
    --},

--oppo渠道登录(仅限注册新账号）
    Login_Oppo_Switch = {
		apiids= "13",
  version_min = "1.14.3"
	},

 --是否显示联系客服按钮
    service_btn={
        apiids_no = "58,97",
      version_min = "1.14.0" 
    },

   --是否显示在线客服公众号及二维码
    service_code={
        apiids_no = "68",
      version_min = "1.14.0"  
    },

   --登录设备管理
    devices_account_mgr= {
        apiids_no = "2,121,5,12,3,11,45,34",
      version_min = "1.14.0"  
    },

   --第三方信息共享清单和个人信息收集清单
    detail_info_url = {
        player_detail_url = "https://www.mini1.cn/personal_information_list.html", --个人信息清单配置地址
		third_share_info = "https://www.mini1.cn/sdk_information_list.html", --第三方信息共享清单配置地址
        apiids_no = "",
       version_min = "1.14.0"  
        },

   --游戏内隐私政策配置地址（撤回）
    privacy_policy_url = {
                url = "https://www.mini1.cn/privacy_policy.html", --隐私政策配置地址
        apiids_no = "",
        version_min = "1.14.0"     
        },

   --ios账号删除开关（账号注销显示的是账号删除）
    account_deleted = { 
             apiids = "45",
          version_min = "1.15.0"         
    },


  --新账号管理（game_in是游戏内,game_out是游戏外）
        new_account_manager={
        apiids_no="",
        version_max="1.27.0",     -- 总开关
        game_in = {     -- 游戏内精准控制到版本
              version_max="1.27.0",
        },
       --game_out = {     -- 游戏外精准控制到版本
       --version_max="1.25.6",
       --},
        pass_modify_switch = true,    -- 密码修改强制退出开关,true是开，false是关
		pass_modify_quit_tips = "你的迷你号密码已修改，请重新输入密码登录"
    },
	
  --iOS渠道激活码页签开关
    ios_codereward_cfg = {
        open_flag = 1, -- 0:关闭,1:打开(默认1)
        version_max = "1.31.5", -- 最高版本号
    },

 --ip归属地开关显示
	ip_home = {
		version_min = "1.18.0", -- 最小版本
		apiids_no = "", -- 渠道
	},
  change_name = { apiids_no ="" ,
     close_start_time="2026-11-17 00:00:00",
     close_end_time="2026-11-20 00:00:00",
    }, ---是否可以改名字

	--安全定制装扮 是否可以编辑名称
	safetyCustomSkinEditRef = {apiids_no="",
     close_start_time="2022-09-06 10:35:00",
     close_end_time="2022-09-06 10:40:00",
    },
 	
	--安全心情修改 动态发布 动态回复 是否打开
 	safetyModifyRef = {apiids_no="",
     close_start_time="2023-06-03 23:59:59",
     close_end_time="2023-06-04 00:01:59",
    },
 
 	--检查是否打开安全 IM群组相关开关是否打开
 	safetyIMGroupRef = {apiids_no="",
     close_start_time="2023-06-03 23:59:59",
	 close_end_time="2023-06-04 23:59:59",
   },

	--检查是否打开安全 IM房间内、家园相关开关是否打开
 	safetyIMRoomRef = {apiids_no="",
     close_start_time="2022-10-12 22:00:00",
     close_end_time="2022-10-12 23:00:00",
   },

		--个人中心 地图推荐语修改
		map_recommend = {
			apiids_no = "",
			close_start_time="2023-06-03 23:59:59",
		   	close_end_time="2023-06-04 23:59:59",
		},

display_developstore_vipset = {
      

    }, -- 显示开发者商店大会员配置开关

    --好友配置相关
    new_friend_cfg = {
        search_pull_page_num = 12,  -- 分页最大拉取数量
        search_max_num       = 100, -- 搜索返回uin最大数量
        recommend_max_num    = 100, -- 推荐返回uin最大数量
		apply_notice_num      = 120, -- 申请提醒值
        apply_notice_repeat_day = 48, -- 申请失效时间，单位h，0表示永久 
    },

-- 周年庆速配派对匹配地图
match_party = {
	{mapId = "94884417504234",},
	{mapId = "95541547500522",},
	{mapId = "94837172863978"},
	{mapId = "95429878350826"}
},
    -- 新游戏退出界面
    new_exitGame = {
        newexitGame_look = 1 -- 0:老的, 1:新的
    },
	-- 地图触发器交互界面时间间隔
    TriggerMapInteractive = {
        TriggerMapInteractive_time = 10, -- 单位分钟
		TriggerMapInteractive_startTime = 3 -- 游戏开始后多少时间才会显示
    },
	--免流量包配置
    mobile_data_package = {
        open = 1, -- 0:关闭,1:打开(控制开关展示，默认1)
        day_show_limit = 1, --(弹窗每日曝光上限配置：默认1)
        total_show_limit = 7, --(弹窗曝光次数关闭配置：默认7)
        clear_record = 0, -- 0:关闭,1:打开(弹窗曝光次数全部清零配置:默认0)
		apiids_no = "58,21,116,129,128,113,112,102,125,126,127,110,124,123,199,109,122,121,101,100"	--允许的渠道列表
    },
--新隐私协议配置
	new_policy = {
		apiids_no = "0",
		new_ui_tab = {
			policyText = "我已详细阅读并同意[color=#76b04a]<html><a href='1'>《游戏许可及服务协议》</a></html>[/color]、[color=#76b04a]<html><a href='2'>《隐私政策》</a></html>[/color]、[color=#76b04a]<html><a href='3'>《儿童隐私政策》</a></html>[/color]",
policyText2 = "我已详细阅读并同意[color=#76b04a]<html><a href='0'>《%s》</a></html>[/color]、[color=#76b04a]<html><a href='1'>《游戏许可及服务协议》</a></html>[/color]、[color=#76b04a]<html><a href='2'>《隐私政策》</a></html>[/color]、[color=#76b04a]<html><a href='3'>《儿童隐私政策》</a></html>[/color]",
			urlList = {
				"http://www.mini1.cn/index.php/licenseAgreement",
				"http://www.mini1.cn/index.php/privacyPolicy",
				"https://www.mini1.cn/children.html"
			} --对应policyText 里面的超链接索引
		},
		old_ui_tab = {
			policyText = "我已详细阅读并同意 #L#cfa7a0f《游戏许可及服务协议》@@1#n、#L#cfa7a0f《隐私政策》@@2#n、#L#cfa7a0f《儿童隐私政策》@@3#n",
			urlList = {
				"http://www.mini1.cn/index.php/licenseAgreement",
				"http://www.mini1.cn/index.php/privacyPolicy",
				"https://www.mini1.cn/children.html",
			}, 
		}
	},

    --通用邀请弹窗显示配置
	common_invite_config = {
		version_min = "1.20.0", -- 最小版本
		--队伍邀请
		team = {
			cd = 12,
		},
		--房间邀请
		room = {
			cd = 12,
		},
		--好友申请
		friend = {
			cd = 12,
		},
		--家园邀请
		homeland = {
			cd = 12,
		},
		--排序规则
		invitekeycfg = {
		{ key = 'exp_invitepop_01',sortrule ={1,4,5,7},},
		{ key = 'exp_invitepop_02',sortrule ={1,4,5,7},},
		{ key = 'exp_invitepop_03',sortrule ={1,4,5,7},},
	},
	},

	safety_platform_switch = {
		--地图评论
		map_comment = {
 			close_start_time="2022-10-12 22:03:00",
    		close_end_time="2022-10-12 22:30:00",
		},	

        --组队玩 队伍名称
		teamup_name = {
			apiids_no = "",
			close_start_time="2022-10-19 22:00:00",
		   	close_end_time="2024-01-16 12:00:00",

		},

		--资源工坊
		resource_center = {
			apiids_no = "",
			close_start_time="2022-10-19 22:00:00",
			close_end_time="2022-10-23 22:00:00",

		},
	},

    --地图卡滑动停留上报 时间 单位：秒
    map_card_stay_report_interval = 0,


    --信息卡配置
    playerInfoCard = {
        --不可被查看信息卡的uin列表
        prohibitLook = {
            1000,
            10000,
            1107,
            1108,


            593853376,
        },

        --大数据短标签 最大展示数量，不配代表不限制（有多少显示多少）
        labelShowCnt = 3,

        --大数据短标签 排序顺序（归类值，未配的按返回顺序拼后面）
        lableGroupSort = "1,2,4,3,5",

        --大数据短标签 颜色配置 归类值 <-> 颜色Code(支持 green, blue, yellow, pink, orange)
        labelGroupColor = {
            --未配置或者不支持的颜色Code 目前默认是green 2022.10.26
            --[GroupValue] = "green",
            [1] = "green",
            [2] = "blue",
            [3] = "yellow",
            [4] = "pink",
            [5] = "orange",
        },
    },

	--性别开关配置
	show_gender = {
    	open = 0, -- 0:关闭  1:开启
		version_min = "1.18.0", -- 最小版本
		apiids_no= "", -- 渠道
	},

	--方块形状开关（是否打开，默认选择）
	block_switch = {
       showBlock = 0, -- 0=显示,1=关闭
       default = 0, -- 默认选择0=圆角,1=直角
    },
	--数据周报配置
	weekly_report = {
		open = 1, -- 0:关闭  1:开启
        players_type = 1, -- 0:所有用户 1:开发者 
        creator_level = 1,  --开发者等级1及以上
		--apiids_no = "", --屏蔽的渠道列表
		qr_code_no ="21", --配置中的渠道不会拼接二维码
    },

--老的写字板和留言板没有时间戳的是否做隐藏处理 true隐藏 false不隐藏
        hide_unmoderated_text_old_version = {
                open = false,
 --老版本客户端是否能够使用字牌等 true 不能使用 false 能够使用
                old_client_notable_using = false,
        },
--星工厂星装扮上传开关
	avaterArDressOpen = {
		open = true
	},

NearbyFriend = {
                --附近人总开关
                is_Open = true,
                --附近人位置上报时间间隔
                location_report_lenth = 600,
                --附近人禁止使用渠道
                apiids_no= '60,19,3,999',
        },

--客服系统按钮显示配置
	customerservice = {
		version_min = "1.20.10", -- 最小版本
		apiids_no= "",
versions_no = {			-- 当前关闭/打开的版本
			versions = "",
			apiids = ""
		}
        --apiids= "1,110,69,96,92,94,65,74,80,112,50,67,78,71,113,84,95,73,82,70,83,77,90,49,10,999",
	},

-- 进入云服房间自动开启语音
auto_voice_cloud = {
{	
version_min = "1.50.0", -- 最小版本
mapid =83190492988598,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =3231086838966,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65585938772282,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =72756974342514,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =5632606981527,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65581643804986,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =20488176273142,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =39180479836474,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =65598823681408,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65590233746816,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =14858080046464,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =14961159261568,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65594528714112,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65603118648704,
roomids = {}
	},
	{	
version_min =  "1.50.0", -- 最小版本
mapid =90921950858624,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65594528714112,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =65603118648704,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =14858080046464,
roomids = {}
	},
{	
version_min = "1.50.0", -- 最小版本
mapid =39180479836474,
roomids = {}
	},
{	
version_min =  "1.50.0", -- 最小版本
mapid =60651061708364,
roomids = {}
	},
{
version_min =  "1.50.0", -- 最小版本
mapid = 38385951245900,
roomids = {}
	},
-- 此处下方为早期社交图地图
{ version_min = "1.61.0",mapid =94837172863978, roomids = {} },
{ version_min = "1.61.0",mapid =5231270167530, roomids = {} },
{ version_min = "1.61.0",mapid =95429878350826, roomids = {} },
{ version_min = "1.61.0",mapid =95541547500522, roomids = {} },
{ version_min = "1.61.0",mapid =94884417504234, roomids = {} },
-- 此处下方为普通地图
{ version_min = "1.61.0",mapid =55289892243435, roomids = {} },
{ version_min = "1.61.0",mapid =72078699587714, roomids = {} },
{ version_min = "1.61.0",mapid =42717894040902, roomids = {} },
{ version_min = "1.61.0",mapid =57956861587530, roomids = {} },
{ version_min = "1.61.0",mapid =30040228000875, roomids = {} },
{ version_min = "1.61.0",mapid =20883591636365, roomids = {} },
{ version_min = "1.61.0",mapid =3780765374148, roomids = {} },
{ version_min = "1.61.0",mapid =2844504680583, roomids = {} },
{ version_min = "1.61.0",mapid =18151725946564, roomids = {} },
{ version_min = "1.61.0",mapid =15616994596562, roomids = {} },
{ version_min = "1.61.0",mapid =44732877918089, roomids = {} },
{ version_min = "1.61.0",mapid =12946584251595, roomids = {} },
{ version_min = "1.61.0",mapid =14809477398310, roomids = {} },
{ version_min = "1.61.0",mapid =33746523712403, roomids = {} },
{ version_min = "1.61.0",mapid =35666724835162, roomids = {} },
{ version_min = "1.61.0",mapid =66711258790998, roomids = {} },
{ version_min = "1.61.0",mapid =13904657468465, roomids = {} },
{ version_min = "1.61.0",mapid =19122194494777, roomids = {} },
{ version_min = "1.61.0",mapid =32595472477075, roomids = {} },
{ version_min = "1.61.0",mapid =2376082582419, roomids = {} },
{ version_min = "1.61.0",mapid =13908952435761, roomids = {} },
{ version_min = "1.61.0",mapid =66719848725590, roomids = {} },
{ version_min = "1.61.0",mapid =31522588046778, roomids = {} },
{ version_min = "1.61.0",mapid =15811628704112, roomids = {} },
{ version_min = "1.61.0",mapid =64082507886707, roomids = {} },
{ version_min = "1.61.0",mapid =26128161610518, roomids = {} },
{ version_min = "1.61.0",mapid =57522940165453, roomids = {} },
{ version_min = "1.61.0",mapid =40722377297634, roomids = {} },
{ version_min = "1.61.0",mapid =12839541415348, roomids = {} },
{ version_min = "1.61.0",mapid =12835246448052, roomids = {} },
{ version_min = "1.61.0",mapid =77203921313204, roomids = {} },
{ version_min = "1.61.0",mapid =45850660052404 , roomids = {} },
{ version_min = "1.61.0",mapid =26278494084532, roomids = {} },
{ version_min = "1.61.0",mapid =26282789051828, roomids = {} },
{ version_min = "1.61.0",mapid =26274199117236, roomids = {} },
{ version_min = "1.61.0",mapid =3255730279098, roomids = {} },
{ version_min = "1.61.0",mapid =24977249835694, roomids = {} },
{ version_min = "1.61.0",mapid =5029406704850, roomids = {} },
{ version_min = "1.61.0",mapid =72165006175123, roomids = {} },
{ version_min = "1.61.0",mapid =51584584480532, roomids = {} },
},
	-- 客户端现网错误收集配置 add by chenwei
	lua_error_report_cfg = {
			version_min = "1.23.0", -- 最小版本
			apiids_no = "-1",
			report_interval = 5, -- 单位秒
			report_max_onece = 100, -- 每次上报上限
			tailNums = "1, 2, 3, 4, 5, 6, 7, 8, 9, 0"
	},
	
	--lua调度器日志开关
    lua_scheduler_log_cfg = {
        apiids = "",
        same_print_interval = 2, -- 单位秒
    },
-- 竞技组队
	matchTeamupConfig = {
        ["90921950858624"] = {
            {
                --地图id
                mapId = "90921950858624",
                title = "1v1个人战",
                --模式封面图片
                imageUrl="http://ws-mdownload.mini1.cn/party/20230423190936.png",
                --队伍组，每组人数
                groups = {1,1},
                --匹配成功界面是否要展示VS
                isShowVS = true,
            },
            {
                mapId = "65594528714112",
                title = "2v2团队竞技",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230423190945.png",
                groups = {2,2},
                isShowVS = true,
            },
            {
                mapId = "51025999646080",
                title = "5v5团队竞技",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230830142726.png",
                groups = {5,5},
                isShowVS = true,
            },
            {
                mapId = "14961159261568",
                title = "自由对战",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230423191003.png",
                groups = {},
                isShowVS = false,
            },
{
                mapId = "50987344940416",
                title = "名人堂",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230830142653.png",
                groups = {},
                isShowVS = false,
            },
        },
        ["14858080046464"] = {
            {
                --地图id
                mapId = "14858080046464",
                title = "个人战",
                --模式封面图片
                imageUrl="http://ws-mdownload.mini1.cn/party/20230423191034.png",
                --队伍组，每组人数
                groups = {1,1,1,1,1,1},
                --匹配成功界面是否要展示VS
                isShowVS = false,
            },
{
                mapId = "65590233746816",
                title = "2人团队赛",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230423191014.png",
                groups = {2,2,2,2},
                isShowVS = false,
            },
        },

        ["39180479836474"] = {
            {
                --地图id
                mapId = "39180479836474",
                title = "猫鼠大战1v3",
                --模式封面图片
                imageUrl="http://ws-mdownload.mini1.cn/party/20230627151609.png",
                --队伍组，每组人数
                groups = {},
                --匹配成功界面是否要展示VS
                isShowVS = false,
            },
{
                mapId = "65581643804986",
                title = "猫鼠大战2v6",
                imageUrl="http://ws-mdownload.mini1.cn/party/20230627151625.png",
                groups = {},
                isShowVS = false,
            },
},
    },
	-- 是否启用HTTPDNS，1打开，0关闭
	dns_cache_switch = 0,

  posting_limit = {
        --动态官方贴回复限制
        official_posting_comment_limit = 
        {
			comment_time = 180,
            tips = "交互太频繁，官方动态评论需间隔3分钟哦～",
            official_uin_list = {1000,1103,1107,593853376,
			},
            
        },
        --动态低质量评论限制
        guff_comment_limit = 
        {
            ----评论冷却时间
            ban_time = 180,
            tips = "上一条评论质量较低，请间隔3分钟再发布哦~",
            --检测评论字符
            guff_keys = {"互关","互赞","关注我",},
        },
    },
      -- 退出弹框开启，
    exit_game_tips = {
        apiids_no = "3,34,13,54,61",
    },
    -- UGC 相关配置 2025-10-10
	ugc_cfg = {
		modelImportToolCfg = {
			md5 = "d94d437a23daaf5d0ac0d25a49545a10",
			url = "http://ws-mdownload.mini1.cn/party/20260730103020.zip",
		},
	},

    socket_use_authing = true,

    upload_temp_file_use_dns_try = false, -- 关闭upload_temp_file的DNS解析重试逻辑

    -- 服务器端内购买配置
    app_buy_rent_server = {
        cost_id = 12861,
        --服务器端内售卖价格
        sell_list = {
            [1] = {
                player_max = 6,
                name = "普通服",
                tag = "热销",
                days = {
                    [7] = {cost_num = 42, ori_num = 105},
                    [30] = {cost_num = 180, ori_num = 182},
                    [90] = {cost_num = 540, ori_num = 537},
                    [180] = {cost_num = 1080, ori_num = 887}
                }
            },
            [2] = {
                player_max = 10,
                name = "中级服",
                tag = "热销",
                days = {
                    [7] = {cost_num = 75, ori_num = 420},
                    [30] = {cost_num = 320, ori_num = 750},
                    [90] = {cost_num = 960, ori_num = 1260},
                    [180] = {cost_num = 1920, ori_num = 2100}
                }
            },
            [3] = {
                player_max = 20,
                name = "高级服",
                tag = "",
                days = {
                    [7] = {cost_num = 126, ori_num = 5400},
                    [30] = {cost_num = 540, ori_num = 9600},
                    [90] = {cost_num = 1620, ori_num = 16200},
                    [180] = {cost_num = 3240, ori_num = 27000}
                }
            },
            [4] = {
                player_max = 30,
                name = "超级服",
                tag = "",
                days = {
                    [7] = {cost_num = 210, ori_num = 32400},
                    [30] = {cost_num = 900, ori_num =57600},
                    [90] = {cost_num = 2700, ori_num = 97200},
                    [180] = {cost_num = 5400, ori_num = 162000}
                }
            }
        },
	    -- 服务器众筹价格
	    crowd_funding = {
            [1]= { player_max=6, cost_num=6},
            [2]= { player_max=10, cost_num=10},
            [3]= { player_max=20, cost_num=18},
            [4]= { player_max=30, cost_num=30},
        },
    },

    --资源curl批量请求开关
    url_merge_req = true,

	-- 敏感日期（宠物昵称云服显示默认昵称）
	sensitive_date = {"0603","0604","0605"},
 
     --左右移动距离切换按钮选中
    gridMenus_select_change_distance = 100,

	-- 联机指标
	ReportMpgameSurviveMetrics = {
		open = 1,
		interval = 1200,
        intervalSec = 10,
		grayRate = 20000,
		reportAddr = {
			[1] = "https://online-mpgame-survive-metrics.mini1.cn"
		}
	},
    Gamerule_PlayActList1 = {
		--apiids_no = "9999",  --开启所有
		--apiids = '999'
		uin_list = '1000008852  ,1000074698,477666,1000077763,734677002,1000093541,605665639,1000041207,1000041660,1000051122,1271257006,1000045088,1234,557477698',
    },--角色可播放动作白名单1
        ugcEmitterEdit = {
         apiids = "999",  --发射器入口配置开启所有
},
        ModelImport = {
        uin_list = "915364382,76211974,1143323544,1847228963,304843,653834330,1812145176,1812137510,1545943106",                    -- 模型导入压缩开关白名单
},
json_max_parse_depth = 500,

    --UGC 沙盒控制开关-20261015
    nChunkSyncMode = 2, -- by yuqi 20260825 地形异步压缩区块开关：默认2
    bActorTickLODEnable = true, -- LOD 优化开关 by:yuqi 20260828 逻辑LOD开关：默认开（受新移动总开关影响）
    PicImport = {
        uin_list = "1046,1023,6666",                    -- 图片导入不压缩白名单
},
}


