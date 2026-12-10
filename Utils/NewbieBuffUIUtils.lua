-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\NewbieBuffUIUtils.lua

local Utils = require("Common.Utils.Utils")
local BenefitBuffUIBase = require("Utils.BenefitBuffUIBase")
local Time = require("Core.Common.Time")
local SysConfigData = require("Data.sys_config_data")
local NewbieBuffUIUtils = {}
local NEWBIE_BUFF_INSTANCE_ID = "__newbie_buff__"

function NewbieBuffUIUtils.setBuffInfo(button, data)
	BenefitBuffUIBase.setBuffInfo(button, data)
end

function NewbieBuffUIUtils.appendBuff(buffList, maxCount, player)
	BenefitBuffUIBase.appendBuff(buffList, maxCount, NEWBIE_BUFF_INSTANCE_ID, NewbieBuffUIUtils.getBuffInfo(player))
end

function NewbieBuffUIUtils.findBuffIndex(buffList)
	return BenefitBuffUIBase.findBuffIndex(buffList, NEWBIE_BUFF_INSTANCE_ID)
end

function NewbieBuffUIUtils.getBuffInfo(player)
	local isBuffEnabled = Utils.isNewbieBuffEnabled(player)

	if not isBuffEnabled or not BenefitBuffUIBase.isBuffSceneEnabled(player) then
		return nil
	end

	local isSelfEnabled = Utils.isNewbieBuffSelfEnabled(player)
	local buffTime = SysConfigData.newbie_buff_time
	local buffEndTime
	local sourceName = ""

	if isSelfEnabled then
		buffEndTime = player.newbieBuffLastTriggerTime + buffTime
	else
		buffEndTime = player.teamInfo.newbieBuffMaxEndTime
		sourceName = NewbieBuffUIUtils.getSourceName(player.teamInfo)
	end

	return {
		isDisplayed = true,
		hideCountDown = true,
		templateId = 0,
		isNewbieBuff = true,
		instanceId = NEWBIE_BUFF_INSTANCE_ID,
		icon = SysConfigData.newbie_buff_icon,
		duration = buffTime,
		expiredTime = buffEndTime,
		showOrder = -math.huge,
		sourceType = isSelfEnabled and 1 or 0,
		sourceName = sourceName
	}
end

function NewbieBuffUIUtils.isBuffSceneEnabled(player)
	return BenefitBuffUIBase.isBuffSceneEnabled(player)
end

function NewbieBuffUIUtils.getSourceName(teamInfo)
	if not teamInfo or not teamInfo.sortList or not teamInfo.membersInfo then
		return ""
	end

	local now = Time.secondCache or 0
	local sourceNames = {}

	for _, uid in ipairs(teamInfo.sortList) do
		local member = teamInfo.membersInfo[uid]
		local endTime = member and tonumber(member.newbieBuffEndTime)

		if endTime and now < endTime then
			sourceNames[#sourceNames + 1] = member.playerName
		end
	end

	return table.concat(sourceNames, pg.getGameString("INTERVAL_SYMBOL"))
end

function NewbieBuffUIUtils.watch(uiComp)
	BenefitBuffUIBase.watch(uiComp, "newbieBuffInfo", "newbieBuffRefreshTimer", NewbieBuffUIUtils.getBuffInfo)
end

function NewbieBuffUIUtils.isInfoChanged(oldInfo, newInfo)
	return BenefitBuffUIBase.isInfoChanged(oldInfo, newInfo)
end

function NewbieBuffUIUtils.isNewbieBuffInfo(buffInfo)
	return buffInfo ~= nil and buffInfo.isNewbieBuff == true
end

return NewbieBuffUIUtils
