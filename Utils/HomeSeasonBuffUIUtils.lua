-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\HomeSeasonBuffUIUtils.lua

local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local NewbieBuffUIUtils = require("Utils.NewbieBuffUIUtils")
local ReturnBuffUIUtils = require("Utils.ReturnBuffUIUtils")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local HomeSeasonBuffData = require("Data.home_season_buff_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonBuffUIUtils = {}
local HOME_SEASON_BUFF_PREFIX = "__home_season_buff_"

local function nowSecond()
	return Time.secondCache or Time.getSecond()
end

local function localize(textId, ...)
	if type(textId) ~= "number" or textId == 0 then
		return ""
	end

	return pg.getLocalizationText(textId, ...) or ""
end

function HomeSeasonBuffUIUtils.isCountBuff(state)
	return (tonumber(state and state.effectCountLimit) or 0) > 0
end

function HomeSeasonBuffUIUtils.getRemainCount(state)
	local limit = tonumber(state and state.effectCountLimit) or 0
	local count = tonumber(state and state.effectCount) or 0

	return math.max(0, limit - count)
end

function HomeSeasonBuffUIUtils.getRemainText(remainCount)
	local timesText = pg.getFormatText(pg.getGameString("TIMES"), remainCount)

	return ClientTextUtils.concatByLanguage(pg.getGameString("REMAIN_TIMES"), timesText)
end

function HomeSeasonBuffUIUtils.isActive(state, now)
	if not state then
		return false
	end

	now = now or nowSecond()

	local buffTime = tonumber(state.buffTime) or 0

	if buffTime > 0 and buffTime <= now then
		return false
	end

	if HomeSeasonBuffUIUtils.isCountBuff(state) and HomeSeasonBuffUIUtils.getRemainCount(state) <= 0 then
		return false
	end

	return true
end

function HomeSeasonBuffUIUtils.isHomeSeasonBuffInfo(buffInfo)
	return buffInfo and buffInfo.isHomeSeasonBuff == true
end

function HomeSeasonBuffUIUtils.getInstanceId(buffId)
	return HOME_SEASON_BUFF_PREFIX .. tostring(buffId)
end

function HomeSeasonBuffUIUtils.buildBuffInfo(buffId, state, pendingDuration)
	local row = HomeSeasonBuffData[tonumber(buffId) or buffId] or HomeSeasonBuffData[tonumber(state.buffId)]
	local isCountBuff = HomeSeasonBuffUIUtils.isCountBuff(state)
	local remainCount = isCountBuff and HomeSeasonBuffUIUtils.getRemainCount(state) or nil
	local name = localize(HomeSeasonConfigData.homeSeasonBuffTitle)
	local commonDesc = localize(HomeSeasonConfigData.homeSeasonBuffDesc)
	local desc = commonDesc .. localize(row and row.desc or 0, state.buffValue, state.effectCountLimit)
	local icon = HomeSeasonConfigData.homeSeasonBuffIcon or ""

	return {
		showOrder = -1,
		hideCountDown = true,
		isHomeSeasonBuff = true,
		templateId = 0,
		isDisplayed = true,
		instanceId = HomeSeasonBuffUIUtils.getInstanceId(state.buffId or buffId),
		buffId = tonumber(state.buffId or buffId) or buffId,
		icon = icon,
		name = name,
		desc = desc,
		buffValue = state.buffValue,
		expiredTime = tonumber(state.buffTime) or 0,
		pendingDuration = pendingDuration,
		isCountBuff = isCountBuff,
		remainCount = remainCount,
		remainText = isCountBuff and HomeSeasonBuffUIUtils.getRemainText(remainCount) or nil
	}
end

function HomeSeasonBuffUIUtils.getBuffInfos(player)
	local map = player and player.homeSeasonBuffStateMap

	if not map then
		return {}
	end

	local now = nowSecond()
	local claimTs = player.homeSeasonBuffClaimTs
	local claimDayKey = claimTs > 0 and TimeUtils.getServerDayBegin(claimTs) or 0
	local list = {}

	for buffId, state in pairs(map) do
		local pending = buffId == player.homeSeasonBuffClaimBuffId and claimTs > 0 and player.homeSeasonBuffSyncDayKey ~= claimDayKey

		if (not pending or TimeUtils.getServerDayBegin(now) == claimDayKey) and HomeSeasonBuffUIUtils.isActive(state, pending and claimTs or now) then
			local pendingDuration = pending and math.max(0, state.buffTime - claimTs) or nil

			list[#list + 1] = HomeSeasonBuffUIUtils.buildBuffInfo(buffId, state, pendingDuration)
		end
	end

	table.sort(list, function(a, b)
		return (tonumber(a.buffId) or 0) < (tonumber(b.buffId) or 0)
	end)

	return list
end

function HomeSeasonBuffUIUtils.getBuffInfo(player, buffId)
	buffId = tonumber(buffId) or buffId

	for _, info in ipairs(HomeSeasonBuffUIUtils.getBuffInfos(player)) do
		if info.buffId == buffId then
			return info
		end
	end

	return nil
end

function HomeSeasonBuffUIUtils.isInfoChanged(oldInfos, newInfos)
	if not oldInfos or not newInfos then
		return oldInfos ~= newInfos
	end

	if #oldInfos ~= #newInfos then
		return true
	end

	for i = 1, #oldInfos do
		local oldInfo = oldInfos[i]
		local newInfo = newInfos[i]

		if oldInfo.buffId ~= newInfo.buffId or oldInfo.desc ~= newInfo.desc or oldInfo.remainCount ~= newInfo.remainCount or oldInfo.expiredTime ~= newInfo.expiredTime or oldInfo.pendingDuration ~= newInfo.pendingDuration or oldInfo.isCountBuff ~= newInfo.isCountBuff then
			return true
		end
	end

	return false
end

function HomeSeasonBuffUIUtils.setBuffInfo(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local numUBaseText = objectReference:GetRefValue("numUBaseText")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local countDownUCountDown = objectReference:GetRefValue("countDownUCountDown")

	if data.isCountBuff then
		ClientTextUtils.setText(numUBaseText, tostring(data.remainCount or ""))
	else
		ClientTextUtils.setText(numUBaseText, "")
	end

	if iconUImage then
		iconUImage.url = nil

		if data.icon then
			iconUImage.url = data.icon
		end
	end

	button:TryChangePage("Buff_Type", "Up")

	if countDownUCountDown then
		countDownUCountDown:Stop()
		LuaUIUtils.setUIViewVisible(countDownUCountDown, false)
	end
end

local function makeRoom(buffList, maxCount)
	if not maxCount or maxCount > #buffList then
		return true
	end

	for i = #buffList, 1, -1 do
		local info = buffList[i]

		if not NewbieBuffUIUtils.isNewbieBuffInfo(info) and not ReturnBuffUIUtils.isReturnBuffInfo(info) and not HomeSeasonBuffUIUtils.isHomeSeasonBuffInfo(info) then
			table.remove(buffList, i)

			return true
		end
	end

	return false
end

function HomeSeasonBuffUIUtils.appendBuff(buffList, maxCount, player)
	if not buffList then
		return
	end

	for i = #buffList, 1, -1 do
		if HomeSeasonBuffUIUtils.isHomeSeasonBuffInfo(buffList[i]) then
			table.remove(buffList, i)
		end
	end

	if maxCount and maxCount <= 0 then
		return
	end

	for _, info in ipairs(HomeSeasonBuffUIUtils.getBuffInfos(player)) do
		if not makeRoom(buffList, maxCount) then
			return
		end

		buffList[#buffList + 1] = info
	end
end

function HomeSeasonBuffUIUtils.watch(uiComp)
	uiComp.homeSeasonBuffInfos = HomeSeasonBuffUIUtils.getBuffInfos(pg.me)

	if uiComp.homeSeasonBuffRefreshTimer then
		return
	end

	local function refreshBuffInfo()
		local infos = HomeSeasonBuffUIUtils.getBuffInfos(pg.me)

		if HomeSeasonBuffUIUtils.isInfoChanged(uiComp.homeSeasonBuffInfos, infos) then
			uiComp.homeSeasonBuffInfos = infos

			uiComp:refreshBuff(uiComp.curBuffPawn)
		end
	end

	uiComp.homeSeasonBuffRefreshTimer = uiComp:startTimer(refreshBuffInfo, 1, true)
end

return HomeSeasonBuffUIUtils
