-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomelandPlotDesign\\HomelandPlotDesignCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("HomelandPlotDesignCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientHomelandUtils = require("Utils.ClientHomelandUtils")
local ClientConst = require("Const.ClientConst")
local Const = require("Common.Const.Const")
local UIConst = require("Const.UIConst")
local NoticeDef = require("Common.NoticeDef")
local Utils = require("Common.Utils.Utils")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local HomeObjectData = require("Data.home_object_data")
local HomeUpgradeData = require("Data.home_upgrade_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomelandPlotManageNewModel = require("Guis.Panels.HomelandPlotManageNew.HomelandPlotManageNewModel")
local HomelandPlotDesignCtrl = Class.LightClass("HomelandPlotDesignCtrl", UICtrl)

HomelandPlotDesignCtrl.modelClz = HomelandPlotManageNewModel

local HOME_OBJECT_TYPE_PRODUCE = 1

HomelandPlotDesignCtrl.messages = {
	[MessageName.HOMELAND_BLUEPRINT_BUILD_RESULT] = {
		"onBlueprintBuildResult",
		true
	}
}

function HomelandPlotDesignCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.applyInfo = info
	self.isApplying = false

	self:initPlotDesignPageInfo(info)
end

function HomelandPlotDesignCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:close()
	end

	function self.view.btnSaveUButton.luaClick()
		self:onSaveBtnClick()
	end

	function self.view.btnApplyUButton.luaClick()
		self:onApplyBtnClick()
	end

	function self.view.listPlotUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local uINodeHomeManagePlotItemUButton = objectReference:GetRefValue("uINodeHomeManagePlotItemUButton")
		local selectedState32UComponent = objectReference:GetRefValue("selectedState32UComponent")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
		local txtUnlockUSDFText = objectReference:GetRefValue("txtUnlockUSDFText")

		uINodeHomeManagePlotItemUButton:TryChangePage("State", data.enableUnlock)
		ClientTextUtils.setText(txtNameUSDFText, ClientTextUtils.concatByLanguage(pg.getGameString("HOMELAND_PLOT"), data.displayLevel))
		ClientTextUtils.setText(txtUnlockUSDFText, pg.getGameString("HOMELAND_PLOT_UNLOCKABLE"))

		button.interactable = data.enableUnlock ~= self.model.ENABLEUNLOCK_TYPE.CannotUnlock
	end

	function self.view.listPlotUList.luaSelectedChanged(uList, isSelected)
		if not isSelected or not uList.selectedItem then
			return
		end

		self:refreshPlotDetail(uList.selectedItem)
	end

	function self.view.listTabUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local name1 = objectReference:GetRefValue("name1")
		local name2 = objectReference:GetRefValue("name2")

		ClientTextUtils.setText(name1, data.name)
		ClientTextUtils.setText(name2, data.name)
	end

	function self.view.listTabUList.luaSelectedChanged(uList, isSelected)
		if not isSelected then
			return
		end

		self:refreshPlotList(uList.selectedItem.areaId)
	end

	function self.view.listDetailUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
		local txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")
		local btnArrowUButton = objectReference:GetRefValue("btnArrowUButton")
		local listItemUList = objectReference:GetRefValue("listItemUList")

		ClientTextUtils.setText(txtTitleUSDFText, data.title)

		local countText = self.applyInfo.isSave and data.count or data.ownedCount .. "/" .. data.count

		ClientTextUtils.setText(txtNumUSDFText, countText)

		local expanded = true

		button:TryChangePage("List", 0)
		button:TryChangePage("Build", data.canNotBuild and 1 or 0)

		function btnArrowUButton.luaClick()
			expanded = not expanded

			button:TryChangePage("List", expanded and 0 or 1)
		end

		function listItemUList.luaRenderItem(itemButton, itemIndex, itemData)
			LuaUIUtils.renderItem(itemButton, itemData)

			if not self.applyInfo.isSave then
				local itemReference = itemButton:GetComponent("ObjectReference")
				local txtNumUText = itemReference:GetRefValue("txtNumUText")
				local ownNumText = LuaUIUtils.formatShortItemNum(itemData.ownNum)

				if itemData.ownNum < itemData.num then
					ownNumText = string.format("<style=%s>%s</style>", UIConst.ITEM_STATE_COLOR[UIConst.ITEM_STATE.LACK], ownNumText)
				end

				local needNumText = LuaUIUtils.formatShortItemNum(itemData.num)

				ClientTextUtils.setText(txtNumUText, string.format("<nobr>%s/%s</nobr>", ownNumText, needNumText))
			end
		end

		listItemUList:SetList(data.items)
	end
end

function HomelandPlotDesignCtrl:initPlotDesignPageInfo(info)
	ClientTextUtils.setText(self.view.tMPUSDFText, pg.getGameString("HOMELAND_PLOT_SELECT_TITLE"))
	ClientTextUtils.setText(self.view.txtTipsUSDFText, pg.getGameString("HOMELAND_PLOT_BOUNDARY_TIPS"))
	ClientTextUtils.setText(self.view.txtSaveUSDFText, pg.getGameString("HOMELAND_COMPOSE_SAVE_PLAN"))
	ClientTextUtils.setText(self.view.txtApplyUSDFText, pg.getGameString("HOMELAND_COMPOSE_APPLY_PLAN"))
	self.view.btnSaveUButton:SetActive(info.isSave)
	self.view.btnApplyUButton:SetActive(not info.isSave)

	self.view.listPlotUList.rowCount = self.model.GRID_LINE_COUNT
	self.view.listPlotUList.colCount = self.model.GRID_COLUMN_COUNT

	local isBuildAreaLocked = pg.game.home:checkAreaLocked(Const.HOMELAND_AREA_TYPE.BUILD)

	self.view.listTabUList:SetActive(not isBuildAreaLocked)
	self.view.listTabUList:SetList({
		{
			tIndex = 0,
			name = pg.getGameString("HOMELAND_PLOT_PRODUCE"),
			areaId = Const.HOMELAND_AREA_TYPE.PRODUCE
		},
		{
			tIndex = 1,
			name = pg.getGameString("HOMELAND_PLOT_BUILD"),
			areaId = Const.HOMELAND_AREA_TYPE.BUILD
		}
	})
	self.view.listTabUList:SelectItem(not isBuildAreaLocked and info and info.areaId == Const.HOMELAND_AREA_TYPE.BUILD and 1 or 0)
end

function HomelandPlotDesignCtrl:refreshPlotList(areaId)
	self.view.widget:TryChangePage("Type", areaId == Const.HOMELAND_AREA_TYPE.PRODUCE and 1 or 0)

	local produceAreaZoneCount = 0

	if areaId == Const.HOMELAND_AREA_TYPE.BUILD then
		local zoneUnlockData = HomeLandUtils.getHomelandZoneUnlockData()

		for _, zoneData in pairs(zoneUnlockData) do
			if zoneData.areaId == Const.HOMELAND_AREA_TYPE.PRODUCE then
				produceAreaZoneCount = produceAreaZoneCount + 1
			end
		end
	end

	local plotList = self.model:getPlotList(areaId)

	for _, data in ipairs(plotList) do
		data.displayLevel = data.level - produceAreaZoneCount

		if data.enableUnlock == self.model.ENABLEUNLOCK_TYPE.Unlockable then
			data.enableUnlock = self.model.ENABLEUNLOCK_TYPE.CannotUnlock
		end
	end

	self.view.listPlotUList:SetList(plotList)

	local defaultIndex = self.model:getZoneIndexByLevel(produceAreaZoneCount + 1, areaId)

	if defaultIndex then
		self.view.listPlotUList:SelectItem(defaultIndex)
	else
		self.view.listDetailUList:SetList({})
		self.view.widgetUWidget:SetActive(false)
		ClientTextUtils.setText(self.view.txtTitleUSDFText, self.applyInfo.isSave and "" or self.applyInfo.blueprintName)
	end
end

function HomelandPlotDesignCtrl:isOrnamentInPlot(ornamentInfo, zoneData)
	local objectData = HomeObjectData[ornamentInfo.homeId]
	local position = ornamentInfo:getPosition()
	local offsetX = math.abs(position.x - zoneData.prefabPos[1])
	local offsetZ = math.abs(position.z - zoneData.prefabPos[2])
	local plotHalfX = Const.HomelandZoneWidth * 0.5
	local plotHalfZ = Const.HomelandZoneHeight * 0.5

	if plotHalfX < offsetX or plotHalfZ < offsetZ then
		return false, false
	end

	local boundSize = objectData.boundSize or {
		1,
		1
	}
	local scale = ornamentInfo:getScale()
	local halfX = boundSize[1] * scale.x * 0.5
	local halfZ = boundSize[2] * scale.z * 0.5

	if ornamentInfo:checkIsVertical() then
		halfX, halfZ = halfZ, halfX
	end

	local crossesBoundary = plotHalfX < offsetX + halfX or plotHalfZ < offsetZ + halfZ

	return not crossesBoundary, crossesBoundary
end

function HomelandPlotDesignCtrl:refreshPlotDetail(plotInfo)
	local zoneData = HomeLandUtils.getHomelandZoneUnlockData()[plotInfo.level]
	local areaId = self.view.listTabUList.selectedItem.areaId

	if self.applyInfo.isSave then
		ClientTextUtils.setText(self.view.txtTitleUSDFText, ClientTextUtils.concatByLanguage(pg.getGameString("HOMELAND_PLOT"), plotInfo.displayLevel))
	else
		ClientTextUtils.setText(self.view.txtTitleUSDFText, self.applyInfo.blueprintName)
	end

	local countMap = {}
	local boundaryCountMap = {}
	local homeSpace = pg.me.space

	if self.applyInfo.isSave then
		for ornamentId, ornamentInfo in pairs(homeSpace.ornament) do
			if ornamentInfo.areaId == areaId and not homeSpace:isTrashOrnament(ornamentId) then
				local homeId = ornamentInfo.homeId

				if self:isOrnamentInPlot(ornamentInfo, zoneData) then
					countMap[homeId] = (countMap[homeId] or 0) + 1
				else
					local position = ornamentInfo:getPosition()

					if math.abs(position.x - zoneData.prefabPos[1]) <= Const.HomelandZoneWidth * 0.5 and math.abs(position.z - zoneData.prefabPos[2]) <= Const.HomelandZoneHeight * 0.5 then
						boundaryCountMap[homeId] = (boundaryCountMap[homeId] or 0) + 1
					end
				end
			end
		end
	else
		for _, ornamentInfo in ipairs(self.applyInfo.ornaments) do
			local homeId = ornamentInfo.homeId

			countMap[homeId] = (countMap[homeId] or 0) + 1
		end
	end

	local homeIds = {}

	for homeId in pairs(countMap) do
		table.insert(homeIds, homeId)
	end

	table.sort(homeIds)

	local areaMismatchGroup = {
		count = 0,
		canNotBuild = true,
		title = pg.getGameString("HOMELAND_COMPOSE_AREA_NOT_MATCH"),
		items = {}
	}
	local facilityGroup = {
		count = 0,
		title = pg.getGameString("HOMELAND_PLOT_FACILITY_COUNT"),
		items = {}
	}
	local furnitureGroup = {
		count = 0,
		title = pg.getGameString("HOMELAND_PLOT_FURNITURE_COUNT"),
		items = {}
	}
	local plotFurnitureCountMap = ClientHomelandUtils.getPlanAreaReusableFurnitureCountMap(areaId, homeSpace, false, plotInfo.level)
	local upgradeChainRemainCountMap = {}

	for _, homeId in ipairs(homeIds) do
		local group = HomeObjectData[homeId].type == HOME_OBJECT_TYPE_PRODUCE and facilityGroup or furnitureGroup

		if not self.applyInfo.isSave and not HomeLandUtils.isOrnamentAreaAllowed(homeId, areaId) then
			group = areaMismatchGroup
		end

		local count = countMap[homeId]
		local ownNum = 0

		if not self.applyInfo.isSave then
			local facilityTypeId = Utils.getHomeOrnamentCurLevelInfo(homeId)

			if facilityTypeId then
				local remainCount = upgradeChainRemainCountMap[facilityTypeId]

				if remainCount == nil then
					remainCount = ClientHomelandUtils.getFurnitureUpgradeChainOwnCount(homeId)

					for _, levelInfo in ipairs(HomeUpgradeData[facilityTypeId]) do
						remainCount = remainCount + (plotFurnitureCountMap[levelInfo.homeTemplateId] or 0)
					end
				end

				ownNum = math.min(remainCount, count)
				upgradeChainRemainCountMap[facilityTypeId] = remainCount - ownNum
			else
				ownNum = ClientHomelandUtils.getFurnitureOwnCount(homeId) + (plotFurnitureCountMap[homeId] or 0)
			end

			group.ownedCount = (group.ownedCount or 0) + math.min(ownNum, count)
		end

		table.insert(group.items, {
			skipConditionConvert = true,
			id = homeId,
			num = count,
			ownNum = ownNum
		})

		group.count = group.count + count
	end

	local boundaryGroup = {
		count = 0,
		canNotBuild = true,
		title = pg.getGameString("HOMELAND_PLOT_BOUNDARY_FACILITY"),
		items = {}
	}
	local boundaryHomeIds = {}

	for homeId in pairs(boundaryCountMap) do
		table.insert(boundaryHomeIds, homeId)
	end

	table.sort(boundaryHomeIds)

	for _, homeId in ipairs(boundaryHomeIds) do
		local count = boundaryCountMap[homeId]

		table.insert(boundaryGroup.items, {
			skipConditionConvert = true,
			id = homeId,
			num = count
		})

		boundaryGroup.count = boundaryGroup.count + count
	end

	local detailList = {}

	if boundaryGroup.count > 0 then
		table.insert(detailList, boundaryGroup)
	end

	if areaMismatchGroup.count > 0 then
		table.insert(detailList, areaMismatchGroup)
	end

	if facilityGroup.count > 0 then
		table.insert(detailList, facilityGroup)
	end

	if furnitureGroup.count > 0 then
		table.insert(detailList, furnitureGroup)
	end

	self.view.listDetailUList:SetList(detailList)
	self.view.widgetUWidget:SetActive(#detailList > 0)
end

function HomelandPlotDesignCtrl:hasOtherPlotFacilityOverlap(zoneData, areaId)
	local homeSpace = pg.me.space
	local plotHalfX = Const.HomelandZoneWidth * 0.5
	local plotHalfZ = Const.HomelandZoneHeight * 0.5

	for ornamentId, ornamentInfo in pairs(homeSpace.ornament) do
		local objectData = HomeObjectData[ornamentInfo.homeId]

		if ornamentInfo.areaId == areaId and objectData.type == HOME_OBJECT_TYPE_PRODUCE and not homeSpace:isTrashOrnament(ornamentId) then
			local position = ornamentInfo:getPosition()
			local offsetX = position.x - zoneData.prefabPos[1]
			local offsetZ = position.z - zoneData.prefabPos[2]

			if plotHalfX < math.abs(offsetX) or plotHalfZ < math.abs(offsetZ) then
				local boundSize = objectData.boundSize
				local scale = ornamentInfo:getScale()
				local halfX = boundSize[1] * scale.x * 0.5
				local halfZ = boundSize[2] * scale.z * 0.5

				if ornamentInfo:checkIsVertical() then
					halfX, halfZ = halfZ, halfX
				end

				if math.abs(offsetX) < plotHalfX + halfX and math.abs(offsetZ) < plotHalfZ + halfZ then
					return true
				end
			end
		end
	end

	return false
end

function HomelandPlotDesignCtrl:hasPlotTrashOverlap(zoneData, areaId)
	local homeSpace = pg.me.space
	local plotHalfX = Const.HomelandZoneWidth * 0.5
	local plotHalfZ = Const.HomelandZoneHeight * 0.5

	for ornamentId, ornamentInfo in pairs(homeSpace.ornament) do
		if ornamentInfo.areaId == areaId and homeSpace:isTrashOrnament(ornamentId) then
			local position = ornamentInfo:getPosition()
			local offsetX = math.abs(position.x - zoneData.prefabPos[1])
			local offsetZ = math.abs(position.z - zoneData.prefabPos[2])
			local boundSize = HomeObjectData[ornamentInfo.homeId].boundSize
			local scale = ornamentInfo:getScale()
			local halfX = boundSize[1] * scale.x * 0.5
			local halfZ = boundSize[2] * scale.z * 0.5

			if ornamentInfo:checkIsVertical() then
				halfX, halfZ = halfZ, halfX
			end

			if offsetX < plotHalfX + halfX and offsetZ < plotHalfZ + halfZ then
				return true
			end
		end
	end

	return false
end

function HomelandPlotDesignCtrl:onApplyBtnClick()
	if self.isApplying then
		return
	end

	local plotInfo = self.view.listPlotUList.selectedItem

	if not plotInfo or plotInfo.enableUnlock ~= self.model.ENABLEUNLOCK_TYPE.Unlocked then
		return
	end

	local areaId = self.view.listTabUList.selectedItem.areaId

	if pg.game.home:checkAreaLocked(areaId) then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_PLAN_AREA_NOT_UNLOCKED"))

		return
	end

	if self.applyInfo.blueprintId == nil or self.applyInfo.blueprintId == "" then
		pg.me:showBlueprintNotice(Const.HOME_BLUEPRINT_OP_RETURN_CODE.ERROR_PARAM)

		return
	end

	local zoneData = HomeLandUtils.getHomelandZoneUnlockData()[plotInfo.level]

	if areaId == Const.HOMELAND_AREA_TYPE.PRODUCE and self:hasPlotTrashOverlap(zoneData, areaId) then
		pg.global.showBubbleMessage(NoticeDef.HOME_BLUEPRINT_APPLY_TRASH_NOT_CLEARED)

		return
	end

	if areaId == Const.HOMELAND_AREA_TYPE.PRODUCE and self:hasOtherPlotFacilityOverlap(zoneData, areaId) then
		pg.global.showBubbleMessage(NoticeDef.HOME_BLUEPRINT_APPLY_OTHER_PLOT_FACILITY_OVERLAP)

		return
	end

	local targetPos3 = {
		zoneData.prefabPos[1] * HomeLandUtils.ORNAMENT_POSITION_INT_BASE,
		0,
		zoneData.prefabPos[2] * HomeLandUtils.ORNAMENT_POSITION_INT_BASE
	}
	local targetYawAngle = pg.game.home:getAreaOrnamentDefaultYaw(areaId) * HomeLandUtils.ORNAMENT_ROTATION_INT_BASE
	local requestView = self.view

	local function applyCallback()
		if self.view ~= requestView or self.isApplying then
			return
		end

		self.isApplying = true

		pg.me:buildHomeBlueprint(self.applyInfo.sourceType, tostring(self.applyInfo.blueprintId), targetPos3, targetYawAngle, areaId, function(isAccepted)
			if self.view ~= requestView then
				return
			end

			if not isAccepted then
				self.isApplying = false
			end
		end, nil, plotInfo.level)
	end

	pg.global.showConfirmMsgRaw(pg.getGameString("RELEASE_WARN"), pg.getGameString("HOMELAND_PLOT_APPLY_CONFIRM"), applyCallback)
end

function HomelandPlotDesignCtrl:onBlueprintBuildResult(response)
	if not self.isApplying then
		return
	end

	self.isApplying = false

	if response.flag then
		pg.global.ui:closeAllNormalPanel()
		pg.global.ui.tips:showTextTip(pg.getGameString("HOMELAND_PLAN_APPLY_SUCCESS"))
	end
end

function HomelandPlotDesignCtrl:onSaveBtnClick()
	local plotInfo = self.view.listPlotUList.selectedItem

	if not plotInfo or plotInfo.enableUnlock ~= self.model.ENABLEUNLOCK_TYPE.Unlocked then
		return
	end

	local areaId = self.view.listTabUList.selectedItem.areaId

	if pg.game.home:checkAreaLocked(areaId) then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_PLAN_AREA_NOT_UNLOCKED"))

		return
	end

	local zoneData = HomeLandUtils.getHomelandZoneUnlockData()[plotInfo.level]
	local homeSpace = pg.me.space
	local ornamentIdList = {}
	local outOfBoundsOrnamentIds = {}
	local homeIdList = {}
	local loadValue = 0
	local comfortValue = 0
	local minY, maxY

	for ornamentId, ornamentInfo in pairs(homeSpace.ornament) do
		if ornamentInfo.areaId == areaId and not homeSpace:isTrashOrnament(ornamentId) then
			local includeInPreview, crossesBoundary = self:isOrnamentInPlot(ornamentInfo, zoneData)

			if crossesBoundary then
				table.insert(outOfBoundsOrnamentIds, ornamentId)
			end

			if includeInPreview then
				local homeId = ornamentInfo.homeId

				table.insert(ornamentIdList, ornamentId)
				table.insert(homeIdList, homeId)

				loadValue = loadValue + ClientHomelandUtils.getLoadValueById(homeId)
				comfortValue = comfortValue + ClientHomelandUtils.getComfortValueById(homeId)

				local position = ornamentInfo:getPosition()
				local topY = position.y + (HomeObjectData[homeId].modelHeight or 1) * ornamentInfo:getScale().y

				minY = minY and math.min(minY, position.y) or position.y
				maxY = maxY and math.max(maxY, topY) or topY
			end
		end
	end

	if #ornamentIdList == 0 then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOMELAND_PLAN_EMPTY_AREA"))

		return
	end

	local home = pg.game.home
	local center = home:getWorldPosition(areaId, Vector3.New(zoneData.prefabPos[1], (minY + maxY) * 0.5, zoneData.prefabPos[2]))
	local front = home:getWorldRotation(areaId, Quaternion.Euler(0, home:getAreaOrnamentDefaultYaw(areaId), 0)) * Vector3.forward
	local rangeSize = {
		Const.HomelandZoneWidth,
		maxY - minY,
		Const.HomelandZoneHeight
	}

	pg.global.ui.homelandFurnitureComposeDetail:open({
		designIndex = UIConst.HOME_DESIGN_MODE.CREATE,
		composeIndex = UIConst.HOME_COMPOSE_MODE.PLOT,
		photoContext = {
			cameraTargetInfo = {
				center = {
					x = center.x,
					y = center.y,
					z = center.z
				},
				size = {
					x = rangeSize[1],
					y = rangeSize[2],
					z = rangeSize[3]
				},
				front = {
					x = front.x,
					z = front.z
				}
			},
			setSceneActive = function(active)
				self:setBlueprintPhotoSceneActive(active, ornamentIdList)
			end
		},
		detailData = {
			occupiedPlotCount = 1,
			ornamentIdList = ornamentIdList,
			homeIdList = homeIdList,
			areaId = areaId,
			plotId = plotInfo.level,
			outOfBoundsOrnamentIds = outOfBoundsOrnamentIds,
			rangeSize = rangeSize,
			loadValue = loadValue,
			comfortValue = comfortValue
		}
	})
end

function HomelandPlotDesignCtrl:setBlueprintPhotoSceneActive(active, ornamentIdList)
	if active then
		if not self.view or self.photoHiddenFurniture then
			return
		end

		local selectedOrnamentIds = {}

		for _, ornamentId in ipairs(ornamentIdList) do
			selectedOrnamentIds[ornamentId] = true
		end

		self.photoHiddenFurniture = {}

		pg.game.home.editor:forEachHideableEntity(function(entity)
			if not selectedOrnamentIds[entity.ornamentId] then
				entity:setVisible(ClientConst.MODEL_VISIBLE_KEY.PHOTO, false)
				table.insert(self.photoHiddenFurniture, entity)
			end
		end)
	elseif self.photoHiddenFurniture then
		for _, entity in ipairs(self.photoHiddenFurniture) do
			if not entity.destroyed then
				entity:setVisible(ClientConst.MODEL_VISIBLE_KEY.PHOTO, true)
			end
		end

		self.photoHiddenFurniture = nil
	end
end

function HomelandPlotDesignCtrl:onDestroy()
	self:setBlueprintPhotoSceneActive(false)
	UICtrl.onDestroy(self)
end

function HomelandPlotDesignCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
end

function HomelandPlotDesignCtrl:onShow()
	return
end

function HomelandPlotDesignCtrl:onHide()
	return
end

return HomelandPlotDesignCtrl
