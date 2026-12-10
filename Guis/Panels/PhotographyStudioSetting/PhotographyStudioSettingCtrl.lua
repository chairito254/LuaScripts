-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioSetting\\PhotographyStudioSettingCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local UIConst = require("Const.UIConst")
local PhotographyStudioSettingCtrl = Class.LightClass("PhotographyStudioSettingCtrl", UICtrl)

function PhotographyStudioSettingCtrl:onCreate(info)
	UICtrl.onCreate(self, info)
end

function PhotographyStudioSettingCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.view.btnClosePanalUButton.luaClick()
		self:closePanel()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtTipsUSDFText = objectReference:GetRefValue("txtTipsUSDFText")
		local btnSwitchUButton = objectReference:GetRefValue("btnSwitchUButton")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(txtTipsUSDFText, data.name)
		ClientTextUtils.setText(txtNameUSDFText, "")

		btnSwitchUButton.luaClick = nil
		btnSwitchUButton.luaSelectChanged = nil
		btnSwitchUButton.isSelected = data.switchStatus == true

		function btnSwitchUButton.luaSelectChanged(switchStatus)
			data.switchStatus = switchStatus

			data.func(switchStatus)

			if self.applySettingChanged then
				self.applySettingChanged()
			end
		end
	end
end

function PhotographyStudioSettingCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.applySettingChanged = info and info.applySettingChanged

	ClientTextUtils.setText(self.view.textUSDFText, pg.getGameString("APPEARANCE_OUTFIT_SETTING_TITLE"))
	ClientTextUtils.setText(self.view.txtDescriptionUSDFText, pg.getGameString("PHOTOGRAPHY_STUDIO_APPEARANCE_SETTING_DESC"))
	self.view.listUList:SetList(self.model:getSettings())
end

function PhotographyStudioSettingCtrl:closePanel()
	pg.global.ui:close(UIConst.UI_ID_PHOTOGRAPHY_STUDIO_SETTING)
end

function PhotographyStudioSettingCtrl:onDestroy()
	UICtrl.onDestroy(self)
end

return PhotographyStudioSettingCtrl
