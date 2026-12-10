-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PetIntimacy\\PetIntimacyCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local PetIntimacyLevelData = require("Data.pet_intimacy_level_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PetIntimacyCtrl = Class.LightClass("PetIntimacyCtrl", UICtrl)

PetIntimacyCtrl.TEMPLATE_INTRO = 0
PetIntimacyCtrl.TEMPLATE_LEVEL = 1

function PetIntimacyCtrl:addListener()
	function self.view.btnCloseUButton.luaClick()
		self:closePanel()
	end

	function self.view.listLevelUList.luaRenderItem(button, _, data)
		if data.tIndex == PetIntimacyCtrl.TEMPLATE_INTRO then
			self:renderIntroItem(button)
		else
			self:renderLevelItem(button, data)
		end
	end

	self.view.listLevelUList:SetRightStickScrollConsoleBar("CONSOLE_BAR_SCROLL_VIEW", -3)
end

function PetIntimacyCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	self.petInfo = info.petInfo or pg.me:getPetInfo(info.petId)

	ClientTextUtils.setText(self.view.txtTitleUSDFText, pg.getGameString("PET_INTIMACY_LEVEL_TIPS_TITLE"))

	local listData = {
		{
			tIndex = PetIntimacyCtrl.TEMPLATE_INTRO
		}
	}

	for levelId, levelData in ipairs(PetIntimacyLevelData) do
		listData[#listData + 1] = {
			tIndex = PetIntimacyCtrl.TEMPLATE_LEVEL,
			levelId = levelId,
			levelData = levelData
		}
	end

	self.view.listLevelUList:SetList(listData)
	self.view.listLevelUList:GoToIndex(0, true)
end

function PetIntimacyCtrl:renderIntroItem(button)
	local objectReference = button:GetComponent("ObjectReference")
	local txtDescUSDFText = objectReference:GetRefValue("txtDescUSDFText")

	ClientTextUtils.setText(txtDescUSDFText, pg.getGameString("PET_INTIMACY_LEVEL_TIPS_DESC"))

	button.luaClick = nil
end

function PetIntimacyCtrl:renderLevelItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	local txtLevelUSDFText = objectReference:GetRefValue("txtLevelUSDFText")
	local txtDetailsUSDFText = objectReference:GetRefValue("txtDetailsUSDFText")

	ClientTextUtils.setText(txtTitleUSDFText, pg.getFormatText(pg.getGameString("PET_INTIMACY_LEVEL_DESC"), data.levelId))
	ClientTextUtils.setText(txtLevelUSDFText, tostring(data.levelId))
	ClientTextUtils.setText(txtDetailsUSDFText, pg.getLocalizationText(data.levelData.levelDesc))

	button.luaClick = nil
end

function PetIntimacyCtrl:onDestroy()
	self.view.btnCloseUButton.luaClick = nil
	self.view.listLevelUList.luaRenderItem = nil

	UICtrl.onDestroy(self)
end

return PetIntimacyCtrl
