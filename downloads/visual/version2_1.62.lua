{
    ver = '0.12.1',
    _file_desc_ = "version2_0",
{
        --20230628 wangyu 旧版本玩家悦享卡任务弹窗显示bug修复
        ver_list = "all",
        install = function()
            local BPMissionCfg = ClassList["BPMissionCfg"] or {};
            if BPMissionCfg.GetNeedShowMissionIdList then
                BPMissionCfg.GetNeedShowMissionIdList = function (self)
                    return {}
                end
            end
        end
    },
{-- hrl【反外挂】：Venom辅助云服敏感词过滤单崩 https://project.feishu.cn/miniwan/bug/detail/7209796099
    ver_list = "all",
    version_min = "1.61.0",
    version_max = "1.62.99",
    install = function()
        require("miniui/module/Chat/RoomUI/RoomUIMgr.lua")
        require("miniui/module/Chat/RoomChatMessageFormatter.lua")        
        require("miniui/module/commonComp/sensitive/SensitiveMontageFilter.lua")
        local RoomChatMessageFormatter = ClassList["RoomChatMessageFormatter"] or {}
        local RoomUIMgr = ClassList["RoomUIMgr"] or {}
        function RoomUIMgr:RoomUIFrameCenter_OnEvent(arg1, context)
            if arg1 == "GE_UPDATE_CHATMSG" then
                Log("RoomUIFrameCenter_OnEvent");

                if checkSafetyIMRoomRef and not checkSafetyIMRoomRef() then
                    return
                end

                local chattype = context:GetData_Number("chattype")--ge.body.chat.chattype;
                local speaker =  context:GetData_String("speaker");
                local content = context:GetData_String("content");
                local uin = context:GetData_Number("uin");
                local language = context:GetData_Number("language");
                local chatextend = context:GetData_String("chatextend")
                if "string" ~= type(chatextend) or string.len(chatextend) > 1024 * 10 then
                    chatextend = nil
                end
                local extend = nil
                if chatextend then
                    extend = JSON:decode(chatextend);
                end

                local t_tanslate={};
                --暂时只能发送系统短语
                local doNotFilter = false
                if content ~= "" then
                    local tempContent = content
                    if string.find(content,"&") == 1 then
                        content = string.gsub(content,"&","")
                        if tonumber(content) == 10 then
                            local player = WorldMgr and WorldMgr:GetPlayerByUin(uin) or CurMainPlayer
                            if not player then
                                local x,y,z = 0, 0, 0
                                content = GetS(GetInst("actionExpressionManager"):GetPhraseList()[tonumber(content)],x .. "," .. z,y)
                            else
                                local mapName = ""
                                if CurWorld then
                                    mapName = GetMapNameByMapId(CurWorld:getCurMapID())
                                end

                                local x,y,z = player:getPosition(0,0,0)
                                x, y, z = CoordDivBlock(x, y, z)
                                content = GetS(GetInst("actionExpressionManager"):GetPhraseList()[tonumber(content)], mapName, x .. "," .. z, y)
                            end
                            doNotFilter = true
                        else
                            if tonumber(content) ~= nil then
                                if tonumber(content) < #GetInst("actionExpressionManager"):GetPhraseList() then
                                    content = GetS(GetInst("actionExpressionManager"):GetPhraseList()[tonumber(content)])
                                    doNotFilter = true
                                else
                                    content = tempContent
                                end
                            else
                                content = tempContent
                            end
                        end
                    end
                end

                local formattedModel = nil
                if content ~= "" and (chattype == 0 or chattype == 1 or chattype == 5) then
                    local sourceContent = content
                    local filterPolicy = nil
                    if IsIgnoreReplace(content, {CheckMiniUrl = true}) or chattype == 5 then
                        doNotFilter = true
                        filterPolicy = "bypass"
                        if chattype == 5 and (string.find(content, GetS(3162)) or string.find(content, GetS(3163))) then
                            doNotFilter = false
                            filterPolicy = "filter"
                        end
                    end
                    -- Keep the legacy HALL snapshot's content value. The unified model
                    -- filters again after #r and sensitive-montage rewrites below.
                    local legacyFilteredContent = nil
                    if not doNotFilter then
                        legacyFilteredContent = CommonFilterString(content, true)
                        content = legacyFilteredContent or content
                    end

                    if extend and "player_mute" == extend.shareType then
                        t_tanslate = {}
                        chattype = 1
                        speaker = ""
                        content = extend.mute and GetS(9688) or GetS(9689)
                        doNotFilter = true
                        filterPolicy = "bypass"
                        extend = {}
                        formattedModel = GetInst("RoomChatMessageFormatter"):Format({
                            chatType = chattype,
                            msgType = "sys_msg",
                            speaker = speaker,
                            content = content,
                            filteredContent = legacyFilteredContent and content or nil,
                            sourceContent = sourceContent,
                            uin = uin,
                            extend = extend,
                            doNotFilter = doNotFilter,
                            filterPolicy = filterPolicy,
                            id = RoomInteractiveData.msgId,
                            legacySnapshot = {type = "sys_msg", content = content, speaker = speaker, uin = uin, id = RoomInteractiveData.msgId, extend = extend},
                        }, {isCache = true, keepLegacySnapshot = true})
                        RoomInteractiveData:AddRoomChat(formattedModel)
                    elseif chattype == 0 then
                        content = string.gsub(content, "#r", "")
                        local msgType = (speaker == "" or tonumber(uin) == tonumber(AccountManager:getUin())) and "own_msg" or "other_msg"
                        local cacheSpeaker = speaker
                        if msgType == "own_msg" then
                            cacheSpeaker = AccountManager:getBlueVipIconStr(AccountManager:getUin()) .. AccountManager:getNickName() .. getSpectatorIconStr(uin)
                        elseif uin ~= 0 then
                            cacheSpeaker = AccountManager:getBlueVipIconStr(uin) .. speaker .. getSpectatorIconStr(uin)
                        end

                        content = SensitiveMontageFilter_CheckAndCacheRoomChat(uin, content)
                        local translateText, translateSource = nil, nil
                        if msgType == "other_msg" and ClientCurGame and ClientCurGame.getHostUin
                            and if_open_google_translate_room(ClientCurGame:getHostUin()) and language ~= get_game_lang() then
                            translateText, translateSource = ModuleMgr:GetMgr("NewFriend"):Google_Language_Translate(content, ModuleMgr:GetMgr("NewFriend"):get_game_lang_str())
                            if translateText ~= "" then
                                t_tanslate.translatedText = translateText
                                t_tanslate.translateSrc = translateSource
                                t_tanslate.IsTranslated = true
                            else
                                ShowGameTips(GetS(2037), 3)
                            end
                        end

                        local legacySnapshot = {
                            type = msgType,
                            content = content,
                            sourceContent = sourceContent,
                            speaker = cacheSpeaker,
                            uin = uin,
                            id = RoomInteractiveData.msgId,
                            extend = extend,
                            translateText = translateText,
                            translateSrc = translateSource,
                            IsTranslated = translateText ~= nil and translateText ~= "",
                        }
                        formattedModel = GetInst("RoomChatMessageFormatter"):Format({
                            chatType = chattype,
                            msgType = msgType,
                            speaker = speaker,
                            content = content,
                            filteredContent = legacyFilteredContent and content or nil,
                            sourceContent = sourceContent,
                            uin = uin,
                            extend = extend,
                            translate = t_tanslate,
                            doNotFilter = doNotFilter,
                            filterPolicy = filterPolicy,
                            id = RoomInteractiveData.msgId,
                            translateText = translateText,
                            translateSrc = translateSource,
                            IsTranslated = translateText ~= nil and translateText ~= "",
                            legacySnapshot = legacySnapshot,
                        }, {isCache = true, keepLegacySnapshot = true})
                        RoomInteractiveData:AddRoomChat(formattedModel)
                        content = formattedModel.filteredContent
                        SetBubConnont(uin, content, extend)
                    else
                        local legacySnapshot = {type = "sys_msg", content = content, speaker = speaker, uin = uin, id = RoomInteractiveData.msgId, extend = extend}
                        formattedModel = GetInst("RoomChatMessageFormatter"):Format({
                            chatType = chattype,
                            msgType = "sys_msg",
                            speaker = speaker,
                            content = content,
                            filteredContent = legacyFilteredContent and content or nil,
                            uin = uin,
                            extend = extend,
                            doNotFilter = doNotFilter,
                            filterPolicy = filterPolicy,
                            id = RoomInteractiveData.msgId,
                            legacySnapshot = legacySnapshot,
                        }, {isCache = true, keepLegacySnapshot = true})
                        RoomInteractiveData:AddRoomChat(formattedModel)
                        content = formattedModel.filteredContent
                    end
                end
                local filterInfo = { src_uin = uin }
                if chattype and ( tonumber(chattype) == 1 or tonumber(chattype) == 5) then
                    if GetInst("MiniUIManager"):GetCtrl("RoomUI") then
                        GetInst("MiniUIManager"):GetCtrl("RoomUI"):RoomUIFramePlayerInfo_OnUpdate()
                    end
                    if GetInst("MiniUIManager"):GetCtrl("InMapSetMain") then
                        if content and content ~= "" and (string.find(content, GetS(3162)) or string.find(content, GetS(3163))) then
                            GetInst("MiniUIManager"):GetCtrl("InMapSetMain"):PlayerInfo_OnUpdate()
                        end
                    end
                end
                --招募未审核地图 有玩家进入触发地图进入审核流程
                if chattype == 5 and AccountManager:getMultiPlayer() > 0 then
                    ModuleMgr:GetMgr("TeamUp"):TriggerRecruitMapEnterCheck()
                end
                if not formattedModel then
                    formattedModel = GetInst("RoomChatMessageFormatter"):Format({
                        chatType = chattype,
                        speaker = speaker,
                        content = content,
                        uin = uin,
                        translate = t_tanslate,
                        extend = extend,
                        doNotFilter = doNotFilter,
                    }, {})
                end
                ChatContentFrameEvent(t_tanslate,chattype,speaker,content,doNotFilter,filterInfo, extend, formattedModel);

                --设置自己的聊天气泡埋点
                if uin == AccountManager:getUin() then
                    if if_can_show_chat_bubble() then
                        if AccountManager:getMultiPlayer() > 0 then --联机模式下
                            local isBubbleCanShow = PermitsCallModuleScript("getPlayerPermits", uin, CS_PERMIT_ChatBubble) == 1;
                            if isBubbleCanShow then
                                local extra = {cid=tostring(G_GetFromMapid())}
                                if CurWorld and CurWorld:isRemoteMode() then
                                    standReportEvent("1001", "MINI_CHAT_BUBBLE", "SendOut", "click", extra)
                                else
                                    standReportEvent("1003", "MINI_CHAT_BUBBLE", "SendOut", "click", extra)
                                end
                            end
                        end
                    end
                    RoomInteractiveData:sendFaceTriggerAction(content)
                end
            end
        end
        if ModuleMgr and ModuleMgr:GetMgr("RoomUI") then
            ModuleMgr:GetMgr("RoomUI").RoomUIFrameCenter_OnEvent = function(...)
                RoomUIMgr.RoomUIFrameCenter_OnEvent(...)
            end
        end
        function RoomChatMessageFormatter:Format(input, options)
            if type(input) ~= "table" then
                return nil
            end
            options = options or {}

            local chatType = tonumber(input.chatType or input.chattype)
            if chatType == 3 then
                return nil
            end

            local msgType = input.msgType or input.type
            if not self.CACHE_TYPES[msgType] then
                if chatType == 0 then
                    local currentUin = AccountManager and AccountManager.getUin and AccountManager:getUin() or 0
                    msgType = tonumber(input.uin or input.sp_uin) == tonumber(currentUin) and "own_msg" or "other_msg"
                elseif chatType == 1 or chatType == 2 or chatType == 5 then
                    msgType = "sys_msg"
                end
            end

            local content = type(input.content) == "string" and input.content or ""
            local extend = self:decodeExtend(input.extend)
            local parsedExtend = self:parseExtendedPayload(extend)
            if input.bolEncode then
                content = self:makeFriendGiftContent(parsedExtend.friendGift, input.isSelfGift) or content
            end
            local shouldFilter, filterReason = self:getFilterDecision(input, chatType, msgType, options.isCache == true)
            local filteredContent = input.filteredContent or self:filterContent(content, shouldFilter)
            local translate = self:normalizeTranslate(input, shouldFilter)
            local firstTranslate = translate[1]
            local isTranslated = input.IsTranslated
            if isTranslated == nil then
                isTranslated = type(firstTranslate) == "table" and firstTranslate.translatedText ~= nil and firstTranslate.translatedText ~= ""
            end
            local speaker = input.speaker or ""
            local uin = tonumber(input.uin or input.sp_uin or input.src_uin) or 0
            local chatViewTopTip = chatType == 5 or (chatType == 1 and string.find(content, "离开了房间", 1, true) ~= nil)
            local teamupTopTip = chatType == 5 or (chatType == 1 and string.find(content, "离开", 1, true) ~= nil)

            local model = {
                modelVersion = 1,
                chatType = chatType,
                msgType = msgType,
                isChatViewTopTip = chatViewTopTip,
                isTeamupTopTip = teamupTopTip,
                uin = uin,
                speaker = speaker,
                displaySpeaker = self:filterSpeaker(speaker),
                content = content,
                filteredContent = filteredContent,
                displayContent = self:commonDisplayText(filteredContent, chatType),
                translate = translate,
                displayTranslatedText = type(translate[1]) == "table" and translate[1].displayTranslatedText or "",
                filterPolicy = shouldFilter and "filter" or "bypass",
                filterReason = filterReason,
                doNotFilter = not shouldFilter,
                extend = extend,
                parsedExtend = parsedExtend,
                isAtMe = input.isAtMe == true,
                time = input.time,
                id = input.id,
                result = input.result,
                translateText = input.translateText or (type(firstTranslate) == "table" and firstTranslate.translatedText),
                translateSrc = input.translateSrc or (type(firstTranslate) == "table" and firstTranslate.sourceLanguage),
                IsTranslated = isTranslated,
                _isRoomChatModel = true,
            }

            local selfUin = AccountManager and AccountManager.getUin and AccountManager:getUin() or 0
            if tonumber(uin) ~= tonumber(selfUin) then
                local atSignInfo = model.parsedExtend.atSignInfo
                model.isAtMe = type(atSignInfo) == "table" and tonumber(atSignInfo.uin) == tonumber(selfUin) or false
            end

            if options.keepLegacySnapshot then
                model._legacySnapshot = self:copyTable(input.legacySnapshot or input)
                model._legacySnapshot.extend = extend
            end
            return model
        end
        function RoomChatMessageFormatter:filterContent(content, shouldFilter)
            if not shouldFilter or type(content) ~= "string" or content == "" then
                return content
            end
            if type(CommonFilterString) == "function" then
                local filtered = CommonFilterString(content)
                return filtered or content
            end
            return content
        end
        
        function SensitiveMontageFilter_CheckMsg(fromDef, tk, uin, msgStr, notMontageFilt, notRpt, revTime, rptStandby3)
            uin = tonumber(uin)
            repeat --repeat 模拟goto 减少if深度
                if not (fromDef and uin and "string" == type(msgStr)) then
                    break
                end

                local montageByteLimit = 100
                if #msgStr > montageByteLimit then
                    break
                end

                if uin == ModuleMgr:GetMgr("NewFriend"):GetMiniCaptainUin() then
                    notMontageFilt = true
                end

                local ft_msg = DefMgr:filterString(msgStr, false)
                if not ft_msg or #ft_msg ~= #msgStr then
                    break
                end

                
                local cacheMsgs = SensitiveMontageFilter_GetMsgCache(fromDef, tk)
                
                local pack = {
                    uin = uin,
                    ori_msg = msgStr,
                    ft_msg = ft_msg,
                    time = tonumber(revTime) or os.time(),
                }
            
                table.insert(cacheMsgs.total, pack)
                cacheMsgs.uins[uin] = cacheMsgs.uins[uin] or {}
                table.insert(cacheMsgs.uins[uin], pack)

                local totalLimit = SensitiveMontageFilter.def_totalLimit
                local singleLimit = SensitiveMontageFilter.def_singleLimit
                if #cacheMsgs.total > totalLimit then
                    local willRmPack = table.remove(cacheMsgs.total, 1)
                    if cacheMsgs.uins[willRmPack.uin] and rawequal(cacheMsgs.uins[willRmPack.uin][1], willRmPack) then
                        table.remove(cacheMsgs.uins[willRmPack.uin], 1)
                    end
                end

                if #cacheMsgs.uins[uin] > singleLimit then
                    table.remove(cacheMsgs.uins[uin], 1)
                end

                if pack.ft_msg == "" or notMontageFilt then
                    break
                end

                local uinMsgPacks = cacheMsgs.uins[uin]
                if #uinMsgPacks > 1 then
                    local uinMsgLen = #uinMsgPacks
                    local startIdx = math.max(1, uinMsgLen - singleLimit + 1)
                    local montageStr = ""
                    for index = uinMsgLen, startIdx, -1 do
                        local candidateStr = uinMsgPacks[index].ft_msg
                        montageStr = candidateStr .. montageStr
                        if #montageStr > montageByteLimit then
                            break
                        end
                    end

                    local montageFilterStr = DefMgr:filterString(montageStr, false)
                    if montageFilterStr == montageStr or #montageFilterStr ~= #montageStr then
                        break
                    end

                    local checkPack = uinMsgPacks[uinMsgLen]
                    local subFtStr = checkPack.ft_msg
                    local subFilterFtStr = string.sub(montageFilterStr, -1 * #subFtStr, -1)
                    if subFtStr == subFilterFtStr then
                        break
                    end
                    
                    --清洗msg
                    do
                        local strLen = #subFtStr
                        local tempStr = ""
                        local i = 1
                        local oriMsg = checkPack.ori_msg
                        while i <= strLen do
                            local curByte = oriMsg:byte(i)
                            local byteCount = G_GetUtf8WordByteCount(curByte)

                            local cutEnd = i + byteCount - 1
                            local cutWordOri = oriMsg:sub(i, cutEnd)
                            local cutWordFt = subFtStr:sub(i, cutEnd)
                            local cutWordFilterFt = subFilterFtStr:sub(i, cutEnd)
                            if cutWordOri == cutWordFilterFt then
                                tempStr = tempStr .. cutWordOri
                            elseif cutWordFt == cutWordFilterFt then
                                tempStr = tempStr .. cutWordOri
                            else
                                tempStr = tempStr .. cutWordFilterFt
                            end                    
                            i = i + byteCount
                        end
                        msgStr = tempStr
                    end
                    checkPack.ft_msg = subFilterFtStr

                    -- 自己的才触发上报
                    if uin == AccountManager:getUin() and not notRpt then
                        local textLen = #montageStr
                        local i = 1
                        local sensitiveStrs = {}
                        local hasSensitivs = {}

                        local addSensitiveWord = function(sensitiveWord)
                            if sensitiveWord then
                                if not hasSensitivs[sensitiveWord] then
                                    table.insert(sensitiveStrs, sensitiveWord)
                                end
                                hasSensitivs[sensitiveWord] = true
                            end
                        end
                        
                        local tempStr = nil
                        while i <= textLen do
                            local curByte = montageStr:byte(i)
                            local byteCount = G_GetUtf8WordByteCount(curByte)

                            local cutWord = montageStr:sub(i, i+byteCount-1)
                            if cutWord ~= montageFilterStr:sub(i, i+byteCount-1) then
                                tempStr = (tempStr or "") .. cutWord
                            else
                                addSensitiveWord(tempStr)
                                tempStr = nil
                            end
                            i = i + byteCount
                        end

                        addSensitiveWord(tempStr)

                        
                        local montageRptData = {}
                        for index = startIdx, uinMsgLen, 1 do
                            table.insert(montageRptData, {
                                text = uinMsgPacks[index].ori_msg,
                                time = uinMsgPacks[index].time,
                            })
                        end

                        SensitiveMontageFilter_RptSensitive(fromDef, table.concat(sensitiveStrs, "#"), table2json(montageRptData), rptStandby3)
                    end
                end

                break
            until true

            return msgStr
        end
    end
},
{
    -- hrl 2026-1217 房间牵手邀请限制、双人动作寻路与朝向、同玩能力动作加入按钮过滤
    -- AssetRuntime 3268245f33440ef3d0dcb883f13cc5a505e45ac5
    -- AssetRuntime 842062eef5aa37aaeb1192564f5739293d314fec
    -- CommonResource fe852223e50c0a11458bbc5abe130d345513a9b5
    ver_list = "all",
    version_min = "1.62.0",
    version_max = "1.62.99",
    install = function()
        if not ClassList or not SandboxMgr then return end

        if not ClassList.RoomUIMgr then
            require("miniui/module/Chat/RoomUI/RoomUIMgr.lua")
        end
        if not ClassList.NewFriendMgr then
            require("miniui/module/NewFriend/NewFriendMgr.lua")
        end
        if not ClassList.PlayerExpressionManager then
            require("miniui/module/playerCenter/PlayerActionExpression/PlayerExpressionManager.lua")
        end
        if not ClassList.MainInterfaceCtrl then
            if not ClassList.UIBaseCtrl then
                require("ui/mobile/mvc/UIBaseCtrl.lua")
            end
            require("miniui/module/ugc/maininterface/MainInterfaceCtrl.lua")
        end

        local RoomUIMgr = ClassList.RoomUIMgr
        local NewFriendMgr = ClassList.NewFriendMgr
        local PlayerExpressionManager = ClassList.PlayerExpressionManager
        local MainInterfaceCtrl = ClassList.MainInterfaceCtrl

        local Handhold
        if not RoomUIMgr.__hrl20261217RoomUIMgrInstalled or not PlayerExpressionManager.__hrl20261217PlayerExpressionManagerInstalled then
            -- 目标分支可能尚未包含牵手服务，模块加载失败时保留其他房间 UI 功能。
            local handholdLoaded, handholdModule = false, nil
            -- 目标分支可能没有牵手服务；先检查脚本文件，避免缺失模块触发启动错误。
            if type(gFunc_isFileExist) == "function" and gFunc_isFileExist("luascript/services/handhold.lua") then
                handholdLoaded, handholdModule = pcall(require, "luascript.services.handhold")
            end
            Handhold = handholdLoaded and type(handholdModule) == "table" and handholdModule or nil
        end

        if not RoomUIMgr.__hrl20261217RoomUIMgrInstalled then
            local platformLoaded, platformModule = false, nil
            if type(gFunc_isFileExist) == "function" and gFunc_isFileExist("luascript/services/handhold_platform.lua") then
                platformLoaded, platformModule = pcall(require, "luascript.services.handhold_platform")
            end
            local HandholdPlatform = platformLoaded and type(platformModule) == "table" and platformModule or nil
            local HANDHOLD_RUN_ACT_ID = 600212
            local HANDHOLD_INVITE_TIMEOUT = 18

            local HANDHOLD_ERROR_TIPS = {
                NOT_HOST = "牵手服务暂不可用",
                MAP_DISABLED = "当前地图未开放牵手",
                INVALID_PLAYER = "对方已离开房间",
                INVALID_ABILITY = "牵手能力配置异常，请刷新后重试",
                INVALID_QUEUE = "当前牵手队伍无法连接",
                PERMISSION_DENIED = "有玩家关闭了牵手权限",
                OTHER_FOLLOW = "当前正在参与其他跟随动作",
                INVALID_STATE = "当前状态无法牵手",
                TOO_FAR = "距离太远，请靠近后重试",
                OBSTACLE = "中间有方块阻挡，请靠近后重试",
                NATIVE_UNAVAILABLE = "当前环境暂不支持牵手",
                NATIVE_FAILED = "牵手失败，请稍后重试",
                REJECTED = "对方拒绝了牵手邀请",
                PENDING = "已有牵手邀请等待处理",
                TIMEOUT = "对方没有处理牵手邀请",
            }

            local function ShowHandholdError(reason, deniedUin)
                if reason == "PERMISSION_DENIED" and tonumber(deniedUin) == tonumber(AccountManager:getUin()) then
                    ShowGameTipsWithoutFilter("你已关闭牵手权限")
                    return
                end
                ShowGameTipsWithoutFilter(HANDHOLD_ERROR_TIPS[reason] or "牵手失败，请稍后重试")
            end

            -- 平台模块未接入时直接返回失败，避免调用缺失模块的方法。
            local function SendHandholdToHost(action, data)
                if not HandholdPlatform or type(HandholdPlatform.SendToHost) ~= "function" then return false end
                return HandholdPlatform.SendToHost(action, data)
            end

            function RoomUIMgr:RequestRoomHandhold(targetUin, abilityId)
                -- 检查是否在游戏中
                if not ClientCurGame or not ClientCurGame:isInGame() or not CurMainPlayer then
                    return false
                end

                targetUin = tonumber(targetUin)

                if tostring(abilityId) ~= "act_" .. HANDHOLD_RUN_ACT_ID
                or not CurWorld or not ClientCurGame
                or not ClientCurGame:isInGame() or not targetUin
                or targetUin == tonumber(AccountManager:getUin()) then
                    return false
                end


                -- 同队点击仍可退出，邀请只允许两个未牵手的玩家发起。
                local myUin = AccountManager:getUin()
                if self:IsSameRoomHandholdQueue(myUin, targetUin) then
                    MessageBox(5, "确定退出当前牵手队伍吗？", function(button)
                        if button == "left" then self:LeaveRoomHandhold() end
                    end)
                    return false
                end
                if self:IsRoomHandholding(myUin) then
                    ShowGameTipsWithoutFilter("你已经在牵手队伍中")
                    return false
                end
                if self:IsRoomHandholding(targetUin) then
                    ShowGameTipsWithoutFilter(GetS(700033))
                    return false
                end
                if not Handhold or type(Handhold.IsHandholdAllowedOnMap) ~= "function" then
                    ShowHandholdError("NATIVE_UNAVAILABLE")
                    return false
                end
                if not Handhold.IsHandholdAllowedOnMap() then
                    ShowHandholdError("MAP_DISABLED")
                    return false
                end
                if self.handholdRequestId then
                    ShowGameTipsWithoutFilter("已有牵手邀请等待处理")
                    return false
                end

                -- 检查跟随状态
                local myFollowActId = GetInst("PlayerExpressionManager"):GetMyFollowActId()
                if CurMainPlayer.getUin and GetInst("PlayerExpressionManager"):GetFollowHeadByUin(CurMainPlayer:getUin()) ~= 0 and myFollowActId ~= HANDHOLD_RUN_ACT_ID then
                    ShowGameTipsWithoutFilter(GetS(700036))
                    return false
                end

                -- 检查是否在骑乘坐骑
                if CurMainPlayer:GetPlayerControl():getRidingHorse() then
                    ShowGameTipsWithoutFilter(GetS(700024))
                    return false
                end
                --变形不能互动
                if CurMainPlayer:isShapeShift() then
                    ShowGameTipsWithoutFilter(GetS(700025))
                    return false
                end
                if IsSocialActionOpen() == 0 then
                    --当前地图不支持播放多人互动动作
                    ShowGameTipsWithoutFilter(GetS(700020))
                    return false
                end
                if IsSocialFollowActionOpen() == 0 then
                    --当前地图不支持播放跟随动作
                    ShowGameTipsWithoutFilter(GetS(700037))
                    return false
                end
                -- 检查目标玩家有效性
                local playerMgr = GetWorldActorMgr(CurWorld)
                local accpetPlayer = playerMgr:findPlayerByUin(targetUin)
                if tolua.isnull(accpetPlayer) then
                    ShowGameTips(GetS(15285),3)
                    return false
                end

                -- 距离太远不能互动
                if PosSquareDistanceToPos(CurMainPlayer:getPosition(), accpetPlayer:getPosition()) > math.pow(BLOCK_SIZE * 6, 2) then
                    ShowGameTips(GetS(15287),3)
                    return false
                end

                local id = self:NextRoomHandholdRequestId()
                self.handholdRequestId = id
                self:StartRoomHandholdInviteCountdown(id, targetUin)
                if not SendHandholdToHost("invite", {requestId = id,
                    targetUin = targetUin, abilityId = abilityId}) then
                    self.handholdRequestId = nil
                    self:ClearRoomHandholdInviteCountdown(id)
                    return false
                end
                if threadpool then
                    local world = CurWorld
                    threadpool:delay(HANDHOLD_INVITE_TIMEOUT, function()
                        if world ~= CurWorld or self.handholdRequestId ~= id then return end
                        self.handholdRequestId = nil
                        self:ClearRoomHandholdInviteCountdown(id)
                        ShowHandholdError("TIMEOUT")
                    end)
                end
                return true
            end

            RoomUIMgr.__hrl20261217RoomUIMgrInstalled = true
        end

        if not PlayerExpressionManager.__hrl20261217PlayerExpressionManagerInstalled then
            local function IsInHandhold(uin)
                if not Handhold or type(Handhold.GetHandholdNeighbor) ~= "function" then return false end
                return (tonumber(Handhold.GetHandholdNeighbor(uin, -1)) or 0) ~= 0
                    or (tonumber(Handhold.GetHandholdNeighbor(uin, 1)) or 0) ~= 0
            end

            -- 所有动作邀请都检查目标的牵手状态，开火车还要检查发起方。
            function PlayerExpressionManager:CanSendActionInvite(targetUin, actId)
                local roomUI = ModuleMgr and ModuleMgr:GetMgr("RoomUI")
                local function isHandholding(uin)
                    if not uin then return false end
                    if roomUI and roomUI.IsRoomHandholding and roomUI:IsRoomHandholding(uin) then return true end
                    return CurWorld and not CurWorld:isRemoteMode() and IsInHandhold(uin) or false
                end
                if isHandholding(targetUin) then
                    ShowGameTipsWithoutFilter(GetS(700033))
                    return false
                end

                local followType = self:IsFollowActionType(actId)
                -- 主机上的动作缓存可能尚未建立，补读静态动作配置识别开火车。
                if followType ~= 1 and DefMgr and actId then
                    local actDef = DefMgr:getPlayActDef(tonumber(actId) or actId)
                    followType = tonumber(actDef and actDef.FollowType) or followType
                end
                if followType ~= 1 then return true end
                local myUin = CurMainPlayer and CurMainPlayer:getUin()
                if isHandholding(myUin) then
                    ShowGameTipsWithoutFilter("牵手跑中无法发起开火车邀请")
                    return false
                end
                return true
            end

            function PlayerExpressionManager:SetInviteActId(actionData, inviteUin)
                --变形不能互动
                if CurMainPlayer:isShapeShift() then
                    ShowGameTipsWithoutFilter(GetS(700025))
                    return false
                end
                --骑乘不能互动
                if CurMainPlayer:GetPlayerControl():getRidingHorse() then
                    ShowGameTipsWithoutFilter(GetS(700027))
                    return false
                end
                if IsSocialActionOpen() == 0 then
                    --当前地图不支持播放多人互动动作
                    ShowGameTipsWithoutFilter(GetS(700020))
                    return false
                end
                standReportEvent("1003", "MAIN_LAYOUT", "InitiateAction", "click",{standby1 = actionData.ActID})
                local followType = self:IsFollowActionType(actionData.ActID)
                if not self:CanSendActionInvite(inviteUin or self.invite_uin, actionData.ActID) then return false end
                if followType > 0 and IsSocialFollowActionOpen() == 0 then
                    --当前地图不支持播放跟随动作
                    self.invite_actId = nil
                    ShowGameTipsWithoutFilter(GetS(700037))
                    return false
                end

                if inviteUin then
                    if self:GetMyFollowActId() > 0 and self:GetMyFollowActId() ~= actionData.ActID then
                        ShowGameTipsWithoutFilter(GetS(700032))
                        return false
                    end
                    self.invite_actId = nil
                    if not self:SetInvitePlayerUin(inviteUin) then
                        return false
                    end
                end
                self:CacheActionData(actionData)
                self.invite_actId = actionData.ActID

                local mainInterfaceCtrl = self:GetCurrentMainInterfaceCtrl()
                if mainInterfaceCtrl then
                    mainInterfaceCtrl:SetActionShowIcon(self:GetActionIconPath(actionData))
                end
                if self.invite_uin and self.invite_uin ~= CurMainPlayer:getUin() then
                    local followHeadUin, followPlayerNum, followUinList = self:GetFollowHeadByUin(self.invite_uin)
                    local followActId = self.FollowActorActId[followHeadUin]
                    if followHeadUin > 0 then
                        if followActId ~= self.invite_actId then
                            if inviteUin then
                                ShowGameTipsWithoutFilter(GetS(700033))
                            else
                                ShowGameTipsWithoutFilter(GetS(700034))
                            end
                            return false
                        end
                        local oldPlayer = GetWorldActorMgr(CurWorld):findPlayerByUin(self.invite_uin)
                        if oldPlayer then
                            oldPlayer:getBody():stopMotion("Aperture")
                        end
                        self.invite_uin = followHeadUin
                        local newPlayer = GetWorldActorMgr(CurWorld):findPlayerByUin(self.invite_uin)
                        if newPlayer then
                            newPlayer:getBody():playMotion("Aperture")
                        end
                    end
                    -- self:MoveToAccepterPos(self.invite_actId, true)
                    if not self:SendActionInvite() then
                        return false
                     end
                else
                    ShowGameTipsWithoutFilter("请选中你要互动的玩家")
                end
                self.choseActIdTime = MAX_ACTION_INVITE_TIME
                return true
            end

            -- 已有实例的退房回调会调用此方法，在注销定时器时一并清掉绕路点。
            function PlayerExpressionManager:UnregisterWorldSchedulers()
                if not self.worldActive then self.actionInviteWaypoint = nil end
                if self.schedulerTime1 then
                    GetInst("MiniUIScheduler"):unreg(self.schedulerTime1)
                    self.schedulerTime1 = nil
                end
                if self.schedulerTime2 then
                    GetInst("MiniUIScheduler"):unreg(self.schedulerTime2)
                    self.schedulerTime2 = nil
                end
            end

            --更新玩家寻路
            function PlayerExpressionManager:UpdatePlayerNavigator()
                -- 只有新移动会设置绕路点，这一段结束后再开始原有的目标点寻路。
                if self.actionInviteWaypoint then
                    if CurMainPlayer:getNavigator():noPath() then
                        self.actionInviteWaypoint = nil
                        CurMainPlayer:tryMoveTo(self.targetPos.x, self.targetPos.y, self.targetPos.z, 1, true)
                        self.startRunWay = true
                    end
                    return
                end
                if self.startRunWay then
                    --寻路完成
                    if CurMainPlayer:getNavigator():noPath() then
                        self.startRunWay = false
                        self:RotatePlayerView()
                        self.delayFun = 0 --避免互动动作等待时候又播放了动作
                    end
                    if self.startRunWay then
                        CurMainPlayer:getNavigator():tryMoveTo(self.targetPos.x, self.targetPos.y, self.targetPos.z, 1);
                    end
                end
            end

            local ACTION_INVITE_YAW_OFFSET = {[3] = 0, [4] = 180, [5] = -90, [6] = 90}

            local function adjustActionInviteTargetPos(actId, accepterPos, accepterLoco, targetPos, minSeparation)
                local offsetX = targetPos.x - accepterPos.x
                local offsetZ = targetPos.z - accepterPos.z
                local separation = math.max(math.abs(offsetX), math.abs(offsetZ))
                if separation >= minSeparation then return targetPos, false end

                if separation == 0 then
                    -- 配置偏移过小时，原生 WCoord 可能把 X/Z 偏移都截成零。
                    local storeActionMgr = GetInst("StoreActionMgr")
                    local actDef = storeActionMgr and storeActionMgr:GetActionDataByActID(actId) or {}
                    local posDirect = tonumber(actDef.PosDirect) or 0
                    local yawOffset = ACTION_INVITE_YAW_OFFSET[posDirect == 0 and 5 or posDirect]
                    if not yawOffset then return targetPos, false end

                    local direction = Yaw2FowardDir(accepterLoco:getRotateYaw() + yawOffset)
                    local sign = (tonumber(actDef.Distance) or 0) < 0 and -1 or 1
                    offsetX = direction.x * sign
                    offsetZ = direction.z * sign
                    separation = math.max(math.abs(offsetX), math.abs(offsetZ))
                end

                local scale = minSeparation / separation
                local x = accepterPos.x + math.floor(offsetX * scale + 0.5)
                local z = accepterPos.z + math.floor(offsetZ * scale + 0.5)
                return WCoord(x, targetPos.y, z), true
            end

            local function getActionInviteWaypoint(pos, accepterPos, targetPos, minSeparation)
                local dx, dz = accepterPos.x - pos.x, accepterPos.z - pos.z
                local tx, tz = targetPos.x - pos.x, targetPos.z - pos.z
                -- 对方投影在线段外，或到直线路径的距离超过碰撞间距时，直接走向目标点。
                local lengthSq = tx * tx + tz * tz
                if lengthSq == 0 and math.max(math.abs(dx), math.abs(dz)) > minSeparation then return nil end
                local dot = dx * tx + dz * tz
                local cross = dx * tz - dz * tx
                if dot < 0 or dot > lengthSq or cross * cross > minSeparation * minSeparation * lengthSq then
                    return nil
                end

                -- 以最终落点为原点，沿对方到落点的垂线选点，让第二段从侧面进入落点。
                local gx, gz = targetPos.x - accepterPos.x, targetPos.z - accepterPos.z
                if gx == 0 and gz == 0 then gx = 1 end
                local scale = BLOCK_SIZE / math.sqrt(gx * gx + gz * gz)

                local function segmentDistSq(a, b)
                    local vx, vz = b.x - a.x, b.z - a.z
                    local ax, az = accepterPos.x - a.x, accepterPos.z - a.z
                    local lenSq = vx * vx + vz * vz
                    local t = lenSq > 0 and math.max(0, math.min(1, (ax * vx + az * vz) / lenSq)) or 0
                    return (ax - t * vx) ^ 2 + (az - t * vz) ^ 2
                end
                -- 同一偏移下第二段等长，先试近侧。两格都不安全时再试三格。
                local best, bestDistSq
                for blocks = 2, 3 do
                    local ox = math.floor(-gz * scale * blocks + 0.5)
                    local oz = math.floor(gx * scale * blocks + 0.5)
                    local near = WCoord(targetPos.x + ox, targetPos.y, targetPos.z + oz)
                    local far = WCoord(targetPos.x - ox, targetPos.y, targetPos.z - oz)
                    if Pos3SquareDistToPos3(pos, near) > Pos3SquareDistToPos3(pos, far) then
                        near, far = far, near
                    end
                    for _, point in ipairs({near, far}) do
                        local distSq = math.min(segmentDistSq(pos, point), segmentDistSq(point, targetPos))
                        if distSq > minSeparation * minSeparation then return point end
                        if not best or distSq > bestDistSq then
                            best, bestDistSq = point, distSq
                        end
                    end
                end
                return best
            end

            function PlayerExpressionManager:MoveToAccepterPos(actId, isFirst, targetUin)
                --皮肤专属互动动作
                if actId < 100000 then
                    self:SetActionInviteStatus(1, targetUin)
                    self:PlayActionInviteAnim(actId, CurMainPlayer:getUin(), targetUin)
                    GetInst("PlayerExpressionManager"):ResetChosePlayer()
                    return
                end
                if not CurWorld then return end
                if isFirst then
                    self.findPathNum = 0
                end
                local accpetPlayer = GetWorldActorMgr(CurWorld):findPlayerByUin(self.invite_uin)
                local m_LocoMotion = accpetPlayer:getPosition()
                self.accpetPos = {x = m_LocoMotion.x, z = m_LocoMotion.z}
                local accepterLoco = accpetPlayer:getLocoMotion()
                self.accpetYaw = accepterLoco:getRotateYaw()
                self.targetPos = accpetPlayer:getSkinActTargetPos(actId, m_LocoMotion)
                self.actionInviteTargetAdjusted = false
                local minSeparation, inviterWidth
                if self:IsFollowActionType(actId) == 0 and WorldMgr:getRuleOptionID(GMRULE_COLLISIONPLAYER, 0, 0) ~= 2 then
                    inviterWidth = CurMainPlayer:getLocoMotion():GetBoundSize()
                    minSeparation = math.ceil((inviterWidth + accepterLoco:GetBoundSize()) / 2) + 21
                    self.targetPos, self.actionInviteTargetAdjusted =
                        adjustActionInviteTargetPos(actId, m_LocoMotion, accepterLoco, self.targetPos, minSeparation)
                end
                local mainInterfaceCtrl = self:GetCurrentMainInterfaceCtrl()
                if mainInterfaceCtrl then
                    mainInterfaceCtrl:SetActionChosePlayerIcon()
                    mainInterfaceCtrl:SetActionShowIcon()
                end
                self.actionInviteWaypoint = nil
                if minSeparation and CurMainPlayer:GetPlayerControl():isCharMovementOptimizeEnabled() then
                    local pos = CurMainPlayer:getPosition()
                    local dx, dz = m_LocoMotion.x - pos.x, m_LocoMotion.z - pos.z
                    -- 与 NavigationPath::pathFollow 默认到达判定一致。
                    if Pos3SquareDistToPos3(pos, self.targetPos) < inviterWidth * inviterWidth
                        and math.max(math.abs(dx), math.abs(dz)) > minSeparation then
                        self.startRunWay = false
                        self:RotatePlayerView()
                        self.delayFun = 0
                        return
                    end

                    local waypoint = getActionInviteWaypoint(pos, m_LocoMotion, self.targetPos, minSeparation)
                    if waypoint then
                        self.actionInviteWaypoint = waypoint
                        self.startRunWay = false
                        CurMainPlayer:tryMoveTo(waypoint.x, waypoint.y, waypoint.z, 1, true)
                        return
                    end
                end
                CurMainPlayer:tryMoveTo(self.targetPos.x, self.targetPos.y, self.targetPos.z, 1, true);
                self.startRunWay = true
            end

            function PlayerExpressionManager:RotatePlayerView()
                if not CurWorld then return end
                local function inviteFailed(type)
                    --2标记一下邀请已拒绝
                    self:SetActionInviteStatus(2, self.invite_uin)
                    GetInst("PlayerExpressionManager"):ResetChosePlayer()
                    standReportEvent("1003", "MAIN_LAYOUT", "InitiateAction", "failed",{standby1 = self.invite_actId, standby2 = type})
                end
                local accpetPlayer = GetWorldActorMgr(CurWorld):findPlayerByUin(self.invite_uin)
                if tolua.isnull(accpetPlayer) then
                    inviteFailed(1)
                    return
                end
                if CurMainPlayer:isInWater() or accpetPlayer:isInWater() then
                    inviteFailed(2)
                    ShowGameTips(GetS(700019),3)
                    return false
                end
                --物体阻挡检测
                local otherIsDivide = accpetPlayer.checkIsDivideByBlock and accpetPlayer:checkIsDivideByBlock(CurMainPlayer:getUin()) or false
                local selfIsDivide = CurMainPlayer.checkIsDivideByBlock and CurMainPlayer:checkIsDivideByBlock(self.invite_uin) or false
                if selfIsDivide or otherIsDivide then
                    inviteFailed(3)
                    ShowGameTips(GetS(15288),3)
                    return false
                end

                local IsFindPathAviad = function()
                    if self.findPathNum and self.findPathNum < 2 and PosSquareDistanceToPos(CurMainPlayer:getPosition(), accpetPlayer:getPosition()) <= math.pow(BLOCK_SIZE*5, 2) then
                        self.findPathNum = self.findPathNum + 1
                        self:MoveToAccepterPos(self.invite_actId)
                        return true
                    end
                    inviteFailed(4)
                    return false
                end

                -- 修正后的站位可能超出动作配置距离，按实际目标点保留一格的误差范围。
                local nearAdjustedTarget = self.actionInviteTargetAdjusted
                    and Pos3SquareDistToPos3(CurMainPlayer:getPosition(), self.targetPos) <= BLOCK_SIZE * BLOCK_SIZE
                if not nearAdjustedTarget and CurMainPlayer.checkNearEnough2SkinAct
                    and not CurMainPlayer:checkNearEnough2SkinAct(self.invite_uin, self.invite_actId) then
                    local findPath = IsFindPathAviad()
                    if findPath then return end
                    ShowGameTips(GetS(15287),3)
                    inviteFailed(5)
                    return false
                end

                if not self.invite_actId then
                    inviteFailed(6)
                    return false
                end

                local FollowType = self:IsFollowActionType(self.invite_actId)
                local m_LocoMotion = accpetPlayer:getPosition()
                local m_yaw = accpetPlayer:getLocoMotion():getRotateYaw()
                local pitch = accpetPlayer:getLocoMotion():getRotatePitch()
                if (self.accpetPos.x ~= m_LocoMotion.x or self.accpetPos.z ~= m_LocoMotion.z or self.accpetYaw ~= m_yaw) and FollowType == 0 then
                    local findPath = IsFindPathAviad()
                    if findPath then return end
                    ShowGameTips(GetS(700004),3)
                    inviteFailed(7)
                    return false
                end

                if not tolua.isnull(accpetPlayer) and accpetPlayer:getBody() and accpetPlayer:getBody().hasSeqPlaying and accpetPlayer:isDead() and not accpetPlayer:getBody():hasSeqPlaying(100100) then
                    ShowGameTips(GetS(700005),3)
                    inviteFailed(8)
                    return false
                end

                local inviterLoco = CurMainPlayer:getLocoMotion()
                if CurMainPlayer:GetPlayerControl():isCharMovementOptimizeEnabled() then
                    -- 新移动只设置朝向
                    inviterLoco:setRotateYaw(m_yaw)
                    inviterLoco:setRotatePitch(pitch)
                    CurMainPlayer:ResetBodyPos()
                else
                    -- 老移动保持原有逻辑
                    if self.targetPos and self.targetPos.x and self.targetPos.y and self.targetPos.z then
                        CurMainPlayer:setPosition(self.targetPos.x, self.targetPos.y, self.targetPos.z)
                    end
                    inviterLoco:gotoPosition(self.targetPos, m_yaw, pitch)
                end
                if FollowType == 0 and WorldMgr:getRuleOptionID(GMRULE_COLLISIONPLAYER, 0, 0) ~= 2 then
                    -- 落位后停止寻路或推挤留下的水平运动，保留垂直运动。
                    local motion = inviterLoco:GetMotion()
                    if motion.x ~= 0 or motion.z ~= 0 then
                        inviterLoco:SetMotionXZ(0, 0)
                    end
                end
                if CurMainPlayer.isNewMoveSyncSwitchOn and CurMainPlayer:isNewMoveSyncSwitchOn() then
                    CurMainPlayer:setMoveControlYaw(m_yaw);
                    CurMainPlayer:setMoveControlPitch(pitch);
                else
                    CurMainPlayer:setFaceYaw(m_yaw, true)
                end
                if FollowType == 0 then
                    local body = CurMainPlayer:getBody()
                    if body then body:rotateTo(m_yaw) end
                end
                self:SetActionInviteStatus(1, self.invite_uin, CurMainPlayer:getUin(), FollowType, self.invite_actId)
                self:PlayActionInviteAnim(self.invite_actId, CurMainPlayer:getUin(), self.invite_uin)
                GetInst("PlayerExpressionManager"):ResetChosePlayer(nil, nil, nil, FollowType == 2 or FollowType == 3)
                standReportEvent("1003", "MAIN_LAYOUT", "InitiateAction", "success",{standby1 = self.invite_actId})
            end

            function PlayerExpressionManager:ResetChosePlayer(isRefuse, notShowChose, isAction, keepInviteAccept)
                self.actionInviteWaypoint = nil
                local player = GetWorldActorMgr(CurWorld):findPlayerByUin(self.invite_uin)
                if player then
                    player:getBody():stopMotion("Aperture")
                end
                if isRefuse and self.invite_uin then
                    self:SendSkinActionInvite(4, self.invite_uin, nil)
                end
                if self.invite_actId then
                    standReportEvent("1003", "MAIN_LAYOUT", "EndAction", "success", {standby1 = self.invite_actId, standby2 = isAction and 1 or 2})
                end
                -- 冷却重试期间只关闭选择界面，已接受的邀请仍由主机校验、成功后消费。
                if keepInviteAccept and not isRefuse then
                    self:ClearPlayerInviteStatus(self.invite_uin)
                else
                self:SetActionInviteStatus(2, self.invite_uin)
                end
                self.invite_uin = nil
                self.invite_actId = nil
                self.waitInviteTime = 0
                self.chosePlayerTime = 0
                self.choseActIdTime = 0
                local mainInterfaceCtrl = self:GetCurrentMainInterfaceCtrl()
                if mainInterfaceCtrl then
                    mainInterfaceCtrl:SetActionShowIcon()
                    mainInterfaceCtrl:SetActionChosePlayerIcon()
                end
                self.notShowChose = notShowChose
            end

            PlayerExpressionManager.__hrl20261217PlayerExpressionManagerInstalled = true
        end

        if not NewFriendMgr.__hrl20261217NewFriendMgrInstalled then
            function NewFriendMgr:IsAbilityAction(actionId, callback)
                callback = callback or function(bol) end
                local cfg = ModuleMgr:GetCfg("NewFriend")
                cfg:GetDiaryCfg(function(diaryCfg)
                    local bolIsAbilityAction = false
                    if type(diaryCfg) == "table" and type(diaryCfg.interactionAbilityList) == "table" then
                        for _, ability in ipairs(diaryCfg.interactionAbilityList) do
                            if type(ability) == "table" and cfg:GetInteractionActionId(ability.id) == actionId then
                                bolIsAbilityAction = true
                            end
                        end
                    end
                    callback(bolIsAbilityAction)
                end)
            end

            local newFriendMgr = ModuleMgr and ModuleMgr:GetMgr("NewFriend")
            if newFriendMgr then
                newFriendMgr.IsAbilityAction = function(...)
                    return NewFriendMgr.IsAbilityAction(...)
                end
            end

            NewFriendMgr.__hrl20261217NewFriendMgrInstalled = true
        end

        if not MainInterfaceCtrl.__hrl20261217MainInterfaceCtrlInstalled then
            function MainInterfaceCtrl:Reset()
                self.super.Reset(self)
                self:RemoveGameEvent()
                self:UnRegisterEvents()
                self.handbookOverviewData = nil
                self.handbookOverviewChecked = false
                self.handbookOverviewRequesting = false
                self.handbookOverviewCallbacks = nil
                self.handbookHasReward = false
                self.__lastSetJoinBtnStatus = nil
                self.__lastSetJoinActId = nil
                if GetInst("MiniUIManager"):IsShown("chat_viewAutoGen") then
                    GetInst("MiniUIManager"):HideUI("chat_viewAutoGen")
                end
                -- 取消注册AI键盘事件
                if self.aiKeyboardEventKey then
                    GetInst("UGCCommon"):unRegKeyboradEvent(self.aiKeyboardEventKey)
                    self.aiKeyboardEventKey = nil
                end
                self:InvokeChild("OnReset")
                GongNengFrame_OnHide()
            end

            --设置跟随按钮状态 1:加入同款动作 2:退出同款动作 3:加入跟随动作 4:退出跟随动作
            function MainInterfaceCtrl:SetActionJoinBtnStatus(status, actId)
                status = status or 0

                self.__lastSetJoinBtnStatus = status
                self.__lastSetJoinActId = actId

                local checkSelfEnable = function()
                    local view = self.view
                    if not view or not view.widgets or not view.root or tolua.isnull(view.root) then
                        return false
                    end
                    local actionFollow = view.widgets.actionFollow
                    if not actionFollow or tolua.isnull(actionFollow) then
                        return false
                    end
                    local statusCtrl = actionFollow:getController("status")
                    if not statusCtrl or tolua.isnull(statusCtrl) then
                        return false
                    end
                    return true
                end
                if not checkSelfEnable() then
                    return
                end

                local setStatusFunc = function(status)
                    local view = self.view
                    local actionFollow = view.widgets.actionFollow
                    local statusCtrl = actionFollow:getController("status")
                    statusCtrl:setSelectedIndex(status)
                    actionFollow:setVisible(status ~= 0)
                    local actionFollowBtn = view.widgets.actionFollowBtn
                    if actId and actId ~= 0 and actionFollowBtn and not tolua.isnull(actionFollowBtn) then
                        -- 触发器牵手时客机可能还没有商城配置，先用动作 ID 对应的本地图标。
                        local actDef = GetInst("StoreActionMgr"):GetActionDataByActID(actId)
                        local iconPath = GetInst("PlayerExpressionManager"):GetActionIconPath(actDef or {ActID = actId})
                        if iconPath then
                            actionFollowBtn:setIcon(iconPath)
                        end
                    end
                end

                local newFriendMgr = ModuleMgr and ModuleMgr:GetMgr("NewFriend")
                if (status == 1 or status == 3) and newFriendMgr and newFriendMgr.IsAbilityAction then
                    newFriendMgr:IsAbilityAction(actId, function(ret)
                        if not checkSelfEnable()
                            or actId ~= self.__lastSetJoinActId
                            or status ~= self.__lastSetJoinBtnStatus then
                            return
                        end

                        setStatusFunc(ret and 0 or status)
                    end)
                else
                    setStatusFunc(status)
                end

            end

            MainInterfaceCtrl.__hrl20261217MainInterfaceCtrlInstalled = true
        end
    end,
},
{
    -- by xicihui 山茶花活动提示、背景适配及购券数量
    ver_list = "all",
    version_min = "1.62.0",
    version_max = "1.62.99",
    install = function()
        local main = "miniui/module/activity/timeLimited/Act_149/act_149_CamelliaMain/act_149_CamelliaMain"
        require(main .. "Ctrl.lua")
        require(main .. "Model.lua")
        require(main .. "View.lua")
        require(main .. "AutoGen.lua")
        require("miniui/module/activity/timeLimited/Act_149/act_149_CamelliaBuyGift/act_149_CamelliaBuyGiftModel.lua")

        ---@type act_149_CamelliaMainView
        local act_149_CamelliaMainView = ClassList["act_149_CamelliaMainView"]
        local getHandleNodes = act_149_CamelliaMainView.GetHandleNodes

        ---@return nil
        function act_149_CamelliaMainView:GetHandleNodes()
            getHandleNodes(self)
            -- 隐藏主界面两侧的阴影。
            self.root:getChild("n19"):setVisible(false)
            self.root:getChild("n18"):setVisible(false)
            -- 主界面的 m2_Center 对应 Center_Camellia 组件。
            self.widgets.tip_txt = self.widgets.center:getChild("m2_tip_txt")

            local bg = self.widgets.bg_loader
            bg:setWidth(self.root:getWidth())
            bg:addRelation(self.root, Width_RelationType)
            bg:setFill(5) -- SCALE_NO_BORDER_LoaderFillType，等比缩放无边框
        end
        
        ---@type act_149_CamelliaMainCtrl
        local act_149_CamelliaMainCtrl = ClassList["act_149_CamelliaMainCtrl"]
        local setActConfig = act_149_CamelliaMainCtrl.SetActConfig

        ---@return nil
        function act_149_CamelliaMainCtrl:SetActConfig()
            setActConfig(self)
            -- 左上角收集提示独立于中间的抽奖折扣提示。
            local cfg = self.model:GetActConfig()
            local collectTip = cfg and cfg.tip_str and cfg.tip_str.collect_tip
            if collectTip ~= nil then
                self.view.widgets.collect_tip = self.view.root:getChildByPath("UpLeft.tip_txt")
                self.view.widgets.collect_tip:setText(collectTip)
            end
        end

        local act_149_CamelliaBuyGiftModel = ClassList["act_149_CamelliaBuyGiftModel"]
        -- 读取本次打开弹窗时传入的缺券数量和充值回调。
        ---@return Act_149BuyGiftParam|nil
        function act_149_CamelliaBuyGiftModel:GetIncomingParam()
            return self.super.GetIncomingParam(self)
        end
    end
},
{
	-- 20261222 wangyu 恢复首页老玩家小镇引导的触发范围，迷你季不再依赖小镇引导标记 39
	ver_list = "all",
	version_min = "1.62.0",
	version_max = "1.62.99",
	install = function()
		require("miniui/module/homePage/HomePageView.lua")
		require("miniui/module/MiniSeasonSystem/MiniSeasonSystemMgr.lua")
		local HomePageView = ClassList["HomePageView"]
		local MiniSeasonSystemMgr = ClassList["MiniSeasonSystemMgr"]
		if not HomePageView or not MiniSeasonSystemMgr then
			MiniLog("[HomePageTownGuideMiniSeasonHotfix] missing HomePageView or MiniSeasonSystemMgr")
			return
		end

		function HomePageView:ShowNewbieGuideOLDPLAYERTOWNTIPS()
			local guideController = self:GetNewbieGuideController()
			if not guideController then return end
			-- 大厅标记会先于小镇引导完成，首页刷新时保留玩家正在操作的这一步。
			if guideController:getSelectedIndex() == 5 and not NewbieGuideManager:GetGuideFinishFlag(NewbieGuideManager.GUIDE_HOMEPAGE_Town) then return end
			-- 首页小镇入口关闭时跳过老玩家引导，保留原有完成状态。
			if GetInst('SocialHallDataMgr'):MiniTownIsOpenInHomePage()
				and NewbieGuideManager:GetGuideFinishFlag(NewbieGuideManager.GUIDE_HOMEPAGE_Town)
				and NewbieGuideManager:IsSwitch()
				and not NewbieGuideManager:CheckShowCreateRoleGuide()
				and not NewbieGuideManager:GetGuideFinishFlag(NewbieGuideManager.GUIDE_HOMEPAGE_OLDPLAYERTOWNTIPS) then
				guideController:setSelectedIndex(7)
			else
				self:ShowNewbieGuideOver()
			end
		end

		function MiniSeasonSystemMgr:CheckMSNewbieGuide(node)
			local activityMgr = GetInst("ActivityPopupManager")
			local view = self:GetHomePageView()
			if not view or not view:IsGuideOver() then
				return activityMgr:GetPopupFlowResult("SKIP")
			end

			local request = self.HomePopupMSRequest
			if not request or request.uin ~= node.uin or not request.ready then
				self.HomePopupMSPopupWaiting = node
				node.stage = "seasonData"
				activityMgr:WaitForHomePopupData(node, "seasonData", function()
					if self.HomePopupMSPopupWaiting == node then self.HomePopupMSPopupWaiting = nil end
					activityMgr:ResumeHomePopupNode(node)
				end)
				return activityMgr:GetPopupFlowResult("WAITING")
			end
			if not request.success then
				return activityMgr:GetPopupFlowResult("SKIP")
			end

			local backData = ModuleMgr:GetData("MiniSeasonSystem", "back_data") or {}
			if (backData.end_time or 0) <= getServerTime() or backData.pick_time then
				if NewbieGuideManager:GetGuideFinishFlag(NewbieGuideManager.GUIDE_HOMEPAGE_MINISEASON) then
					return activityMgr:GetPopupFlowResult("SKIP")
				end
				return activityMgr:QueueHomePopup(node, function()
					return self:TryShowHomeSeasonGuide(node)
				end)
			end

			return activityMgr:QueueHomePopup(node, function(finish)
				if (backData.end_time or 0) <= getServerTime() or backData.pick_time then return false end
				local uiMgr = GetInst("MiniUIManager")
				local function cancel()
					if not activityMgr:IsHomePopupNode(node)
						or (node.stage ~= "backReward" and node.stage ~= "series") then return end
					if not self:TryShowHomeSeasonGuide(node) then finish() end
				end
				node.stage = "backReward"
				uiMgr:OpenUI("MSBackRewardPopUp", "miniui/miniworld/MiniSeasonBackFlow", "MSBackRewardPopUpAutoGen", {
					cancel_callback = cancel,
					close_callback = function()
						if not activityMgr:IsHomePopupNode(node) or node.stage ~= "backReward" then return end
						node.stage = "series"
						local function onGo(opensSeason)
							if not activityMgr:IsHomePopupNode(node) or node.stage ~= "series" then return end
							self:SetMiniSeasonGuideFinished()
							node.stage = opensSeason and "seasonLobby" or "seriesJump"
							activityMgr:ReleaseActivity(node.activity)
							node.activity = nil
							if opensSeason then return self:WaitForHomeSeasonLobby(node) end
							return function() activityMgr:ResumeHomePopupAfterNavigation("seriesJump", node) end
						end
						local opened = activityMgr:TryOpenHomePopup("MSSeriesPopUpAutoGen", function()
							self:OpenMSSeriesPop({cancel_callback = cancel, sure_callback = onGo})
						end)
						if not opened then cancel() end
					end,
				})
				return uiMgr:IsShown("MSBackRewardPopUpAutoGen")
			end)
		end

		MiniLog("[HomePageTownGuideMiniSeasonHotfix] installed")
	end,
},
{
	-- 20261222 longjin 修复资源包无法编辑特效材质
	ver_list = "all",
	version_min = "1.62.0",
	version_max = "1.62.99",
	install = function()
		if not (UGCClassList and UGCClassList["UGCResourceCopyTaskMgr"]) then
			require("luascript.ugc.resource.UGCResourceCopyTaskMgr")
		end
		if not (ClassList and ClassList["ModPacksDataManager"]) then
			require("miniui/module/ugc/resourceLib/data/ModPacksDataManager.lua")
		end

		local okCjson, cjson = pcall(require, "cjson")
		if not okCjson then
			cjson = nil
		end

		local UGCResourceCopyTaskMgr = UGCClassList["UGCResourceCopyTaskMgr"] or {}
		function UGCResourceCopyTaskMgr:CanCopyResource(sourceRes)
			if not sourceRes then
				return false, "", "no_resource"
			end

			local assetType = sourceRes:GetAssetType()
			if assetType ~= UgcAssetType.MATERIAL and assetType ~= UgcAssetType.EFFECT then
				return false, "", "unsupported_type"
			end

			local modUuid = self:GetSourceModUuid(sourceRes)
			if modUuid == "" or modUuid == "map" then
				local authorUin = tonumber(sourceRes:GetAuthor()) or 0
				local selfUin = tonumber(AccountManager:getUin()) or 0
				-- authorUin=0 兼容刚创建、服务端作者尚未回填的地图本地资源。
				if authorUin > 0 and authorUin ~= selfUin then
					return false, "", "not_owner"
				end
				return true, "", "map_resource"
			end

			local authorUin = tonumber(sourceRes:GetAuthor()) or 0
			local selfUin = tonumber(AccountManager:getUin()) or 0
			-- 资源真实作者优先于承载它的 Mod 权限；作者未回填时仍按 Mod 权限判断。
			if authorUin > 0 and authorUin == selfUin then
				return true, modUuid, "own_resource"
			end

			local modDesc = ModPackMgr:GetModDescByUUID(modUuid, true)
			if not modDesc then
				return false, modUuid, "no_mod_desc"
			end

			if modDesc.iModPackType >= Pack_Res_Texture then
				return true, modUuid, "resource_package"
			end
			if tonumber(modDesc.iAuthorUin) == tonumber(AccountManager:getUin()) then
				return true, modUuid, "own_mod"
			end
			if modDesc.bOpenEdit then
				return true, modUuid, "editable_mod"
			end
			if modDesc.bOpenResource then
				return true, modUuid, "open_resource_mod"
			end
			return false, modUuid, "mod_not_editable"
		end

		local function FindReferenceModDesc(modUuid)
			local modDesc = ModPackMgr:GetModDescByUUID(modUuid, true)
			local parentModUuid = ""
			local modPackNum = ModPackMgr:GetModAndPackageNum(true)
			for index = 1, modPackNum do
				local modPack = ModPackMgr:GetModOrPackage(index - 1, true)
				local parentDesc = modPack:GetDesc()
				if parentDesc.sUuid == modUuid then
					modDesc = parentDesc
				end

				local dependCount = modPack:GetDependModCount()
				for dependIndex = 1, dependCount do
					local dependMod = modPack:GetDependModInfo(dependIndex - 1)
					if dependMod.sUuid == modUuid then
						modDesc = dependMod
						parentModUuid = parentDesc.sUuid
						break
					end
				end
				if parentModUuid ~= "" then
					break
				end
			end
			return modDesc, parentModUuid
		end

		local function GetModPackByUUID(uuid, isMap)
			if type(uuid) ~= "string" or uuid == "" then
				return nil
			end
			local useMap = isMap ~= false
			local editor = ModPackEditorMgr and ModPackEditorMgr.GetInstancePtr and ModPackEditorMgr:GetInstancePtr()
			if editor and type(editor.GetModByUUID) == "function" then
				local pack = editor:GetModByUUID(uuid, useMap)
				if pack then
					return pack
				end
			end
			if ModPackMgr and type(ModPackMgr.GetModByUUID) == "function" then
				local pack = ModPackMgr:GetModByUUID(uuid, useMap)
				if pack then
					return pack
				end
			end
			if ModPackMgr and type(ModPackMgr.GetModAndPackageNum) == "function"
				and type(ModPackMgr.GetModOrPackage) == "function" then
				local count = ModPackMgr:GetModAndPackageNum(useMap) or 0
				for i = 0, count - 1 do
					local pack = ModPackMgr:GetModOrPackage(i, useMap)
					local desc = pack and type(pack.GetDesc) == "function" and pack:GetDesc()
					if desc and desc.sUuid == uuid then
						return pack
					end
				end
			end
			return nil
		end

		local function GetMapModDescDirect(uuid)
			if type(uuid) ~= "string" or uuid == "" or uuid == "map" then
				return nil
			end
			local desc = ModPackMgr and ModPackMgr.GetModDescByUUID and ModPackMgr:GetModDescByUUID(uuid, true)
			if desc then
				return desc
			end
			local pack = GetModPackByUUID(uuid, true)
			return pack and type(pack.GetDesc) == "function" and pack:GetDesc() or nil
		end

		local function GetPrefabSourceModDesc(providerUuid, originUuid)
			if providerUuid == originUuid then
				local desc = GetMapModDescDirect(providerUuid)
				if desc then
					return desc
				end
				if ModPackMgr and type(ModPackMgr.GetModAndPackageNum) == "function"
					and type(ModPackMgr.GetModOrPackage) == "function" then
					return (FindReferenceModDesc(originUuid))
				end
				return nil
			end

			local provider = GetModPackByUUID(providerUuid, true)
			if provider and type(provider.GetDependModCount) == "function"
				and type(provider.GetDependModInfo) == "function" then
				for i = 0, (provider:GetDependModCount() or 0) - 1 do
					local dependency = provider:GetDependModInfo(i)
					if dependency and dependency.sUuid == originUuid then
						return dependency
					end
				end
			end
			local directOrigin = GetMapModDescDirect(originUuid)
			if directOrigin then
				return directOrigin
			end
			if ModPackMgr and type(ModPackMgr.GetModAndPackageNum) == "function"
				and type(ModPackMgr.GetModOrPackage) == "function" then
				return (FindReferenceModDesc(originUuid))
			end
			return nil
		end

		local function GetCopiedResourceSourceModDesc(resource, modUuid)
			if type(modUuid) ~= "string" or modUuid == "" or modUuid == "map" then
				return nil
			end
			local installed = ModPackMgr and ModPackMgr.GetModDescByUUID and ModPackMgr:GetModDescByUUID(modUuid, false)
			if installed then
				return installed
			end
			local rawMeta = resource and type(resource.GetExtraMeta) == "function" and resource:GetExtraMeta() or nil
			if (not rawMeta or rawMeta == "") and resource and type(resource.AsResArt) == "function" then
				local art = resource:AsResArt()
				rawMeta = art and type(art.GetExtraMeta) == "function" and art:GetExtraMeta() or nil
			end
			if type(rawMeta) == "string" and rawMeta ~= "" then
				local decodeFn = (type(cjson) == "table" and type(cjson.decode) == "function" and cjson.decode)
					or (type(JSON) == "table" and type(JSON.decode) == "function" and function(s) return JSON:decode(s) end)
				local ok, meta = false, nil
				if decodeFn then
					ok, meta = pcall(decodeFn, rawMeta)
				end
				local depInfo = ok and type(meta) == "table" and meta.modSourceDependInfo or nil
				local routes = type(depInfo) == "table" and depInfo.routes or nil
				if type(routes) == "table" then
					for _, route in ipairs(routes) do
						if type(route) == "table" then
							local keyUuid, keyResId, keyVer = string.match(tostring(route.sourceKey or ""),
								"^([^@]+)@([^@]+)@([^@]+)@")
							local routeUuid = tostring(route.modUuid or route.originModId or keyUuid or "")
							if routeUuid == modUuid then
								local routeResId = tostring(route.modResId or route.resId or keyResId or "")
								local routeVer = tonumber(route.modVer or route.ver or keyVer)
								if routeResId ~= "" and routeVer and routeVer > 0 then
									return {
										sUuid = modUuid,
										sResId = routeResId,
										iPackVer = routeVer,
										iAuthorUin = tonumber(route.modAuthorUin or route.authorUin) or 0,
									}
								end
							end
						end
					end
				end
			end
			return nil
		end

		local function HasModCloudIdentity(desc)
			if not desc then
				return false
			end
			local resId = tostring(desc.sResId or "")
			local goodsId = tostring(desc.sGoodsId or desc.sGoodId or "")
			return (resId ~= "" and resId ~= "0") or (goodsId ~= "" and goodsId ~= "0")
				or (desc.sResUrl ~= nil and desc.sResUrl ~= "")
		end

		local function ResolveMapResourceParentModUuid(resource, originUuid)
			if resource and type(resource.GetModsStr) == "function" then
				local modsStr = tostring(resource:GetModsStr() or "")
				for modId in string.gmatch(modsStr, "([^,]+)") do
					if modId ~= "" and modId ~= "map" and modId ~= originUuid then
						local parentDesc = GetMapModDescDirect(modId)
						if parentDesc and HasModCloudIdentity(parentDesc) then
							return modId, nil
						end
					end
				end
			end
			if ModPackMgr and type(ModPackMgr.GetModAndPackageNum) == "function"
				and type(ModPackMgr.GetModOrPackage) == "function" then
				local refDesc, parentUuid = FindReferenceModDesc(originUuid)
				if type(parentUuid) == "string" and parentUuid ~= "" and parentUuid ~= originUuid then
					local parentDesc = GetMapModDescDirect(parentUuid)
					if parentDesc and HasModCloudIdentity(parentDesc) then
						return parentUuid, refDesc
					end
				end
				return "", refDesc
			end
			return "", nil
		end

		local ModPacksDataManager = ClassList["ModPacksDataManager"] or {}
		function ModPacksDataManager:CheckResourceEditPermission(logicId, assetType, onChecked, expectedProviderUuid, forCopy)
			if type(logicId) ~= "string" or logicId == "" then
				return not forCopy and expectedProviderUuid == nil
			end

			local mapMgr = UGCGetInst("UGCMapResourceMgr")
			local map = mapMgr and mapMgr:GetCurMap()
			local resource = map and map:GetResourceInfo(logicId)
			if not resource or resource:GetAssetType() ~= assetType then
				return not forCopy and expectedProviderUuid == nil
			end
			local isEffectOrMaterial = UgcAssetType
				and (assetType == UgcAssetType.EFFECT or assetType == UgcAssetType.MATERIAL)
			if forCopy and not isEffectOrMaterial and self:GetForeignCopyPackage(resource) then
				return false
			end

			local providerUuid = resource:GetCurMod()
			if expectedProviderUuid and providerUuid ~= expectedProviderUuid then
				return false
			end
			local modUuid = resource:GetOriginModId()
			local mapResource = not providerUuid or providerUuid == "" or providerUuid == "map"
			if mapResource and (not modUuid or modUuid == "" or modUuid == "map") then
				if forCopy then
					local owner = tonumber(resource:GetAuthor())
					return not owner or owner == 0 or owner == tonumber(AccountManager:getUin())
				end
				return true
			end

			local uin = tonumber(AccountManager:getUin())
			if not uin or uin <= 0 then
				return false
			end

			local originUuid = (type(modUuid) == "string" and modUuid ~= "" and modUuid ~= "map") and modUuid or providerUuid
			local providerDesc, originDesc = nil, nil
			if mapResource then
				local directOriginDesc = GetMapModDescDirect(originUuid)
				if directOriginDesc then
					providerUuid = originUuid
					providerDesc = directOriginDesc
					originDesc = directOriginDesc
				else
					local parentUuid, refDesc = ResolveMapResourceParentModUuid(resource, originUuid)
					if parentUuid ~= "" then
						providerUuid = parentUuid
						providerDesc = GetMapModDescDirect(parentUuid)
						originDesc = refDesc or GetPrefabSourceModDesc(parentUuid, originUuid)
							or GetCopiedResourceSourceModDesc(resource, originUuid)
					else
						providerUuid = originUuid
						originDesc = refDesc or GetCopiedResourceSourceModDesc(resource, originUuid)
						providerDesc = originDesc
					end
				end
			else
				if providerUuid == originUuid then
					originDesc = GetPrefabSourceModDesc(providerUuid, originUuid)
					providerDesc = originDesc
				else
					providerDesc = GetMapModDescDirect(providerUuid)
					if not providerDesc then
						return false
					end
					originDesc = GetPrefabSourceModDesc(providerUuid, originUuid)
						or GetCopiedResourceSourceModDesc(resource, originUuid)
				end
			end

			local resAuthor = type(resource.GetAuthor) == "function" and tonumber(resource:GetAuthor()) or 0
			local serverId = type(resource.GetServerId) == "function" and tostring(resource:GetServerId() or "") or ""

			local function evalLocalUnpublishedMod(uuid, desc)
				if not desc or HasModCloudIdentity(desc) then
					return nil
				end
				local installed = ModPackMgr and ModPackMgr.GetModDescByUUID and ModPackMgr:GetModDescByUUID(uuid, false)
				if installed and (HasModCloudIdentity(installed) or tonumber(installed.iAuthorUin) ~= uin) then
					return false
				end
				local mapDesc = GetMapModDescDirect(uuid)
				if mapDesc and (HasModCloudIdentity(mapDesc) or tonumber(mapDesc.iAuthorUin) ~= uin) then
					return false
				end
				return tonumber(desc.iAuthorUin) == uin
			end

			if providerUuid == originUuid then
				if not originDesc then
					if mapResource and resAuthor > 0 and resAuthor == uin and serverId == "" then
						return true
					end
					return false
				end
				if not HasModCloudIdentity(originDesc) then
					if not evalLocalUnpublishedMod(originUuid, originDesc) then
						return false
					end
					if resAuthor > 0 and resAuthor ~= uin then
						return false
					end
					if serverId ~= "" and resAuthor ~= uin then
						return false
					end
					return true
				end
			elseif not providerDesc then
				return false
			end

			local cloudQueryMods = {}
			local providerLocalPerm = nil
			local originLocalPerm = nil
			local originDeclaredAuthor = originDesc and tonumber(originDesc.iAuthorUin) or nil

			local function addCloudModQuery(uuid, desc)
				local rId = tostring(desc and desc.sResId or "")
				local ver = tonumber(desc and desc.iPackVer)
				if not rId:match("^[1-9]%d*$") or not ver or ver <= 0 or ver ~= math.floor(ver) then
					return false
				end
				cloudQueryMods[uuid] = {
					resId = rId,
					ver = ver,
					authorUin = tonumber(desc.iAuthorUin),
				}
				return true
			end

			if not HasModCloudIdentity(providerDesc) then
				if not evalLocalUnpublishedMod(providerUuid, providerDesc) then
					return false
				end
				providerLocalPerm = {owner = true, edit = true, copy = true, copyEffectMaterial = true, author = uin}
			else
				if not addCloudModQuery(providerUuid, providerDesc) then
					return false
				end
			end

			if originUuid ~= providerUuid then
				if originDesc and HasModCloudIdentity(originDesc) then
					if not addCloudModQuery(originUuid, originDesc) then
						return false
					end
				elseif originDesc then
					if evalLocalUnpublishedMod(originUuid, originDesc) then
						originLocalPerm = {owner = true, edit = true, copy = true, copyEffectMaterial = true, author = uin}
					elseif providerLocalPerm then
						return false
					end
				else
					if providerLocalPerm then
						return false
					end
				end
			end

			if not next(cloudQueryMods) then
				if resAuthor > 0 and resAuthor ~= uin then
					return false
				end
				if serverId ~= "" and resAuthor ~= uin then
					return false
				end
				return true
			end

			local mustBeOwner = not forCopy and not mapResource and isEffectOrMaterial
			local function evalPermission(req)
				if forCopy then
					if isEffectOrMaterial then
						return req.copyEffectMaterial == true
					end
					return req.copy == true
				elseif mustBeOwner then
					return req.owner == true
				end
				return req.edit == true
			end

			local session = map._prefabEditAuth
			if not session or session.uin ~= uin then
				session = {uin = uin, mods = {}}
				map._prefabEditAuth = session
			end
			local sourceKey = providerUuid .. ":" .. originUuid
			local sig = table.concat({
				tostring(providerDesc and providerDesc.sResId or ""),
				tostring(providerDesc and providerDesc.iPackVer or ""),
				tostring(providerDesc and providerDesc.iAuthorUin or ""),
				tostring(originDesc and originDesc.sResId or ""),
				tostring(originDesc and originDesc.iPackVer or ""),
				tostring(originDesc and originDesc.iAuthorUin or ""),
				"copy_em_v1",
			}, "|")
			local request = session.mods[sourceKey]
			if request and request.sig ~= sig then
				session.mods[sourceKey] = nil
				request = nil
			end
			if request then
				if request.callbacks and onChecked then
					request.callbacks[#request.callbacks + 1] = {fn = onChecked, eval = evalPermission}
					return nil
				end
				return evalPermission(request)
			end
			if not onChecked then
				return false
			end

			request = {
				sig = sig,
				callbacks = {{fn = onChecked, eval = evalPermission}},
			}
			session.mods[sourceKey] = request
			UGCGetInst("UGCResourceServer"):CheckModAuthors(map.owid, nil, cloudQueryMods, function(rejected, _, versions)
				if map._prefabEditAuth ~= session or session.mods[sourceKey] ~= request then
					return
				end
				if mapMgr:GetCurMap() ~= map or tonumber(AccountManager:getUin()) ~= uin then
					session.mods[sourceKey] = nil
					return
				end

				local types = UGCResourceDef.AssetUiType
				local function evalCloudMod(uuid, declaredAuthor)
					local cloud = versions and versions[uuid]
					local cloudAuthor = cloud and tonumber(cloud.uin)
					local cloudUuid = cloud and type(cloud.meta) == "table" and cloud.meta.uuid
					local cloudType = cloud and tonumber(cloud.rtype)
					local isPackage = cloudType and (cloudType == types.MaketModePackage or cloudType == types.MaketImagePackage
						or cloudType == types.MaketSoundPackage or cloudType == types.MaketMixPackage)
					local matchesSource = cloudUuid == uuid and (cloudType == types.PluginPackage or isPackage)
						and cloudAuthor and cloudAuthor > 0
						and (not declaredAuthor or declaredAuthor == 0 or cloudAuthor == declaredAuthor)
					if not matchesSource or not (isPackage or cloudAuthor == uin or cloud.editType ~= nil or cloud.openSource == 1) then
						return nil
					end
					local isOwner = cloudAuthor == uin
					local canEdit = isOwner or cloud.editType == 0 or cloud.openSource == 1
					local canCopy = isOwner or (not isPackage and canEdit)
					local canCopyEffectMaterial = canCopy or isPackage
					return {
						owner = isOwner,
						edit = canEdit,
						copy = canCopy,
						copyEffectMaterial = canCopyEffectMaterial,
						author = cloudAuthor,
						isPackage = isPackage == true,
						openSource = cloud.openSource == 1,
					}
				end

				local pPerm = providerLocalPerm or evalCloudMod(providerUuid, tonumber(providerDesc.iAuthorUin))
				local oPerm = nil
				if originUuid == providerUuid then
					oPerm = pPerm
				elseif cloudQueryMods[originUuid] then
					oPerm = evalCloudMod(originUuid, originDeclaredAuthor)
					if oPerm and pPerm and not oPerm.edit and pPerm.author == oPerm.author and not oPerm.isPackage then
						oPerm.edit = pPerm.edit
						oPerm.copy = pPerm.copy
						oPerm.copyEffectMaterial = pPerm.copyEffectMaterial
					end
				elseif originLocalPerm then
					oPerm = originLocalPerm
				elseif pPerm and not providerLocalPerm then
					local authorMatchesProvider = (not originDeclaredAuthor or originDeclaredAuthor == 0 or originDeclaredAuthor == pPerm.author)
						and (resAuthor == 0 or resAuthor == pPerm.author or resAuthor == uin)
						and (originDesc ~= nil or pPerm.openSource or resAuthor == pPerm.author)
					if authorMatchesProvider then
						oPerm = {
							owner = pPerm.owner,
							edit = pPerm.edit,
							copy = pPerm.copy,
							copyEffectMaterial = pPerm.copyEffectMaterial,
						}
					end
				end

				local failReason = nil
				if pPerm and oPerm then
					request.owner = pPerm.owner and oPerm.owner
					request.edit = pPerm.edit and oPerm.edit
					request.copy = pPerm.copy and oPerm.copy
					request.copyEffectMaterial = pPerm.copyEffectMaterial and oPerm.copyEffectMaterial
				else
					session.mods[sourceKey] = nil
					local isTimeout = type(rejected) == "table"
						and (rejected[providerUuid] == "lookup_timeout" or rejected[originUuid] == "lookup_timeout")
					failReason = isTimeout and "network_error" or "permission_denied"
				end

				local callbacks = request.callbacks
				request.callbacks = nil
				for _, entry in ipairs(callbacks) do
					local allowed = entry.eval(request)
					entry.fn(allowed, not allowed and (failReason or "permission_denied") or nil)
				end
			end)
			return nil
		end
	end,
},
}
