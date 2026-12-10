-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\BenefitBuffUIBase.lua

local ClientTextUtils = require("Utils.ClientTextUtils")
local Utils = require("Common.Utils.Utils")
local SysConfigData = require("Data.sys_config_data")
local BenefitBuffUIBase = {}
local MARK_TOOLTIP_URL = "$UI_Node_Chat_Intimacy_Tips.prefab"

local function setViewVisible(uiView, visible)
	if IsNil(uiView) then
		return
	end

	if uiView.SetActiveFastest then
		uiView:SetActiveFastest(visible)
	else
		UIUtils.ScaleVisible(uiView.gameObject, visible)
	end
end

function BenefitBuffUIBase.isBenefitBuffInfo(buffInfo)
	if not buffInfo then
		return false
	end

	return buffInfo.isNewbieBuff == true or buffInfo.isReturnBuff == true
end

function BenefitBuffUIBase.isBuffSceneEnabled(player)
	local space = player and player.space

	if not space then
		return false
	end

	local spaceType = Utils.getSpaceType(space.sceneId)

	return not Utils.isSpaceDungeon(spaceType) and not Utils.isSpaceSpecialBattleMode(space)
end

function BenefitBuffUIBase.setBuffInfo(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local numUBaseText = objectReference:GetRefValue("numUBaseText")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local countDownUCountDown = objectReference:GetRefValue("countDownUCountDown")

	ClientTextUtils.setText(numUBaseText, "")

	if iconUImage then
		iconUImage.url = nil
		iconUImage.url = data.icon
	end

	button:TryChangePage("Buff_Type", "Up")

	if countDownUCountDown then
		countDownUCountDown:Stop()
		setViewVisible(countDownUCountDown, false)
	end
end

function BenefitBuffUIBase.findBuffIndex(buffList, instanceId)
	if not buffList or not instanceId then
		return 0
	end

	for i, info in ipairs(buffList) do
		if info.instanceId == instanceId then
			return i
		end
	end

	return 0
end

function BenefitBuffUIBase.appendBuff(buffList, maxCount, instanceId, info)
	if not buffList then
		return
	end

	local index = BenefitBuffUIBase.findBuffIndex(buffList, instanceId)

	if index > 0 then
		table.remove(buffList, index)
	end

	if not info then
		return
	end

	if maxCount and maxCount <= 0 then
		return
	end

	if maxCount and maxCount <= #buffList then
		local madeRoom = false

		for i = #buffList, 1, -1 do
			if not BenefitBuffUIBase.isBenefitBuffInfo(buffList[i]) then
				table.remove(buffList, i)

				madeRoom = true

				break
			end
		end

		if not madeRoom then
			return
		end
	end

	buffList[#buffList + 1] = info
end

function BenefitBuffUIBase.watch(uiComp, stateKey, timerKey, getBuffInfo)
	uiComp[stateKey] = getBuffInfo(pg.me)

	if uiComp[timerKey] then
		return
	end

	local function refreshBuffInfo()
		local info = getBuffInfo(pg.me)

		if BenefitBuffUIBase.isInfoChanged(uiComp[stateKey], info) then
			uiComp[stateKey] = info

			uiComp:refreshBuff(uiComp.curBuffPawn)
		end
	end

	uiComp[timerKey] = uiComp:startTimer(refreshBuffInfo, 1, true)
end

function BenefitBuffUIBase.isInfoChanged(oldInfo, newInfo)
	if not oldInfo or not newInfo then
		return oldInfo ~= newInfo
	end

	return oldInfo.instanceId ~= newInfo.instanceId or oldInfo.icon ~= newInfo.icon or oldInfo.expiredTime ~= newInfo.expiredTime or oldInfo.sourceType ~= newInfo.sourceType or oldInfo.sourceName ~= newInfo.sourceName
end

function BenefitBuffUIBase.getNewbieDisplayInfo()
	return {
		descKey = "NEWBIE_BUFF_DESC",
		titleKey = "CHAT_NEWBIE_MARK_TITLE",
		icon = SysConfigData.newbie_ui_buff_icon,
		buffAdd = SysConfigData.newbie_buff_add
	}
end

function BenefitBuffUIBase.getReturnDisplayInfo()
	return {
		descKey = "RETURN_BUFF_DESC",
		titleKey = "RETURN_BUFF_TITLE",
		icon = SysConfigData.return_buff_icon,
		buffAdd = SysConfigData.return_buff_add
	}
end

function BenefitBuffUIBase.getMarkDescription(markInfo)
	local buffAdd = markInfo and markInfo.buffAdd

	if not buffAdd then
		return ""
	end

	return pg.getFormatText(pg.getGameString(markInfo.descKey), string.format("%s%%", math.floor(buffAdd[1] * 100)), string.format("%s%%", math.floor(buffAdd[2] * 100)), string.format("%s%%", math.floor(buffAdd[3] * 100)))
end

function BenefitBuffUIBase.isNewbieMarkEnabled(playerInfo)
	local player = playerInfo

	if pg.me and playerInfo.uid == pg.me.uid then
		player = pg.me
	end

	return Utils.isNewbieBuffSelfEnabled(player)
end

function BenefitBuffUIBase.isReturnMarkEnabled(playerInfo)
	if pg.me and playerInfo.uid == pg.me.uid then
		return Utils.isReturnBuffSelfEnabled(pg.me)
	end

	local activityId = playerInfo.returnBuffActivityId or 0

	return activityId > 0 and Utils.isReturnBuffActivityEnabled(activityId)
end

function BenefitBuffUIBase.getPlayerMarkInfo(playerInfo)
	if not playerInfo then
		return nil
	end

	if BenefitBuffUIBase.isReturnMarkEnabled(playerInfo) then
		return BenefitBuffUIBase.getReturnDisplayInfo()
	end

	if BenefitBuffUIBase.isNewbieMarkEnabled(playerInfo) then
		return BenefitBuffUIBase.getNewbieDisplayInfo()
	end
end

function BenefitBuffUIBase.refreshMarkButton(button, markInfo)
	button:SetActive(markInfo ~= nil)

	if not markInfo then
		return
	end

	if button.icon then
		button.icon.url = markInfo.icon
	end

	button:SetHorizontalAlignment(CS.XGUI.EHorizontalAlignment.Center)

	button.tooltipTemplateUrl = MARK_TOOLTIP_URL

	function button.luaRenderTooltip(_, tooltip)
		local objectReference = tooltip.transform:GetComponent("ObjectReference")

		tooltip:TryChangePage("Type", 5)
		tooltip:TryChangePage("Ttile", 2)

		local buffIconUImage = objectReference:GetRefValue("buffIconUImage")

		if buffIconUImage then
			buffIconUImage.url = markInfo.icon
		end

		ClientTextUtils.setText(objectReference:GetRefValue("textTtileUSDFText"), pg.getGameString(markInfo.titleKey))
		ClientTextUtils.setText(objectReference:GetRefValue("textUSDFText"), BenefitBuffUIBase.getMarkDescription(markInfo))
	end

	button.enabledTooltip = true
end

return BenefitBuffUIBase
