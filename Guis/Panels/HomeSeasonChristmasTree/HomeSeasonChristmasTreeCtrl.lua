-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomeSeasonChristmasTree\\HomeSeasonChristmasTreeCtrl.lua

local logger = require("Core.Log.LoggerManager").getLogger("HomeSeasonChristmasTreeCtrl")
local MessageName = require("Const.MessageName")
local Class = require("Core.Framework.Class")
local UICtrl = require("Guis.UICtrl")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local RewardStateUtils = require("Common.Utils.RewardStateUtils")
local ClientUtils = require("Utils.ClientUtils")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local Utils = require("Common.Utils.Utils")
local HomeSeasonModuleData = require("Data.home_season_module_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonChristmasRewardData = require("Data.home_season_christmas_reward_data")
local HomeSeasonChristmasTreeData = require("Data.home_season_christmas_tree_data")
local HomeSeasonChristmasItemData = require("Data.home_season_christmas_item_data")
local ItemData = require("Data.item_data")
local HomeCampVoteData = require("Data.homecamp_vote_data")
local NoticeDef = require("Common.NoticeDef")
local Const = require("Common.Const.Const")
local HotkeyConst = require("Const.HotkeyConst")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro
local GAMEPAD_DRAG_SPEED = 600
local VOTE_MODULE_ID = Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_VOTE
local DECORATION_MODULE_ID = Const.HOMELAND_SEASON_MODULE_ID.CHRISTMAS_TREE_DECORATION
local AREA_NAMES = {
	"HOME_SEASON_CHRISTMAS_TREE_AREA_TOP",
	"HOME_SEASON_CHRISTMAS_TREE_AREA_UPPER_MIDDLE",
	"HOME_SEASON_CHRISTMAS_TREE_AREA_LOWER_MIDDLE",
	"HOME_SEASON_CHRISTMAS_TREE_AREA_BOTTOM"
}
local HomeSeasonChristmasTreeCtrl = Class.LightClass("HomeSeasonChristmasTreeCtrl", UICtrl)

HomeSeasonChristmasTreeCtrl.messages = {
	[MessageName.HOME_SEASON_BUILDING_DECORATIONS_CHANGED] = {
		"refreshSyncedDecorations",
		true
	},
	[MessageName.HOME_SEASON_BUILDING_ADD_COUNT_CHANGED] = {
		"onDecorationCountChanged",
		true
	},
	[MessageName.HOME_SEASON_BUILDING_REWARD_CHANGED] = {
		"refreshRewardList",
		true
	},
	[MessageName.NOTIFY_ACTIVITY_DAY_UPDATED] = {
		"refreshDecorationCount",
		true
	},
	[MessageName.HOME_SEASON_CHANGE] = {
		"onSeasonContextChanged",
		true
	},
	[MessageName.HOME_SEASON_STAGE_CHANGE] = {
		"onSeasonContextChanged",
		true
	}
}

function HomeSeasonChristmasTreeCtrl:checkOpenExtra()
	local space = pg.me and pg.me.space
	local styleId = space and space:isHomeCamp() and space:isSelfHomeCamp(pg.me) and space.homeSeasonVoteResultMap[VOTE_MODULE_ID]

	if not styleId or pg.me.homeSeasonUnlockTs <= 0 or not HomeSeasonUtils.isModuleOpen(pg.me.homeSeasonId, DECORATION_MODULE_ID) then
		return false, ClientUtils.getSysNoticeStr(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)
	end

	return true
end

function HomeSeasonChristmasTreeCtrl:onSeasonContextChanged()
	if self:checkOpenExtra() then
		self:refreshDecorationCount()
	else
		self:close()
	end
end

function HomeSeasonChristmasTreeCtrl:onCreate(info)
	UICtrl.onCreate(self, info)

	self.buildingId = self.uiScene:getDecorationSlots()

	self.uiScene:createTreeEntity(HomeCampVoteData[VOTE_MODULE_ID][self.buildingId].treePrefabResId2)

	self.pendingRewards = {}

	self.uiScene:setCameraInputEnabled(true)

	self.isDress = false
	self.showAllTreePoints = false
	self.treeLevel = 0

	self.uiScene:switchCamera(1, 0.5)

	self.selectedPointData = nil
	self.selectedTreePoint = nil

	self.view.pointUButton:SetSelected(true)
	self.view.pointPlayerUWidget:SetActive(false)
	self:initOrnamentScaleEditor()
	self:refreshSyncedDecorations()
	self:refreshPanel()
end

function HomeSeasonChristmasTreeCtrl:initOrnamentScaleEditor()
	self.view.boxEditUContainer:SetActive(false)
	self.view.boxEditUContainer:LoadDefaultUrlManually(function(content)
		if IsNil(content) then
			return
		end

		local objectReference = content:GetComponent("ObjectReference")
		local slider = objectReference:GetRefValue("sliderUSlider")

		self.ornamentScaleSlider = slider
		self.ornamentScaleText = objectReference:GetRefValue("txtValueUSDFText")

		local btnL = objectReference:GetRefValue("btnLUButton")
		local btnR = objectReference:GetRefValue("btnRUButton")
		local btnSaveUButton = objectReference:GetRefValue("btnSaveUButton")
		local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")

		ClientTextUtils.setText(txtNameUSDFText, pg.getGameString("SHOP_SAVE"))
		btnL:SetActive(true)
		btnR:SetActive(true)
		slider:SetMinWithoutNotify(HomeSeasonConfigData.christmasDecorationScaleMin or 0.5)
		slider:SetMaxWithoutNotify(HomeSeasonConfigData.christmasDecorationScaleMax or 2)
		slider:SetStepSizeWithoutNotify(0.1)

		function slider.luaValueChanged(value)
			self:setOrnamentScale(value)
		end

		function btnL.luaClick()
			slider.value = math.clamp(slider.value - slider.stepSize, slider.minValue, slider.maxValue)
		end

		function btnR.luaClick()
			slider.value = math.clamp(slider.value + slider.stepSize, slider.minValue, slider.maxValue)
		end

		function btnSaveUButton.luaClick()
			self:saveOrnamentScale()
		end

		self:refreshOrnamentPreview()
	end)
end

function HomeSeasonChristmasTreeCtrl:finishOrnamentScaleEdit()
	self:setSelectedPointData(nil)

	self.selectedTreePoint = nil

	self:refreshOrnamentPreview()
	self.view.pointPlayerUWidget:SetActive(false)
	self:refreshAllTreePointVisibility()
end

function HomeSeasonChristmasTreeCtrl:saveOrnamentScale()
	local point = self.selectedPointData

	if not self.isDress or not point or self.decorationPending then
		return
	end

	local buildingId, slots = self.uiScene:getDecorationSlots()
	local slot = slots and slots[point.id]

	if not slot or slot.uid ~= pg.me.uid then
		return
	end

	local scale = self.uiScene.ornamentPreviewEntity.eModel:GetTransformLocalScale()

	if math.Approximately(scale, slot.scale) then
		self:finishOrnamentScaleEdit()

		return
	end

	local view = self.view

	local function localCallback(code)
		if self.view ~= view then
			return
		end

		self.decorationPending = false

		if code == NoticeDef.SUCCESS then
			if self.selectedPointData == point then
				self:finishOrnamentScaleEdit()
			end
		elseif code then
			ClientUtils.showBubbleMessageById(code)
		end
	end

	self.decorationPending = pg.me:serverMsg("RPC_CS_ScaleHomeSeasonBuildingDecoration", DECORATION_MODULE_ID, buildingId, point.id, scale, localCallback) ~= nil
end

function HomeSeasonChristmasTreeCtrl:setOrnamentScale(value)
	self.uiScene:setOrnamentPreviewScale(value)

	if self.ornamentScaleSlider then
		self.ornamentScaleSlider:SetValueWithoutCallback(value)
		ClientTextUtils.setText(self.ornamentScaleText, string.format("×%.1f", value))
	end
end

function HomeSeasonChristmasTreeCtrl:addListener()
	function self.view.btnBackUButton.luaClick()
		self:closePanel()
	end

	function self.view.btnGoUButton.luaClick()
		self.view.widget:TryChangePage("DressUp", 1)

		self.isDress = true

		local selectedPoint = self.selectedPointData
		local areaId = selectedPoint and selectedPoint.areaId or 1

		self:switchDressArea(areaId)

		local styleIndex = self.selectedStyleIndex or 0

		self.view.listTab3thUList:SelectItem(styleIndex, false)
		self:onStyleTabClick(styleIndex)
	end

	function self.view.btnUpUButton.luaClick()
		if self.treeLevel == 0 then
			return
		end

		self:switchDressArea((self.treeLevel - 2) % 4 + 1)
	end

	function self.view.btnDownUButton.luaClick()
		if self.treeLevel == 0 then
			return
		end

		self:switchDressArea(self.treeLevel % 4 + 1)
	end

	self.view.btnInfoUButton.enabledTooltip = false

	function self.view.btnInfoUButton.luaClick()
		local ruleDesc = HomeSeasonUtils.getModuleRuleDesc(DECORATION_MODULE_ID)

		if not ruleDesc then
			return
		end

		pg.global.ui.tips:openEventRuleDesc(ruleDesc, nil, nil, true)
	end

	function self.view.btnConfirmUButton.luaClick()
		self:confirmDecoration()
	end

	function self.view.btnGetUButton.luaClick()
		pg.me:doEvent(HomeSeasonConfigData.christmasDecorationSource)
	end

	function self.view.btnShowAllUButton.luaClick()
		self.showAllTreePoints = not self.showAllTreePoints

		if self.showAllTreePoints then
			self.view.btnShowAllUButton:TryChangePage("BtnShow", 0)
			self:refreshAllTreePoints()
		else
			self.view.btnShowAllUButton:TryChangePage("BtnShow", 1)
			self:clearAllTreePointCaches()
		end

		self:refreshPointPlayerPosition()
	end

	function self.view.listTab3thUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")
		local imgAddUImage = objectReference:GetRefValue("imgAddUImage")

		ClientTextUtils.setText(txtNameUBaseText, pg.getLocalizationText(data.name))

		function button.luaClick()
			self:onStyleTabClick(index)
		end
	end

	function self.view.listRewardUList.luaRenderItem(button, index, data)
		local objectReference = button:GetComponent("ObjectReference")
		local rewardItemUButton = objectReference:GetRefValue("rewardItemUButton")
		local numUSDFText = objectReference:GetRefValue("numUSDFText")
		local progress2UProgress = objectReference:GetRefValue("progress2UProgress")
		local progressFirstUProgress = objectReference:GetRefValue("progressFirstUProgress")
		local isFirst = index == 0

		button:TryChangePage("Progress", isFirst and 1 or 0)

		local progress = isFirst and progressFirstUProgress or progress2UProgress

		ClientTextUtils.setText(numUSDFText, data.score)

		progress.minValue = 0
		progress.maxValue = 1

		local previousScore = index > 0 and self.view.listRewardUList:GetData(index - 1).score or 0

		progress.value = data.currentScore >= data.score and 1 or math.InverseLerp(previousScore, data.score, data.currentScore)

		local rewardData = LuaUIUtils.getRewardItemByDropId(data.awardId, data.received, data.canClaim)[1]

		if data.canClaim then
			function rewardData.extraFunc()
				self:receiveReward(table.maxn(HomeSeasonChristmasRewardData[DECORATION_MODULE_ID]))
			end
		end

		LuaUIUtils.renderRewardItem(rewardItemUButton, rewardData)
		rewardItemUButton:SetNavItemPriorityOverride(data.canClaim and self.view.listRewardUList.itemCount - index or 0)
		RewardStateUtils.applyClaimButton(rewardItemUButton, data.canClaim, "christmasTreeReward", false, data.id)
	end

	function self.view.listDecoratedUList.luaRenderItem(button, index, data)
		self:rendererDecoratedItem(button, index, data)
	end

	function self.view.listPointsUList.luaRenderItem(button, index, data)
		self:rendererPointsItem(button, index, data)
	end

	function self.view.listOrnamentsUList.luaRenderItem(button, index, data)
		self:rendererOrnamentsItem(button, index, data)
	end

	function self.view.boxOrnamentsUWidget.luaOnNavGroupUnfocused()
		if self.selectedOrnamentId and pg.global.navMgr.CurrentFocusedGroupName == "ListPoints" then
			self.selectedOrnamentId = nil

			self:refreshOrnamentPreview()
		end
	end

	local stick
	local binding = KeyBindingPro.GetOrAddKeyBindingByName(self.view.widget.gameObject, "christmasTreeRightStick")

	binding.isVirtual = true
	binding.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadRightStickMove

	function binding.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			stick = inputInfo.valueVec2
		elseif inputInfo.phase == "Canceled" then
			stick = nil
		end

		return true
	end

	self:startTimer(function()
		if stick then
			local scene = self.uiScene

			if scene and scene.enable and scene.cameraInputEnabled and pg.game.input:isUsingGamepad() then
				local delta = stick * (GAMEPAD_DRAG_SPEED * Time.unscaledDeltaTime)

				if self.isDress and math.abs(delta.y) > math.abs(delta.x) then
					scene:moveDressCamera(delta.y, 0)
				elseif delta.x ~= 0 then
					scene:onDragRotateTree(delta)
				end
			else
				stick = nil
			end
		end

		self:refreshPointPlayerPosition()
		self:refreshAllTreePoints()
	end, 0, true)

	if pg.global.navMgr then
		self:addNavFocusListener(function()
			if self.view then
				self:refreshConsoleBarState()
			end
		end, "HomeSeasonChristmasTree")
	end
end

function HomeSeasonChristmasTreeCtrl:refreshConsoleBarState()
	local group = pg.global.navMgr and pg.global.navMgr.CurrentFocusedGroupName
	local point = self.selectedPointData
	local consoleBar = CS.XGUI.Navigation.ConsoleBar
	local isSelectEmpty = point ~= nil and self.uiScene.savedDecorations[point.id] == nil

	consoleBar.SetStateForAll("ChristmasTree_Choose", group == "ListReward" or group == "ListPoints" and isSelectEmpty)
	consoleBar.SetStateForAll("ChristmasTree_Switch", group == "ListPoints" or group == "ListOrnaments" or group == "ListDecorated")
	consoleBar.SetStateForAll("ChristmasTree_UpDown", self.isDress == true)
end

function HomeSeasonChristmasTreeCtrl:confirmDecoration()
	local point = self.selectedPointData
	local itemId = self.selectedOrnamentId

	if not self.isDress or self.decorationPending then
		return
	end

	local buildingId, slots = self.uiScene:getDecorationSlots()

	if not buildingId then
		ClientUtils.showBubbleMessageById(NoticeDef.HOME_SEASON_EVENT_NOT_OPEN)

		return
	end

	if self:getDecorationCounts() == 0 then
		pg.global.showBubbleMessageRaw(pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_DECORATED_TODAY"))

		return
	end

	if not point or not itemId then
		return
	end

	if slots and slots[point.id] then
		ClientUtils.showBubbleMessageById(NoticeDef.HOME_SEASON_BUILDING_SLOT_OCCUPIED)

		return
	end

	if ClientUtils.getItemCountById(itemId, true) < 1 then
		pg.global.showBubbleMessageRaw(pg.getGameString("ITEM_NUM_LESS"))

		return
	end

	local scale = self.ornamentScaleSlider and self.ornamentScaleSlider.value or 1
	local view = self.view

	local function localCallback(code)
		if self.view ~= view then
			return
		end

		self.decorationPending = false

		if code == NoticeDef.SUCCESS then
			self:setSelectedPointData(nil)

			self.selectedTreePoint = nil
			self.selectedOrnamentId = nil

			self:refreshOrnamentPreview()
			self.view.pointPlayerUWidget:SetActive(false)
			self:refreshAllTreePointVisibility()
		elseif code == NoticeDef.ERROR_LIMIT_EXCEED then
			pg.global.showBubbleMessageRaw(pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_DECORATED_TODAY"))
		elseif code then
			ClientUtils.showBubbleMessageById(code)
		end
	end

	self.decorationPending = pg.me:serverMsg("RPC_CS_AddHomeSeasonBuildingDecoration", DECORATION_MODULE_ID, buildingId, {
		[point.id] = {
			itemId = itemId,
			scale = scale
		}
	}, localCallback) ~= nil
end

function HomeSeasonChristmasTreeCtrl:refreshSyncedDecorations()
	local scene = self.uiScene
	local previous = scene:refreshSavedDecorations()
	local totalPoints = 0

	for _, areaPoints in pairs(HomeSeasonChristmasTreeData) do
		totalPoints = totalPoints + table.nums(areaPoints)
	end

	local decoratedPoints = table.nums(scene.savedDecorations)

	ClientTextUtils.setText(self.view.txtNumAllUSDFText, ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_DECORATED_POINT_COUNT"), decoratedPoints, totalPoints))
	self.view.listDecoratedUList:RefreshList(true)

	if self.isDress then
		self.view.listPointsUList:RefreshList(true)
	end

	local point = self.selectedPointData

	if not point then
		return
	end

	local old = previous[point.id]
	local current = scene.savedDecorations[point.id]
	local ownerChanged = (old and old.uid) ~= (current and current.uid)

	if ownerChanged then
		self:refreshPointPlayerName(point)
		self:refreshConsoleBarState()
	end

	if ownerChanged or (old and old.itemId) ~= (current and current.itemId) or (old and old.scale) ~= (current and current.scale) then
		self:refreshOrnamentPreview()
	end
end

function HomeSeasonChristmasTreeCtrl:onStyleTabClick(index)
	local shouldSelectFirst = self.selectedStyleIndex ~= index and self.selectedOrnamentId ~= nil

	self.selectedStyleIndex = index

	local styleId = self.view.listTab3thUList:GetData(index).id
	local ornamentList = {}

	for itemId, itemInfo in pairs(HomeSeasonChristmasItemData) do
		if itemInfo.style == styleId then
			for _ = 1, ClientUtils.getItemCountById(itemId, true) do
				ornamentList[#ornamentList + 1] = {
					id = itemId
				}
			end
		end
	end

	table.sort(ornamentList, function(a, b)
		return a.id < b.id
	end)

	if shouldSelectFirst then
		local first = ornamentList[1]

		self.selectedOrnamentId = first and first.id

		self:refreshOrnamentPreview()
	end

	self.view.listOrnamentsUList:SetList(ornamentList)
	self.view.boxOrnamentsUWidget:TryChangePage("Got", #ornamentList > 0 and 0 or 1)
end

function HomeSeasonChristmasTreeCtrl:rendererDecoratedItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local txtTitleUSDFText = objectReference:GetRefValue("txtTitleUSDFText")
	local pointListUList = objectReference:GetRefValue("pointListUList")
	local titleUButton = objectReference:GetRefValue("titleUButton")

	ClientTextUtils.setText(txtTitleUSDFText, data.title)
	button:TryChangePage("Expand", data.expanded and 0 or 1)

	function titleUButton.luaClick()
		data.expanded = not data.expanded

		button:TryChangePage("Expand", data.expanded and 0 or 1)
	end

	function pointListUList.luaRenderItem(point, index, data)
		self:rendererPointsItem(point, index, data)
	end

	pointListUList:SetList(data.points)
end

function HomeSeasonChristmasTreeCtrl:rendererPointsItem(point, index, data)
	if index ~= nil then
		local decoration = self.uiScene.savedDecorations[data.id]
		local pointType = 0

		if decoration then
			pointType = decoration.uid == pg.me.uid and 1 or 2
		end

		point:TryChangePage("Type", pointType)
		point:SetSelected(self.selectedPointData ~= nil and self.selectedPointData.id == data.id)
	end

	function point.luaClick()
		self:selectTreePoint(data)
	end
end

function HomeSeasonChristmasTreeCtrl:setSelectedPointData(pointData)
	local previous = self.selectedPointData

	self.selectedPointData = pointData

	if (previous and previous.id) ~= (pointData and pointData.id) then
		local list = self.isDress and self.view.listPointsUList or self.view.listDecoratedUList

		list:RefreshList(true)
	end

	self:refreshConsoleBarState()
end

function HomeSeasonChristmasTreeCtrl:selectTreePoint(pointData, rotateTree)
	self:setSelectedPointData(pointData)

	self.selectedTreePoint = nil

	self:refreshPointPlayerName(pointData)
	self:refreshAllTreePointVisibility()
	self:refreshPointPlayerPosition()

	if not self.selectedTreePoint then
		self:refreshOrnamentPreview()
	end

	if rotateTree ~= false and self.selectedTreePoint then
		local _, currentAngleY = self.uiScene.treeTransform:GetLocalEulerAnglesEx()
		local deltaAngle = math.DeltaAngle(currentAngleY, self.selectedTreePoint.frontAngle)

		if math.abs(deltaAngle) <= 1 then
			self.uiScene:rotateTreeTo(currentAngleY, 0)
		else
			local targetAngle = currentAngleY + deltaAngle - math.sign(deltaAngle)

			self.uiScene:rotateTreeTo(targetAngle, 0.2)
		end
	end
end

function HomeSeasonChristmasTreeCtrl:refreshPointPlayerName(pointData)
	local scene = self.uiScene
	local decoration = scene.savedDecorations[pointData.id]
	local uid = decoration and decoration.uid
	local playerInfo = uid and pg.game.chat:getPlayerInfo(uid)
	local playerName = playerInfo and playerInfo.playerName

	ClientTextUtils.setText(self.view.txtNameUSDFText, playerName or "")

	if not uid or not string.isNilOrEmpty(playerName) then
		return
	end

	pg.game.chat:getBasicPlayerInfoListFromServer({
		uid
	}, function(success, infoByUid)
		if not success or not self:checkUIOpen() or self.uiScene ~= scene or self.selectedPointData ~= pointData then
			return
		end

		local current = scene.savedDecorations[pointData.id]
		local info = infoByUid[uid]

		if current and current.uid == uid and info then
			ClientTextUtils.setText(self.view.txtNameUSDFText, info.playerName or "")
		end
	end)
end

function HomeSeasonChristmasTreeCtrl:getAreaPointList(areaId)
	local pointList = {}

	for pointId, pointInfo in pairs(HomeSeasonChristmasTreeData[areaId]) do
		pointList[#pointList + 1] = {
			id = pointId,
			name = pointInfo.name,
			areaId = areaId
		}
	end

	table.sort(pointList, function(a, b)
		return a.id < b.id
	end)

	return pointList
end

function HomeSeasonChristmasTreeCtrl:switchDressArea(areaId)
	self:clearAllTreePointCaches()

	self.treeLevel = areaId

	self.uiScene:switchCamera(areaId + 1, 0.5)

	local pointList = self:getAreaPointList(areaId)

	ClientTextUtils.setText(self.view.txtPartUSDFText, ClientTextUtils.getFormatText(pg.getGameString(AREA_NAMES[areaId]), 0, #pointList))

	if not self.selectedPointData or self.selectedPointData.areaId ~= areaId then
		local firstFreePoint

		for _, point in ipairs(pointList) do
			if self.uiScene.savedDecorations[point.id] == nil then
				firstFreePoint = point

				break
			end
		end

		self.selectedPointData = firstFreePoint or pointList[1]
	end

	self.view.listPointsUList:SetList(pointList)

	if self.selectedPointData then
		self:selectTreePoint(self.selectedPointData, false)
	else
		self:finishOrnamentScaleEdit()
	end

	self:refreshAllTreePoints()
end

function HomeSeasonChristmasTreeCtrl:refreshAllTreePoints()
	if not self.showAllTreePoints or not self:checkUIVisible() then
		return
	end

	local pointCache = self.uiScene.treePointCache

	if not pointCache then
		return
	end

	self.allTreePointCacheKeys = self.allTreePointCacheKeys or {}

	for pointId, pointInfo in pairs(HomeSeasonChristmasTreeData[self.treeLevel]) do
		local pointName = pointInfo.name
		local treePoint = pointCache[pointName]
		local cacheKey = self.allTreePointCacheKeys[pointName]
		local onLoaded

		if not cacheKey then
			cacheKey = "homeChristmasTreePoint_" .. pointName
			self.allTreePointCacheKeys[pointName] = cacheKey

			local pointData = {
				id = pointId,
				name = pointName,
				areaId = self.treeLevel
			}

			function onLoaded(gameObject)
				gameObject.name = pointName

				self:rendererPointsItem(gameObject:GetComponent("UButton"), nil, pointData)
				gameObject:SetActiveEx(not self.selectedPointData or self.selectedPointData.name ~= pointName)
			end
		end

		UIUtils.DrawAccessoryScreenPointWithWorldPosition(cacheKey, treePoint.gameObj.transform.position, self.view.nodeTreeUWidget.transform, self.uiScene.camera, onLoaded, "$UI_Node_Home_Season_Christmas_Point.prefab")
	end
end

function HomeSeasonChristmasTreeCtrl:refreshAllTreePointVisibility()
	if not self.allTreePointCacheKeys then
		return
	end

	for pointName in pairs(self.allTreePointCacheKeys) do
		local pointTransform = self.view.nodeTreeUWidget.transform:Find(pointName)

		if not IsNil(pointTransform) then
			pointTransform.gameObject:SetActiveEx(not self.selectedPointData or self.selectedPointData.name ~= pointName)
		end
	end
end

function HomeSeasonChristmasTreeCtrl:clearAllTreePointCaches()
	if not self.allTreePointCacheKeys then
		return
	end

	for pointName, cacheKey in pairs(self.allTreePointCacheKeys) do
		local pointTransform = self.view.nodeTreeUWidget.transform:Find(pointName)

		if not IsNil(pointTransform) then
			pointTransform:GetComponent("UButton").luaClick = nil
		end

		UIUtils.ClearScreenPointCache(cacheKey)
	end

	self.allTreePointCacheKeys = nil
end

function HomeSeasonChristmasTreeCtrl:refreshPointPlayerPosition()
	if not self.selectedPointData or not self:checkUIVisible() then
		return
	end

	if not self.selectedTreePoint then
		local pointCache = self.uiScene.treePointCache

		if not pointCache then
			return
		end

		local treePoint = pointCache[self.selectedPointData.name]

		if not treePoint then
			return
		end

		self.selectedTreePoint = treePoint

		self:refreshOrnamentPreview()
	end

	local pointPlayer = self.view.pointPlayerUWidget
	local pointPosition = self.selectedTreePoint.gameObj.transform.position
	local camera = self.uiScene.camera
	local visible = UIUtils.TrySetRectLocalPosByRenderProjection(pointPosition, pointPlayer.transform, camera)

	pointPlayer:SetActive(visible)

	local previewEntity = self.uiScene.ornamentPreviewEntity
	local showScaleEditor = visible and self.ornamentScaleSlider ~= nil and previewEntity ~= nil and previewEntity.isModelLoaded == true

	self.view.boxEditUContainer:SetActive(showScaleEditor)

	if visible then
		local decoration = self.uiScene.savedDecorations[self.selectedPointData.id]
		local pointType = decoration and (decoration.uid == pg.me.uid and 1 or 2) or 0

		pointPlayer:TryChangePage("Type", pointType)

		local _, treeAngleY = self.uiScene.treeTransform:GetLocalEulerAnglesEx()
		local angleDelta = (self.selectedTreePoint.frontAngle - treeAngleY) % 360
		local pointPos = 2

		if pointType == 2 or pointType == 1 and not self.isDress then
			pointPos = angleDelta > 0 and angleDelta < 180 and 1 or 0
		end

		pointPlayer:TryChangePage("PointPos", pointPos)
	end
end

function HomeSeasonChristmasTreeCtrl:refreshOrnamentPreview()
	local scene = self.uiScene
	local point = self.selectedPointData
	local saved = point and scene.savedDecorations[point.id]

	if self.isDress then
		local editor = self.view.boxEditUContainer.content

		if not IsNil(editor) then
			editor:TryChangePage("Save", saved and saved.uid == pg.me.uid and 1 or 0)
		end

		self.view.boxOrnamentsUWidget:SetActive(point ~= nil and saved == nil)

		if self.selectedTreePoint then
			local transform = self.selectedTreePoint.gameObj.transform

			if saved and saved.uid == pg.me.uid then
				scene:showOrnamentPreview(saved.prefabResId, transform, saved.instanceId)
				self:setOrnamentScale(saved.scale)

				return
			elseif not saved and self.selectedOrnamentId then
				local item = HomeSeasonChristmasItemData[self.selectedOrnamentId]

				scene:showOrnamentPreview(item.PrefabResId, transform)
				self:setOrnamentScale(1)

				return
			end
		end
	end

	scene:clearOrnamentPreview()
end

function HomeSeasonChristmasTreeCtrl:rendererOrnamentsItem(button, index, data)
	local objectReference = button:GetComponent("ObjectReference")
	local imgBgUImage = objectReference:GetRefValue("imgBgUImage")
	local iconOrnamentsUImage = objectReference:GetRefValue("iconOrnamentsUImage")

	iconOrnamentsUImage.url = LuaUIUtils.getIconByItemId(data.id, nil, true)

	function button.luaClick()
		self.selectedOrnamentId = data.id

		self:refreshOrnamentPreview()
	end
end

function HomeSeasonChristmasTreeCtrl:refreshDecoratedList()
	local areaList = {}

	for areaId in pairs(HomeSeasonChristmasTreeData) do
		local areaName = pg.getGameString(AREA_NAMES[areaId])
		local pointList = self:getAreaPointList(areaId)

		areaList[#areaList + 1] = {
			expanded = true,
			areaId = areaId,
			title = ClientTextUtils.getFormatText(areaName, 0, #pointList),
			points = pointList
		}
	end

	table.sort(areaList, function(a, b)
		return a.areaId < b.areaId
	end)
	self.view.listDecoratedUList:SetList(areaList)
end

function HomeSeasonChristmasTreeCtrl:getDecorationCounts()
	local moduleInfo = HomeSeasonModuleData[DECORATION_MODULE_ID]
	local startTs = Utils.getConfigTimeOfAreaByData(moduleInfo.startDayTime, moduleInfo.startDayTimeRefId)
	local endTs = Utils.getConfigTimeOfAreaByData(moduleInfo.endDayTime, moduleInfo.endDayTimeRefId)
	local now = Time.secondCache
	local total = 0

	if startTs <= now then
		total = TimeUtils.getServerDayDiff(startTs, math.min(now, endTs)) + 1
	end

	local used = pg.me.seasonBuildingAddCount[DECORATION_MODULE_ID] or 0

	return math.max(0, total - used), total
end

function HomeSeasonChristmasTreeCtrl:refreshDecorationCount()
	local remaining, total = self:getDecorationCounts()

	self.view.boxOrnamentsUWidget:TryChangePage("EditInfo", remaining == 0 and 1 or 0)

	local text = ClientTextUtils.getFormatText(pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_DAILY_DECORATE_COUNT"), remaining, total)

	ClientTextUtils.setText(self.view.txtRightTipsUSDFText, text)
	ClientTextUtils.setText(self.view.txtTimesUSDFText, text)
end

function HomeSeasonChristmasTreeCtrl:onDecorationCountChanged()
	self:refreshDecorationCount()

	if self.isDress and self.selectedStyleIndex ~= nil then
		self:onStyleTabClick(self.selectedStyleIndex)
	end
end

function HomeSeasonChristmasTreeCtrl:refreshPanel()
	ClientTextUtils.setText(self.view.tMPBackUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_TITLE"))
	ClientTextUtils.setText(self.view.textTips1USDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_POINT_AVAILABLE"))
	ClientTextUtils.setText(self.view.textTips2USDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_POINT_SELF"))
	ClientTextUtils.setText(self.view.textTips3USDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_POINT_DECORATED"))
	ClientTextUtils.setText(self.view.txtPrrogressUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_REWARD_TITLE"))
	ClientTextUtils.setText(self.view.txtGoNameUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_GO_DECORATE"))
	ClientTextUtils.setText(self.view.txtShowAllUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_ALL_POINTS"))
	ClientTextUtils.setText(self.view.txtHaveTitleUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_OWNED_ORNAMENTS"))
	self:refreshDecorationCount()
	ClientTextUtils.setText(self.view.txtConfirmUSDFText, pg.getGameString("COMMON_CONFIRM"))
	ClientTextUtils.setText(self.view.txtCannotUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_DECORATED_TODAY"))
	ClientTextUtils.setText(self.view.txtHaveNoneUSDFText, pg.getGameString("HOME_SEASON_CHRISTMAS_TREE_NO_MATCHING_ORNAMENTS"))
	ClientTextUtils.setText(self.view.txtBtnGetUSDFText, pg.getGameString("GO_GET_ITEM"))

	local styleList = {}

	for styleId, styleInfo in pairs(HomeCampVoteData[VOTE_MODULE_ID]) do
		styleList[#styleList + 1] = {
			id = styleId,
			name = styleInfo.name
		}
	end

	table.sort(styleList, function(a, b)
		return a.id < b.id
	end)

	for index, styleData in ipairs(styleList) do
		styleData.tIndex = index == 1 and 0 or index == #styleList and 2 or 1
	end

	self.view.listTab3thUList:SetList(styleList)
	self:refreshRewardList()
	self.view.btnShowAllUButton:TryChangePage("BtnShow", 1)
	self:refreshDecoratedList()
end

function HomeSeasonChristmasTreeCtrl:refreshRewardList()
	local slots = pg.me.seasonBuildingDecorationMap[self.buildingId]
	local score = slots and #slots or 0
	local claimed = pg.me.seasonBuildingRewardMap[DECORATION_MODULE_ID]
	local rewardList = {}
	local maxScore = 0

	for rewardIndex, rewardInfo in pairs(HomeSeasonChristmasRewardData[DECORATION_MODULE_ID]) do
		local received = claimed and claimed[rewardIndex] == true

		rewardList[#rewardList + 1] = {
			id = rewardIndex,
			score = rewardInfo.score,
			awardId = rewardInfo.awardId,
			currentScore = score,
			received = received,
			canClaim = slots ~= nil and score >= rewardInfo.score and not received
		}
		maxScore = math.max(maxScore, rewardInfo.score)
	end

	table.sort(rewardList, function(a, b)
		return a.score < b.score
	end)
	self.view.listRewardUList:SetList(rewardList)

	for index, reward in ipairs(rewardList) do
		if not reward.received then
			self.view.listRewardUList:GoToIndex(index - 1, true)

			break
		end
	end

	ClientTextUtils.setText(self.view.txtNumTotalUSDFText, string.format("/%d", maxScore))
	ClientTextUtils.setText(self.view.txtNumNowUSDFText, score)
end

function HomeSeasonChristmasTreeCtrl:receiveReward(rewardIndex)
	local pending = self.pendingRewards

	if pending[rewardIndex] then
		return
	end

	local function localCallback(code)
		pending[rewardIndex] = nil

		if code and code ~= NoticeDef.SUCCESS then
			ClientUtils.showBubbleMessageById(code)
		end
	end

	pending[rewardIndex] = pg.me:serverMsg("RPC_CS_ReceiveHomeSeasonBuildingReward", self.buildingId, rewardIndex, localCallback) ~= nil
end

function HomeSeasonChristmasTreeCtrl:closePanel()
	if self.isDress then
		self.view.widget:TryChangePage("DressUp", 0)

		self.treeLevel = 0

		self.uiScene:switchCamera(1, 0.5)

		self.isDress = false

		self:refreshConsoleBarState()
		self.view.listDecoratedUList:RefreshList(true)

		self.selectedOrnamentId = nil

		self.uiScene:clearOrnamentPreview()

		self.showAllTreePoints = false

		self.view.btnShowAllUButton:TryChangePage("BtnShow", 1)
		self:clearAllTreePointCaches()
		self:refreshPointPlayerPosition()
	else
		self:close()
	end
end

function HomeSeasonChristmasTreeCtrl:onDestroy()
	self.decorationPending = false

	self:clearAllTreePointCaches()

	self.selectedStyleIndex = nil
	self.selectedOrnamentId = nil
	self.ornamentScaleSlider = nil
	self.ornamentScaleText = nil

	UICtrl.onDestroy(self)
end

function HomeSeasonChristmasTreeCtrl:onOpen(info)
	UICtrl.onOpen(self, info)
end

function HomeSeasonChristmasTreeCtrl:onShow()
	return
end

function HomeSeasonChristmasTreeCtrl:onHide()
	return
end

return HomeSeasonChristmasTreeCtrl
