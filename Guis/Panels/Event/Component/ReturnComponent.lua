-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Event\\Component\\ReturnComponent.lua

local Class = require("Core.Framework.Class")
local EventContainerComponent = require("Guis.Panels.Event.Component.EventContainerComponent")
local ActivityConst = require("Common.Const.ActivityConst")
local UIConst = require("Const.UIConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientActivityUtils = require("Utils.ClientActivityUtils")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local SysConfigData = require("Data.sys_config_data")
local GrowthGiftSelectModel = require("Guis.Panels.GrowthGiftSelect.GrowthGiftSelectModel")
local PetPrototypeData = require("Data.pet_prototype_data")
local RedDotConst = require("Const.RedDotConst")
local ReturnComponent = Class.LightClass("ReturnComponent", EventContainerComponent)

ReturnComponent.PAGE = {
	Sign = 1,
	Task = 2
}

function ReturnComponent:findObjects()
	if not self:checkContentLoaded() then
		return
	end

	local ref = self.refUContainer.content:GetComponent("ObjectReference")

	self.signUButton = ref:GetRefValue("signUButton")
	self.taskUButton = ref:GetRefValue("taskUButton")
	self.signProcessBtnTitle = ref:GetRefValue("signProcessBtnTitle")
	self.taskProcessBtnTitle = ref:GetRefValue("taskProcessBtnTitle")
	self.poptextUSDFText = ref:GetRefValue("poptextUSDFText")
	self.iconUImage = ref:GetRefValue("iconUImage")
	self.petUImage = ref:GetRefValue("petUImage")
	self.btnBuffUButton = ref:GetRefValue("btnBuffUButton")
	self.signProcessUSDFText = ref:GetRefValue("signProcessUSDFText")
	self.taskProcessUSDFText = ref:GetRefValue("taskProcessUSDFText")
end

function ReturnComponent:addListener()
	self:initText()

	function self.signUButton.luaClick()
		self:openSubPage(ReturnComponent.PAGE.Sign)
	end

	function self.taskUButton.luaClick()
		self:openSubPage(ReturnComponent.PAGE.Task)
	end

	self:initBuffButton()
end

function ReturnComponent:initText()
	ClientTextUtils.setText(self.signProcessBtnTitle, pg.getGameString("RETURN_SIGN"))
	ClientTextUtils.setText(self.taskProcessBtnTitle, pg.getGameString("RETURN_TASK"))
	ClientTextUtils.setText(self.poptextUSDFText, pg.getGameString("RETURN_TASK_DETAIL"))
end

function ReturnComponent:initBuffButton()
	local button = self.btnBuffUButton
	local ref = button:GetComponent("ObjectReference")

	ref:GetRefValue("iconUImage").url = "$UI_Img_Event_Return_Btn.png"

	LuaUIUtils.generalSetBtnTextL10NCont(button, "txtNameUBaseText", "RETURN_BUFF_TITLE")

	button.enabledTooltip = false

	function button.luaClick()
		local buffAdd = SysConfigData.return_buff_add
		local desc = pg.getFormatText(pg.getGameString("RETURN_BUFF_DESC"), string.format("%s%%", math.floor(buffAdd[1] * 100)), string.format("%s%%", math.floor(buffAdd[2] * 100)), string.format("%s%%", math.floor(buffAdd[3] * 100)))

		pg.global.ui:open(UIConst.UI_ID_SIMPLE_TEXT_TIP, {
			infoText = desc,
			targetRect = button.rectTransform
		})
	end
end

function ReturnComponent:onTaskStageChanged()
	self:refreshPage()
end

function ReturnComponent:onActivityDayUpdated()
	self:refreshPage()
end

function ReturnComponent:openSubPage(page)
	pg.global.ui:open(UIConst.UI_ID_EVENT_RETURN, {
		eventId = self.eventId,
		page = page
	})
end

function ReturnComponent:refreshPage()
	if not self:checkContentLoaded() then
		return
	end

	self:refreshSignRewardIcon()
	self:refreshSelectedPetIcon()
	self:setEventTitle(nil, self.model:getReturnEndTime(self.eventId))

	local signTasks = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)
	local signCount = self.model:getReturnReceivedTaskCount(signTasks)

	ClientTextUtils.setText(self.signProcessUSDFText, string.format("%s %d/%d", pg.getGameString("RETURN_PROCESS"), signCount, #signTasks))

	local tasks = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Progress)
	local received = self.model:getReturnReceivedTaskCount(tasks)

	ClientTextUtils.setText(self.taskProcessUSDFText, string.format("%s %d/%d", pg.getGameString("RETURN_PROCESS"), received, #tasks))
	self:refreshRedDotState()
end

function ReturnComponent:refreshRedDotState()
	if not self:checkContentLoaded() then
		return
	end

	local state = ClientActivityUtils.getReturnRedDotState(self.eventId)

	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_SIGN_ENTRY, self.eventId), self.signUButton, state.sign ~= RedDotConst.RedDotStyle.NONE, RedDotConst.RedDotStyle.REWARD)
	pg.global.setRedDot(string.format(RedDotConst.RedDotPath.EVENT_RETURN_TASK_ENTRY, self.eventId), self.taskUButton, state.task ~= RedDotConst.RedDotStyle.NONE, state.task)
	self:refreshCommonNodeRedDot()
end

function ReturnComponent:refreshSignRewardIcon()
	local signList = self.model:getReturnTasks(self.eventId, ClientActivityUtils.ReturnTaskGroup.Sign)
	local lastTask = signList[#signList]

	if not lastTask then
		self.iconUImage.url = ""

		return
	end

	local rewards = LuaUIUtils.getRewardItemByDropId(lastTask.taskAward)
	local reward = rewards and rewards[1]

	self.iconUImage.url = lastTask.eventIcon or reward and LuaUIUtils.getIconByItemId(reward.id) or ""
end

function ReturnComponent:refreshSelectedPetIcon()
	local actData = self:getActivityData()
	local selectedDropId = actData and actData.selectedPetId or 0
	local defaultIcon = self.petUImage.defaultImageUrl

	if selectedDropId == 0 then
		self.petUImage.url = defaultIcon

		return
	end

	local rewardPetId = GrowthGiftSelectModel.getRewardPetIdByEgg(selectedDropId)
	local petCfg = rewardPetId and PetPrototypeData[rewardPetId]

	self.petUImage.url = petCfg and petCfg.iconName and LuaUIUtils.getPetIcon(petCfg.iconName, LuaUIUtils.PET_ICON) or defaultIcon
end

function ReturnComponent:onEnterPlayEvent()
	pg.game.audio:playEvent("SFX_UI_Tap_HuiLiu")
end

function ReturnComponent:onBeforeExitPage()
	EventContainerComponent.onBeforeExitPage(self)
	self.ctrl:setCommonTitle(false)
end

function ReturnComponent:getActivityData()
	local actData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.Return)

	return actData
end

return ReturnComponent
