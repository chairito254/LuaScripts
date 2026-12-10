-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\HomeCarBuffUIUtils.lua

local Time = require("Core.Common.Time")
local HomeAddonData = require("Data.home_addon_data")
local HomeCarBuffUIUtils = {}

function HomeCarBuffUIUtils.getMergedBuffList(addOnIdList)
	local activeIdSet = {}

	for _, id in ipairs(addOnIdList) do
		activeIdSet[id] = true
	end

	local buffInfoByElement = {}

	for index, info in ipairs(HomeAddonData) do
		local buffInfo = buffInfoByElement[info.element]

		if not buffInfo then
			buffInfo = {
				canGet = false,
				num = 0,
				index = index,
				name = info.name,
				element = info.element
			}
			buffInfoByElement[info.element] = buffInfo
		end

		if activeIdSet[index] then
			buffInfo.num = buffInfo.num + info.num
			buffInfo.canGet = true
		end
	end

	local buffList = {}

	for _, buffInfo in pairs(buffInfoByElement) do
		table.insert(buffList, buffInfo)
	end

	table.sort(buffList, function(a, b)
		return a.index < b.index
	end)

	return buffList
end

function HomeCarBuffUIUtils.getCurrentGainEffectText()
	local curTime = Time.getSecond()
	local endTime = pg.me.campAddOnEndTs or 0
	local buffIdList = pg.me.campAddOnIds or {}

	if endTime == 0 or endTime < curTime or #buffIdList == 0 then
		return ""
	end

	local buffList = HomeCarBuffUIUtils.getMergedBuffList(buffIdList)
	local text = pg.getFormatText(pg.getGameString("HOMECAMP_CURRENT_GAIN_EFFECT"), #buffIdList, #HomeAddonData) .. "\n"

	for _, buffInfo in ipairs(buffList) do
		if buffInfo.canGet then
			text = text .. pg.getLocalizationText(buffInfo.name) .. " +" .. buffInfo.num .. "%\n"
		end
	end

	return text
end

return HomeCarBuffUIUtils
