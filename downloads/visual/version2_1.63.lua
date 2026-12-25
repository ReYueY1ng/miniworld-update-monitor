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
}
