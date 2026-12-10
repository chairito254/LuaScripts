-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\CommonBuffInfoTip\\CommonBuffInfoTipCtrl.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local logger = LoggerManager.getLogger("CommonBuffInfoTipCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local ClientAbilityUtils = require("Utils.ClientAbilityUtils")
local AbilityUtils = require("Common.Utils.AbilityUtils")
local AbilityConst = require("Common.Const.AbilityConst")
local UICtrl = require("Guis.UICtrl")
local CommonBuffInfoTipCtrl = Class.LightClass("CommonBuffInfoTipCtrl", UICtrl)
local ClientTextUtils = require("Utils.ClientTextUtils")
local BuffUIUtils = require("Utils.BuffUIUtils")
local HomeCarBuffUIUtils = require("Utils.HomeCarBuffUIUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local SysConfigData = require("Data.sys_config_data")
local HomelandConfigData = require("Data.homeland_config_data")
local HomeSeasonBuffUIUtils = require("Utils.HomeSeasonBuffUIUtils")
local Time = require("Core.Common.Time")
local EMPTY_TABLE = require("Core.Common.EmptyTable")

CommonBuffInfoTipCtrl.messages = {
	[MessageName.BUFF_LAYER_CHANGE] = {
		"onBuffLayerChange",
		true
	},
	[MessageName.HOME_SEASON_BUFF_CHANGE] = {
		"onHomeSeasonBuffChange",
		true
	}
}

function CommonBuffInfoTipCtrl:onCreate(data)
	UICtrl.onCreate(self, data)
end

function CommonBuffInfoTipCtrl:onOpen(data)
	UICtrl.onOpen(self, data)

	self.iData = data
end

function CommonBuffInfoTipCtrl:addListener()
	function self.view.rootCmp.luaCloseAction()
		self:close()
	end
end

function CommonBuffInfoTipCtrl:checkCanOpen(showNotice, data)
	if data == nil then
		return false
	end

	self.iData = data

	return true
end

function CommonBuffInfoTipCtrl:onShow()
	if self.iData == nil then
		return
	end

	self:refreshBuffInfo()

	local autoVer = self.iData.autoVer or false
	local autoHor = self.iData.autoHor or false

	self.view.rootCmp:SetAutoVertical(autoVer, autoHor)
	self.view.rootCmp:OpenPopup(self.iData.targetRect)
end

function CommonBuffInfoTipCtrl:refreshBuffInfo()
	local data = self.iData

	if data.templateId == HomelandConfigData.addOnDisplayBuffId then
		return self:refreshHomeCarBuffInfo(data)
	end

	if data.isHomeSeasonBuff then
		return self:refreshHomeSeasonBuffInfo(data)
	end

	if data.isNewbieBuff then
		return self:refreshNewbieBuffInfo(data)
	end

	if data.isReturnBuff then
		return self:refreshReturnBuffInfo(data)
	end

	self.view.rootCmp:TryChangePage("Info", 0)
	self.view.countDownUCountDown:Stop()

	local templateId = data.templateId
	local owner = data.ownerActorId and pg.getEntityByActorId(data.ownerActorId)
	local level = data.level
	local values

	if data.instanceId then
		local buff = owner and owner.actorBuff and owner.actorBuff:findBuff(data.instanceId)

		values = EMPTY_TABLE

		if buff and buff.buffData and not buff.isDestroyed and buff.buffData.templateId == templateId then
			values = buff.descCalcValues or EMPTY_TABLE
			level = values.level or buff.buffData.level
		end
	end

	local desc = ClientAbilityUtils.getBuffDesc(templateId, data.layer, level, data.petInfo, values, owner)

	ClientTextUtils.setText(self.view.buffDetailUText, pg.getLocalizationText(desc))

	if BuffUIUtils.checkIsElementBuff(templateId) then
		self.view.rootCmp:TryChangePage("InfoState", 2)

		local ecsContainer = self.view.ecsBuffUContainer

		if not ecsContainer:CheckURLLoaded() then
			ecsContainer:LoadDefaultUrlManually(function(content)
				BuffUIUtils.setBuffInfo(content, data)
			end)
		else
			BuffUIUtils.setBuffInfo(ecsContainer.content, data)
		end

		ClientTextUtils.setText(self.view.buffNameUText, pg.getLocalizationText(ClientAbilityUtils.getBuffName(templateId)))

		return
	end

	self.view.rootCmp:TryChangePage("InfoState", 0)

	local iconContainer = self.view.skillBuffUContainer

	if not iconContainer:CheckURLLoaded() then
		iconContainer:LoadDefaultUrlManually(function(content)
			BuffUIUtils.renderBuffIcon(content, data)
		end)
	else
		BuffUIUtils.renderBuffIcon(iconContainer.content, data)
	end

	local maxLayer = AbilityUtils.getBuffMaxLayer(templateId)

	ClientTextUtils.setText(self.view.buffNumUText, maxLayer > 1 and pg.getLocalizationText(data.layer or "") or "")

	if data.tag == AbilityConst.BUFF_TAG_POSITIVE then
		self.view.rootCmp:TryChangePage("BuffType", "Up")
	elseif data.tag == AbilityConst.BUFF_TAG_NEGATIVE then
		self.view.rootCmp:TryChangePage("BuffType", "Down")
	elseif LoggerManager.checkLogger(LoggerConst.WARN) then
		logger:warn("@sxy refreshBuffInfo>> invalid buff tag, neither positive nor negative")
	end

	ClientTextUtils.setText(self.view.buffNameUText, pg.getLocalizationText(ClientAbilityUtils.getBuffName(templateId)))
end

function CommonBuffInfoTipCtrl:refreshHomeCarBuffInfo(data)
	self.view.rootCmp:TryChangePage("InfoState", 1)
	self.view.rootCmp:TryChangePage("BuffType", "None")
	self.view.rootCmp:TryChangePage("Info", 1)
	self.view.rootCmp:TryChangePage("source", 1)
	ClientTextUtils.setText(self.view.buffNameUText, pg.getLocalizationText(ClientAbilityUtils.getBuffName(data.templateId)))
	ClientTextUtils.setText(self.view.buffNumUText, "")
	ClientTextUtils.setText(self.view.buffDetailUText, HomeCarBuffUIUtils.getCurrentGainEffectText())

	self.view.iconUImage.url = data.icon

	local curTime = Time.getSecond()
	local endTime = pg.me.campAddOnEndTs
	local countDownUCountDown = self.view.countDownUCountDown

	countDownUCountDown.luaFinished = nil

	countDownUCountDown:Stop()

	function countDownUCountDown.luaFinished()
		self:close()
	end

	if endTime == 0 or endTime < curTime then
		self.view.rootCmp:TryChangePage("Info", 0)
	else
		LuaUIUtils.setCountDownTime(countDownUCountDown, endTime, UIConst.TimeType.Full)
	end
end

function CommonBuffInfoTipCtrl:refreshHomeSeasonBuffInfo(data)
	self.view.rootCmp:TryChangePage("InfoState", 1)
	self.view.rootCmp:TryChangePage("BuffType", "None")
	self.view.rootCmp:TryChangePage("Info", 1)
	ClientTextUtils.setText(self.view.buffNameUText, data.name or "")
	ClientTextUtils.setText(self.view.buffNumUText, "")
	ClientTextUtils.setText(self.view.buffDetailUText, data.desc or "")

	if self.view.iconUImage then
		self.view.iconUImage.url = data.icon
	end

	local countDownUCountDown = self.view.countDownUCountDown

	countDownUCountDown.luaFinished = nil

	countDownUCountDown:Stop()

	if data.isCountBuff then
		self.view.rootCmp:TryChangePage("source", 0)
		ClientTextUtils.setText(self.view.textNameUSDFText, data.remainText or "")

		return
	end

	if data.pendingDuration then
		self.view.rootCmp:TryChangePage("source", 0)
		ClientTextUtils.setText(self.view.textNameUSDFText, LuaUIUtils.getCountDownString(data.pendingDuration, UIConst.TimeType.Full, true))

		return
	end

	self.view.rootCmp:TryChangePage("source", 1)
	ClientTextUtils.setText(self.view.textNameUSDFText, "")

	function countDownUCountDown.luaFinished()
		self:close()
	end

	LuaUIUtils.setCountDownTime(countDownUCountDown, data.expiredTime, UIConst.TimeType.Full)
end

function CommonBuffInfoTipCtrl:onHomeSeasonBuffChange()
	local data = self.iData

	if not data or not data.isHomeSeasonBuff then
		return
	end

	local info = HomeSeasonBuffUIUtils.getBuffInfo(pg.me, data.buffId)

	if not info then
		self:close()

		return
	end

	info.targetRect = data.targetRect
	info.autoVer = data.autoVer
	info.autoHor = data.autoHor
	self.iData = info

	self:refreshHomeSeasonBuffInfo(info)
end

function CommonBuffInfoTipCtrl:refreshNewbieBuffInfo(data)
	self.view.rootCmp:TryChangePage("InfoState", 1)
	self.view.rootCmp:TryChangePage("BuffType", "None")
	self.view.rootCmp:TryChangePage("Info", 1)
	self.view.rootCmp:TryChangePage("source", data.sourceType)
	ClientTextUtils.setText(self.view.buffNameUText, pg.getGameString("CHAT_NEWBIE_MARK_TITLE"))
	ClientTextUtils.setText(self.view.buffNumUText, "")

	local newbieBuffAdd = SysConfigData.newbie_buff_add
	local buffDesc = pg.getFormatText(pg.getGameString("NEWBIE_BUFF_DESC"), string.format("%s%%", math.floor(newbieBuffAdd[1] * 100)), string.format("%s%%", math.floor(newbieBuffAdd[2] * 100)), string.format("%s%%", math.floor(newbieBuffAdd[3] * 100)))

	ClientTextUtils.setText(self.view.buffDetailUText, buffDesc)

	local sourceText = pg.getGameString("ITEM_SOURCE") .. "：" .. data.sourceName

	ClientTextUtils.setText(self.view.textNameUSDFText, sourceText)

	self.view.iconUImage.url = data.icon

	local countDownUCountDown = self.view.countDownUCountDown

	LuaUIUtils.setCountDownTime(countDownUCountDown, data.expiredTime, UIConst.TimeType.Full)
end

function CommonBuffInfoTipCtrl:refreshReturnBuffInfo(data)
	self.view.rootCmp:TryChangePage("InfoState", 1)
	self.view.rootCmp:TryChangePage("BuffType", "None")
	self.view.rootCmp:TryChangePage("Info", 1)
	self.view.rootCmp:TryChangePage("source", data.sourceType)
	ClientTextUtils.setText(self.view.buffNameUText, pg.getGameString("RETURN_BUFF_TITLE"))
	ClientTextUtils.setText(self.view.buffNumUText, "")

	local returnBuffAdd = SysConfigData.return_buff_add
	local buffDesc = pg.getFormatText(pg.getGameString("RETURN_BUFF_DESC"), string.format("%s%%", math.floor(returnBuffAdd[1] * 100)), string.format("%s%%", math.floor(returnBuffAdd[2] * 100)), string.format("%s%%", math.floor(returnBuffAdd[3] * 100)))

	ClientTextUtils.setText(self.view.buffDetailUText, buffDesc)

	local sourceText = pg.getGameString("ITEM_SOURCE") .. "：" .. data.sourceName

	ClientTextUtils.setText(self.view.textNameUSDFText, sourceText)

	self.view.iconUImage.url = data.icon

	local countDownUCountDown = self.view.countDownUCountDown

	countDownUCountDown.luaFinished = nil

	countDownUCountDown:Stop()

	if (data.expiredTime or 0) > 0 then
		LuaUIUtils.setCountDownTime(countDownUCountDown, data.expiredTime, UIConst.TimeType.Full)
	end
end

function CommonBuffInfoTipCtrl:onBuffLayerChange(info)
	local data = self.iData

	if data == nil then
		return
	end

	if data.isNewbieBuff or data.isHomeSeasonBuff or data.isReturnBuff then
		return
	end

	if data.instanceId == info.instanceId then
		local templateId = data.templateId

		data.layer = info.newLayer

		if BuffUIUtils.checkIsElementBuff(templateId) then
			local ecsContainer = self.view.ecsBuffUContainer

			if ecsContainer:CheckURLLoaded() then
				BuffUIUtils.refreshBuffLayer(ecsContainer.content, data)
			end
		else
			local iconContainer = self.view.skillBuffUContainer

			if iconContainer:CheckURLLoaded() then
				BuffUIUtils.refreshBuffLayer(iconContainer.content, data)
			end
		end
	end
end

return CommonBuffInfoTipCtrl
