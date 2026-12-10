-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\RogueAutoUnlockPopup\\RogueAutoUnlockPopupCtrl.lua

local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RogueDifficultyData = require("Data.rogue_difficulty_data")
local RogueUtils = require("Utils.RogueUtils")
local RogueAutoUnlockPopupCtrl = Class.LightClass("RogueAutoUnlockPopupCtrl", UICtrl)

function RogueAutoUnlockPopupCtrl:addListener()
	function self.view.confirmBtn.luaClick()
		self:close()
	end

	function self.view.listUList.luaRenderItem(button, index, data)
		self:renderDifficultyItem(button, index, data)
	end
end

function RogueAutoUnlockPopupCtrl:onOpen(info)
	UICtrl.onOpen(self, info)

	local lastMaxUnlockLabel = info and info.lastMaxUnlockLabel or 0
	local seasonId = info and info.seasonId

	self:initView(lastMaxUnlockLabel, seasonId)
end

function RogueAutoUnlockPopupCtrl:initView(lastMaxUnlockLabel, seasonId)
	self.difficultyLevelMap = self:getDifficultyLevelMap(seasonId)

	local listData = self:getDifficultyList(lastMaxUnlockLabel - 1)

	self.view.listUList:SetList(listData)

	local description = pg.getGameString("Rogue_Auto_Unlock_Desc")

	ClientTextUtils.setText(self.view.textContentUSDFText, pg.getFormatText(description, self:getLabelName(lastMaxUnlockLabel, true), self:getLabelNames(lastMaxUnlockLabel)))
end

function RogueAutoUnlockPopupCtrl:getLabelNames(maxDifficultyLabel)
	maxDifficultyLabel = tonumber(maxDifficultyLabel) or -1

	local labelNames = {}

	for difficultyLabel = 0, maxDifficultyLabel - 1 do
		if self.difficultyLevelMap[difficultyLabel] then
			labelNames[#labelNames + 1] = self:getLabelName(difficultyLabel, true)
		end
	end

	return table.concat(labelNames, pg.getGameString("INTERVAL_SYMBOL"))
end

function RogueAutoUnlockPopupCtrl:getDifficultyLevelMap(seasonId)
	local difficultyLevelMap = {}
	local towerElementType

	for _, levelId in ipairs(RogueUtils.getRogueLevelIdsBySeason(seasonId)) do
		local levelData = RogueDifficultyData[levelId]

		if levelData then
			towerElementType = towerElementType or levelData.elementType

			if levelData.elementType == towerElementType and difficultyLevelMap[levelData.difficultyLabel] == nil then
				difficultyLevelMap[levelData.difficultyLabel] = levelData
			end
		end
	end

	return difficultyLevelMap
end

function RogueAutoUnlockPopupCtrl:getDifficultyList(maxDifficultyLabel)
	local difficultyList = {}

	for difficultyLabel = 0, tonumber(maxDifficultyLabel) or -1 do
		local levelData = self.difficultyLevelMap[difficultyLabel]

		if levelData then
			difficultyList[#difficultyList + 1] = {
				difficultyLabel = levelData.difficultyLabel
			}
		end
	end

	return difficultyList
end

function RogueAutoUnlockPopupCtrl:renderDifficultyItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

	ClientTextUtils.setText(txtNameUSDFText, self:getLabelName(data.difficultyLabel))
end

function RogueAutoUnlockPopupCtrl:getLabelName(difficultyLabel, useSymbol)
	local levelData = self.difficultyLevelMap and self.difficultyLevelMap[difficultyLabel]
	local label = levelData and pg.getLocalizationText(levelData.difficulty) or ""

	if useSymbol then
		local symbol = string.format("<color=#DA8000>%s</color>", pg.getGameString("Rogue_Auto_Unlock_Label"))

		label = pg.getFormatText(symbol, label)
	end

	return label
end

return RogueAutoUnlockPopupCtrl
