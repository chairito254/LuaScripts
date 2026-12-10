-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\Component\\MapPetAreaComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local UIConst = require("Const.UIConst")
local MapBlockConfigData = require("Data.map_block_config_data")
local WeatherData = require("Data.weather_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local MapAreaConfigData = require("Data.map_area_config_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local MapAreaToSmallArea = require("Data.map_area_to_small_area")
local MapSmallAreaIdToIndex = require("Data.map_small_area_id_to_index")
local Utils = require("Common.Utils.Utils")
local MeteorologyData = require("Data.meteorology_data")
local Time = require("Core.Common.Time")
local RedDotConst = require("Const.RedDotConst")
local ClientConst = require("Const.ClientConst")
local MapHelper = require("GameApp.Map.MapHelper")
local MapUtils = require("Guis.Utils.MapUtils")
local ClientUtils = require("Utils.ClientUtils")
local LeylineFlowerUtils = require("Common.Utils.LeylineFlowerUtils")
local Const = require("Common.Const.Const")
local MapMarkLeylineTreeLargeAreaIndexData = require("Data.map_mark_leylinetree_large_area_index_data")
local SIDEBAR_MODE_AREA = "area"
local SIDEBAR_MODE_LEYLINE_CLUSTER = "leylineCluster"
local MapPetAreaComponent = Class.LightClass("MapPetAreaComponent", UIComponent)

function MapPetAreaComponent:onCtor(info)
	self.lastNotReachTipAreaId = nil
	self.lastNotReachTipTime = 0
end

function MapPetAreaComponent:destroy()
	if self.weatherTaskContainer then
		MapUtils.clearAreaWeatherIcons(self.weatherTaskContainer)

		self.weatherTaskContainer = nil
	end
end

function MapPetAreaComponent:RefreshWeatherTime(muteTime)
	local currentTime = LuaUIUtils.timeStampToSystemLocalString(Time.secondCache, UIConst.TargetTimeType.Short)

	if muteTime then
		currentTime = ""
	end

	local weatherText = self.weatherText .. "  " .. currentTime

	ClientTextUtils.setText(self.txtNameUBaseText, weatherText)
end

function MapPetAreaComponent:RefreshWeather()
	if not self.lastSmallAreaId then
		return
	end

	local smallAreaId = self.lastSmallAreaId
	local showRedPoint = false
	local meteorologyId = MapHelper.getAreaMeteorology(smallAreaId)

	if self.weatherTransform then
		self.weatherTaskContainer = self.weatherTaskContainer or {}

		MapUtils.renderWeatherIcon(smallAreaId, self.weatherTaskContainer, self.weatherTransform)
	end

	local areaWeatherInfo = MapHelper.getAreaWeatherForecast(smallAreaId)

	if areaWeatherInfo then
		local weatherData, weatherInfoToday, weatherState = self.model:getWeatherData(smallAreaId)
		local firstWeatherInfo = areaWeatherInfo[1]

		if firstWeatherInfo then
			local weatherData = WeatherData[firstWeatherInfo.weatherId]
			local weatherPicture = weatherData.picture
			local weatherName = weatherData.name

			if meteorologyId ~= 0 then
				weatherPicture = MeteorologyData[meteorologyId].picture
				weatherName = MeteorologyData[meteorologyId].name
			end

			self.imgPicUImage.url = weatherPicture

			local curWeatherName = ClientTextUtils.getLocalizationText(weatherName)
			local timeTex = LuaUIUtils.timePeriodToUtcString(weatherInfoToday.weatherInfo.time, UIConst.TargetTimeType.Short)

			ClientTextUtils.setText(self.textWeatherTextPlus, curWeatherName .. " | " .. timeTex)
		end

		if meteorologyId > 0 then
			weatherState = 1

			local weatherPets = {}
			local curWeatherInfo = {}
			local pets = MapBlockConfigData[smallAreaId].aurora
			local isActivityRainbow = false
			local livingTemplates = MapHelper.getAreaRainbowPetTemplateList(smallAreaId)
			local useLivingOrder = livingTemplates and #livingTemplates > 0
			local waitingLivingQueue = not useLivingOrder and MapHelper.areaHasLivingRainbowPetPoint(smallAreaId)

			if useLivingOrder then
				pets = {}

				local prototypes = {}

				for _, templateId in ipairs(livingTemplates) do
					local prototypeId = Utils.getPuppetPetPrototypeId(templateId)

					if prototypeId ~= 0 and not prototypes[prototypeId] then
						prototypes[prototypeId] = true
						pets[#pets + 1] = prototypeId
					end
				end

				isActivityRainbow = true
			elseif waitingLivingQueue then
				pets = {}
				isActivityRainbow = true
			else
				local flowerStaticId = LeylineFlowerUtils.getStaticIdByBlockId(nil, smallAreaId)
				local activityRainbowData = flowerStaticId and LeylineFlowerUtils.getActivityRainbowPetData(flowerStaticId)

				if activityRainbowData then
					local activityRainbowPetId = Utils.getPuppetPetPrototypeId(activityRainbowData.specialRainbowPetWorld)

					if activityRainbowPetId ~= 0 then
						pets = {
							activityRainbowPetId
						}
						isActivityRainbow = true
					end
				end
			end

			if pets ~= nil then
				showRedPoint = true

				local iter = useLivingOrder and ipairs or pairs

				for k, v in iter(pets) do
					local petData = {}

					petData.smallAreaId = smallAreaId
					petData.petPrototypeId = v

					if isActivityRainbow then
						if pg.me.petHandbookMap:isRainbowCatched(v, Const.GROUP_TYPE_SELF) then
							petData.state = LuaUIUtils.PetInfoState.Catch
						elseif pg.me.petHandbookMap:isRainbowKnown(v, Const.GROUP_TYPE_SELF) then
							petData.state = LuaUIUtils.PetInfoState.Find
						else
							petData.state = LuaUIUtils.PetInfoState.None
						end
					elseif LuaUIUtils.checkPetCatch(smallAreaId, v) then
						petData.state = LuaUIUtils.PetInfoState.Catch
					elseif LuaUIUtils.checkPetFind(smallAreaId, v) then
						petData.state = LuaUIUtils.PetInfoState.Find
					elseif LuaUIUtils.checkFriendCatch(smallAreaId, v) then
						petData.state = LuaUIUtils.PetInfoState.FriendCatch
						petData.friendId = LuaUIUtils.getLatestCatchFriendId(smallAreaId, v)
					else
						petData.state = LuaUIUtils.PetInfoState.None
					end

					table.insert(weatherPets, k, petData)
				end
			end

			curWeatherInfo.pets = weatherPets
			weatherInfoToday.weatherInfo = curWeatherInfo
		end

		self.regionalWeather:TryChangePage("RegionalWeather", weatherState)

		if weatherState == 0 then
			ClientTextUtils.setText(self.textUSDFText, pg.getGameString("PET_APPEAR_TIP_1"))
		elseif weatherState == 1 then
			ClientTextUtils.setText(self.textUSDFText, pg.getGameString("PET_APPEAR_TIP_2"))
		elseif weatherState == 2 then
			ClientTextUtils.setText(self.textUSDFText, pg.getGameString("PET_APPEAR_TIP_3"))
		end

		if weatherState == 1 or weatherState == 2 then
			if weatherState == 1 then
				function self.listPetHeadUList.luaRenderItem(item, index, data)
					LuaUIUtils.renderMapPetList(item, index, data, smallAreaId)
				end

				self.listPetHeadUList:SetList(weatherInfoToday.weatherInfo.pets)
			end

			function self.listWeatherUList.luaRenderItem(item, index, data)
				local itemObjectReference = item:GetComponent("ObjectReference")

				if data.tIndex == 1 then
					local title = itemObjectReference:GetRefValue("textTextPlus")

					ClientTextUtils.setText(title, data.title)
					item:TryChangePage("Status", data.isToday and 1 or 0)
				else
					local time = itemObjectReference:GetRefValue("textTextPlus")
					local showTex = LuaUIUtils.timePeriodToUtcString(data.weatherInfo.time, UIConst.TargetTimeType.Short)

					ClientTextUtils.setText(time, showTex)

					local weatherIcon = itemObjectReference:GetRefValue("imageWeatherUImage")
					local iconUrl = WeatherData[data.weatherInfo.weatherId].icon
					local meteorologyId = MapHelper.getAreaMeteorology(data.smallAreaId)

					weatherIcon.url = iconUrl

					local headList = itemObjectReference:GetRefValue("listPetHeadUList")

					function headList.luaRenderItem(button, index, data)
						LuaUIUtils.renderMapPetList(button, index, data, smallAreaId)
					end

					headList:SetList(data.weatherInfo.pets)

					local petHeadRectTransform = itemObjectReference:GetRefValue("petHeadRectTransform")

					petHeadRectTransform.gameObject:SetActiveEx(data.weatherInfo.pets ~= nil and #data.weatherInfo.pets > 0)

					if data.index == 1 then
						local weatherButton = item:GetComponent("UButton")

						weatherButton:TryChangePage("Status", 1)

						local uINodeMapWeather1Animation = itemObjectReference:GetRefValue("uINodeMapWeather1Animation")

						UIUtils.PlayAnimation(uINodeMapWeather1Animation, "VX_Node_Map_Weather1_Swipe")
					end
				end
			end

			self.listWeatherUList:SetList(weatherData)
		end
	end

	self.btnfocusUButton.gameObject:SetActiveEx(true)

	function self.btnfocusUButton.luaClick()
		self.showWeatherTips = not self.showWeatherTips

		if self.showWeatherTips then
			self.labelTipsRectTransform.gameObject:SetActiveEx(self.showWeatherTips)

			local tipsData = {}
			local canSubcribeIds = MapBlockConfigData[smallAreaId].canSubcribe

			if canSubcribeIds then
				for _, i in pairs(canSubcribeIds) do
					local weatherData = WeatherData[i]
					local data = {}

					data.id = i
					data.icon = weatherData.icon
					data.select = false

					local subscribeWeatherIds = pg.me.weatherSubscription[smallAreaId]

					if subscribeWeatherIds then
						for _, id in pairs(subscribeWeatherIds) do
							if id == i then
								data.select = true

								break
							end
						end
					end

					table.insert(tipsData, #tipsData + 1, data)
				end
			end

			function self.listLabelUList.luaRenderItem(button, index, data)
				local objectReference = button:GetComponent("ObjectReference")
				local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
				local iconUImage = objectReference:GetRefValue("iconUImage")

				ClientTextUtils.setTextWithId(txtNameUSDFText, WeatherData[data.id].name)

				iconUImage.url = data.icon

				button:TryChangePage("Status", data.select and 1 or 0)

				function button.luaClick()
					local visible = not data.select

					button:TryChangePage("Status", visible and 1 or 0)

					data.select = visible

					local selectData = {}

					for _, tData in pairs(tipsData) do
						if tData.select then
							table.insert(selectData, tData.id)
						end
					end

					pg.me:serverMsg("RPC_CS_SubscribeWeather", smallAreaId, selectData)
				end
			end

			self.listLabelUList:SetList(tipsData)
			UIUtils.PlayAnimation(self.labelTipsAnimation, "VX_Node_Map_PetArea_Float_Tips_In", function()
				self.listLabelUList:RefreshList()
			end)
		else
			UIUtils.PlayAnimation(self.labelTipsAnimation, "VX_Node_Map_PetArea_Float_Tips_Out", function()
				self.labelTipsRectTransform.gameObject:SetActiveEx(self.showWeatherTips)
			end)
		end

		self.buttonEmptyUButton.gameObject:SetActiveEx(self.showWeatherTips)
	end

	pg.global.setRedDot(RedDotConst.RedDotPath.FUNC_MENU_MAP_WEATHER_ICON, self.buttonIconWeatherUButton, showRedPoint, RedDotConst.RedDotStyle.POINT)
	self.iconWeatherRectTransform.gameObject:SetActiveEx(self.model:hasSpecialPetInArea(smallAreaId))
end

function MapPetAreaComponent:dismissPanel()
	local wasMarkDetail = self.smallAreaId and self.sidebar.mode == SIDEBAR_MODE_LEYLINE_CLUSTER

	self:closePanel()

	if wasMarkDetail then
		self.ctrl:onLocationInfoCloseBtnClick()
	end
end

function MapPetAreaComponent:closePanel()
	if self.view then
		self.view:setPetAreaFloatActive(false)
		self.ctrl:refreshConsoleBarState()
		self:setAreaHighLight(-1)

		if self.weatherTimer ~= nil then
			self.ctrl:killTimer(self.weatherTimer)
		end
	end

	self.objectReference = nil
	self.smallAreaCfg = nil

	if self.smallAreaId then
		self.smallAreaId = nil

		if self.view and pg.me then
			self.ctrl:refreshCoordinate()
		end
	end
end

function MapPetAreaComponent:setAreaHighLight(smallAreaId)
	if self.ctrl.mapAreaOverlayComponent then
		self.ctrl.mapAreaOverlayComponent:setSelected(smallAreaId)
	end
end

function MapPetAreaComponent:openFromLeylineCluster(spawnerId, spawnerTable)
	self.sidebar = {
		mode = SIDEBAR_MODE_LEYLINE_CLUSTER,
		smallAreaId = spawnerTable.largeAreaId,
		spawnerId = spawnerId,
		mark = spawnerTable
	}

	return self:setPetAreaProgressTipInfo(nil, false, spawnerTable.largeAreaId, true) == true
end

function MapPetAreaComponent:setPetAreaProgressTipInfo(eventData, openWeather, smallAreaIdParam, skipReachCheck)
	if self.ctrl.enableMultiDeleteMode then
		return false
	end

	if not skipReachCheck then
		self.sidebar = {
			mode = SIDEBAR_MODE_AREA
		}
	end

	local smallAreaId

	if smallAreaIdParam then
		smallAreaId = smallAreaIdParam
	elseif eventData then
		local x, y
		local curPlatform = ClientUtils.getAdaptionPlatform()

		if curPlatform == UIConst.PLATFORM.Mobile then
			x, y = self.ctrl:getPointerPos(eventData.position)
		elseif curPlatform == UIConst.PLATFORM.Console then
			x, y = self.ctrl:getPointerPos(eventData.position)
		else
			x, y = self.ctrl:getPointerPos(UnityInput.mousePosition)
		end

		smallAreaId = self.ctrl:getSmallAreaAtMapPos(x, y)
	else
		smallAreaId = pg.game.map.curBlockId
	end

	if smallAreaId ~= nil and self.smallAreaId == smallAreaId and self.view:isPetAreaFloatActive() then
		self:applySidebar()

		return true
	end

	self:closePanel()

	if not smallAreaId or smallAreaId == 0 then
		return false
	end

	if not skipReachCheck and not pg.me:getAreaFirstInData(smallAreaId) then
		local now = Time.realSecondCache or 0
		local isDuplicateTip = self.lastNotReachTipAreaId == smallAreaId and now - (self.lastNotReachTipTime or 0) <= 1

		if not isDuplicateTip then
			pg.global.showBubbleMessageRaw(pg.getGameString("PET_AREA_NOT_REACH"))

			self.lastNotReachTipAreaId = smallAreaId
			self.lastNotReachTipTime = now
		end

		return false
	end

	pg.game.audio:triggerEvent("SFX_UI_Event_Map_AreaSelect")

	local smallAreaCfg = MapBlockConfigData[smallAreaId]

	if not smallAreaCfg then
		return false
	end

	if not smallAreaCfg.desc then
		return false
	end

	local areaCfg = MapAreaConfigData[smallAreaCfg.mapAreaId]

	if not areaCfg then
		return false
	end

	self.smallAreaCfg = smallAreaCfg
	self.smallAreaId = smallAreaId

	self.ctrl:refreshCoordinate()
	self.ctrl.mapMarkFilterComponent:closePanel()
	self.ctrl:releaseLocationPresetImg()
	self.view:setLocationInfoActive(false)
	self.view:setTaskPerformanceActive(false)
	self.ctrl:refreshMapLayerSwitchHotkeyVisible()
	self.view.sortFilterUComponent.gameObject:SetActiveEx(false)
	self.view.fakeCustomMarkUButton.gameObject:SetActiveEx(false)
	self.view:setPetAreaFloatActive(true)
	self.ctrl:refreshConsoleBarState()
	self:setAreaHighLight(smallAreaId)
	self.view:loadMapContainer(self.view.petAreaFloatUContainer, function(content)
		local objectReference = NotNil(content) and content:GetComponent("ObjectReference") or nil

		if NotNil(objectReference) then
			self:renderPetAreaFloat(objectReference, smallAreaId)
		else
			self:dismissPanel()
		end
	end)

	return true
end

function MapPetAreaComponent:renderPetAreaFloat(objectReference, smallAreaId)
	self.objectReference = objectReference

	local btnCloseUButton = objectReference:GetRefValue("btnCloseUButton")
	local txtLvUBaseText = objectReference:GetRefValue("txtLvUBaseText")

	self.txtNameUBaseText = objectReference:GetRefValue("txtNameUBaseText")

	local bgCloseUButton = objectReference:GetRefValue("bgCloseUButton")

	self.petAreaUComponent = objectReference:GetRefValue("petAreaUComponent")
	self.regionalWeather = objectReference:GetRefValue("regionalWeatherUComponent")
	self.scrollRectWeatherUScrollRect = objectReference:GetRefValue("scrollRectWeatherUScrollRect")
	self.listWeatherUList = self.scrollRectWeatherUScrollRect.content:GetComponent("UList")
	self.listPetHeadUList = objectReference:GetRefValue("listPetHeadUList")
	self.listLabelUList = objectReference:GetRefValue("listLabelUList")
	self.labelTipsRectTransform = objectReference:GetRefValue("labelTipsRectTransform")
	self.showWeatherTips = false

	self.labelTipsRectTransform.gameObject:SetActiveEx(false)

	self.btnfocusUButton = objectReference:GetRefValue("btnfocusUButton")
	self.textWeatherTextPlus = objectReference:GetRefValue("textWeatherTextPlus")
	self.txtNameTextPlus = objectReference:GetRefValue("txtNameTextPlus")
	self.imgPicUImage = objectReference:GetRefValue("imgPicUImage")
	self.labelTipsAnimation = objectReference:GetRefValue("labelTipsAnimation")
	self.uINodeMapPetAreaFloatUComponent = objectReference:GetRefValue("uINodeMapPetAreaFloatUComponent")
	self.buttonEmptyUButton = objectReference:GetRefValue("buttonEmptyUButton")

	self.buttonEmptyUButton.gameObject:SetActiveEx(false)

	self.buttonIconWeatherUButton = objectReference:GetRefValue("buttonIconWeatherUButton")
	self.buttonIconMysticUButton = objectReference:GetRefValue("buttonIconMysticUButton")
	self.iconWeatherRectTransform = objectReference:GetRefValue("iconWeatherRectTransform")
	self.petListUList = objectReference:GetRefValue("petListUList")
	self.txtNumUSDFText = objectReference:GetRefValue("txtNumUSDFText")
	self.txtName2USDFText = objectReference:GetRefValue("txtName2USDFText")
	self.imageUImage = objectReference:GetRefValue("imageUImage")
	self.widgetRectTransform = objectReference:GetRefValue("widgetRectTransform")
	self.txtNameSmallUSDFText = objectReference:GetRefValue("txtNameSmallUSDFText")
	self.areaTeleportButton = objectReference:GetRefValue("btnConfirmUButton")
	self.areaTeleportNameText = nil

	if self.areaTeleportButton then
		self.areaTeleportNameText = self.areaTeleportButton:GetComponent("ObjectReference"):GetRefValue("txtNameUText")
	end

	self.dadgeProgressUComponent = objectReference:GetRefValue("dadgeProgressUComponent")
	self.weatherTransform = objectReference:GetRefValue("weatherTransform")
	self.dadgeListUCentralList = objectReference:GetRefValue("dadgeListUCentralList")
	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.leftBtnUButton = objectReference:GetRefValue("leftBtnUButton")
	self.rightBtnUButton = objectReference:GetRefValue("rightBtnUButton")

	if self.ctrl and self.ctrl.view and self.ctrl.view.consoleBarTransform then
		self.leftBtnUButton:SetHotkeyConsoleBarMultiPaths("CONSOLE_BAR_CYCLE_BADGE_REWARD", 8, {
			"Raw/GamepadLeftShoulder",
			"Raw/GamepadRightShoulder"
		}, nil, nil, self.ctrl.view.consoleBarTransform)
	end

	self.lastSmallAreaId = smallAreaId

	self:applySidebar()

	self.weatherTimer = self.ctrl:startTimer(function()
		local _, page = self.uINodeMapPetAreaFloatUComponent:TryGetCurrentPage("Tab")

		self:RefreshWeatherTime(page == 0)
	end, 1, true)

	local _, page = self.uINodeMapPetAreaFloatUComponent:TryGetCurrentPage("Tab")

	self:RefreshWeatherTime(page == 0)
	self:RefreshWeather()

	function self.uINodeMapPetAreaFloatUComponent.luaTryChangePage(name, pageIdx)
		if name == "Tab" and pageIdx == 0 then
			self:RefreshWeatherTime(true)
		elseif name == "Tab" and pageIdx == 1 then
			self:RefreshWeatherTime()
		end
	end

	function btnCloseUButton.luaClick()
		self:dismissPanel()
	end

	bgCloseUButton.luaClick = btnCloseUButton.luaClick

	function self.buttonIconWeatherUButton.luaClick()
		pg.global.setRedDot(RedDotConst.RedDotPath.FUNC_MENU_MAP_WEATHER_ICON, self.buttonIconWeatherUButton, false, RedDotConst.RedDotStyle.POINT)
		pg.global.prefsCacheUtils:setInt(ClientConst.PrefKey.LastSelectMapPetTab, 1)
	end

	function self.buttonIconMysticUButton.luaClick()
		self.showWeatherTips = false

		self.labelTipsRectTransform.gameObject:SetActiveEx(self.showWeatherTips)
		pg.global.prefsCacheUtils:setInt(ClientConst.PrefKey.LastSelectMapPetTab, 0)
	end

	function self.buttonEmptyUButton.luaClick()
		if self.showWeatherTips then
			self.showWeatherTips = false

			UIUtils.PlayAnimation(self.labelTipsAnimation, "VX_Node_Map_PetArea_Float_Tips_Out", function()
				self.labelTipsRectTransform.gameObject:SetActiveEx(self.showWeatherTips)
			end)
			self.buttonEmptyUButton.gameObject:SetActiveEx(false)
		end
	end

	function self.petListUList.luaRenderItem(button, index, data)
		local list = button:GetComponent("ObjectReference"):GetRefValue("listUList")

		self.petLists[index + 1] = list

		function list.luaRenderItem(button1, index1, data1)
			LuaUIUtils.renderMapPetList(button1, index1, data1, smallAreaId)
		end

		local index_ = index + 1

		function list.luaClick()
			for i, list_ in ipairs(self.petLists) do
				if i ~= index_ then
					list_:DeselectAll()
				end
			end
		end

		list:SetList(data.petInfo)
	end

	local minLv, maxLv = MapHelper.getAreaRecommandLevel(smallAreaId)

	ClientTextUtils.setText(txtLvUBaseText, ClientTextUtils.formatShortLevelRange(minLv, maxLv))
	ClientTextUtils.setText(self.txtNumUSDFText, self:getSmallAreaPetProgressStr(smallAreaId))
	MapUtils.renderDadgeProgress(self.dadgeProgressUComponent.transform:GetComponent("ObjectReference"), smallAreaId, self.petAreaUComponent)

	self.weatherTaskContainer = self.weatherTaskContainer or {}

	MapUtils.renderWeatherIcon(smallAreaId, self.weatherTaskContainer, self.weatherTransform)

	local redDot1, redDot2, redDot3 = pg.game.map:getPetAreaRewardStateById(smallAreaId)

	pg.global.setRedDot(RedDotConst.RedDotPath.FUNC_MENU_MAP_DISTRIBUTE_TAB_ICON, self.buttonIconMysticUButton, redDot1 or redDot2 or redDot3, RedDotConst.RedDotStyle.REWARD)

	self.petLists = {}

	local curPlatform = ClientUtils.getAdaptionPlatform()

	if curPlatform == UIConst.PLATFORM.Mobile then
		self.petListUList:SetList(LuaUIUtils.getSmallAreaPetData(smallAreaId, {
			4,
			5,
			4,
			5,
			4,
			5,
			4,
			5,
			4,
			5,
			4,
			5
		}))
	else
		self.petListUList:SetList(LuaUIUtils.getSmallAreaPetData(smallAreaId, {
			3,
			4,
			3,
			4,
			3,
			4,
			3,
			4,
			3,
			4,
			3,
			4
		}))
	end

	MapUtils.renderBadgeList(self.dadgeListUCentralList, smallAreaId)

	local stages, _, curFocusStage = MapUtils.getBadgeStageStatus(smallAreaId)

	self.badgeStages = stages
	self.joystickCurIndex = curFocusStage and curFocusStage - 1 or 0

	function self.leftBtnUButton.luaClick()
		if not self.dadgeListUCentralList or not self.dadgeListUCentralList.gameObject.activeSelf then
			return true
		end

		if self.joystickCurIndex <= 0 then
			return true
		end

		self.joystickCurIndex = self.joystickCurIndex - 1

		MapUtils.renderBadgeList(self.dadgeListUCentralList, self.smallAreaId, self.joystickCurIndex)
	end

	function self.rightBtnUButton.luaClick()
		if not self.dadgeListUCentralList or not self.dadgeListUCentralList.gameObject.activeSelf then
			return true
		end

		if not self.badgeStages or self.joystickCurIndex >= #self.badgeStages - 1 then
			return true
		end

		self.joystickCurIndex = self.joystickCurIndex + 1

		MapUtils.renderBadgeList(self.dadgeListUCentralList, self.smallAreaId, self.joystickCurIndex)
	end

	self:refreshCollectionView()

	return true
end

function MapPetAreaComponent:findFirstUnlockedLeylineCluster(smallAreaId)
	if not smallAreaId or smallAreaId == 0 or not self.ctrl then
		return nil
	end

	local sceneId = pg.game.map:convertSceneId(self.ctrl.sceneId)
	local anchors = MapMarkLeylineTreeLargeAreaIndexData[sceneId]

	if not anchors then
		return nil
	end

	local pickedId, pickedMark

	for anchorId in pairs(anchors) do
		local mark = self.ctrl:getMarkInfo(anchorId)

		if mark and mark.markConfigId == Const.MAP_MARK_LEYLINETREE_TRANSMIT and mark.largeAreaId == smallAreaId and self.ctrl:markTypeProcessed(anchorId, mark.markType) >= Const.MAP_MARK_STATUS_UNLOCKED and (not pickedId or anchorId < pickedId) then
			pickedId = anchorId
			pickedMark = mark
		end
	end

	return pickedId, pickedMark
end

function MapPetAreaComponent:applySidebar()
	if IsNil(self.objectReference) then
		return
	end

	if self.sidebar and self.sidebar.mode == SIDEBAR_MODE_LEYLINE_CLUSTER then
		self:applyLeylineClusterSidebar()
	else
		self:applyAreaSidebar()
	end
end

function MapPetAreaComponent:refreshTitleTime()
	if not self.uINodeMapPetAreaFloatUComponent then
		return
	end

	local _, page = self.uINodeMapPetAreaFloatUComponent:TryGetCurrentPage("Tab")

	self:RefreshWeatherTime(page == 0)
end

function MapPetAreaComponent:applyAreaSidebar()
	local areaName = pg.getLocalizationText(self.smallAreaCfg.areaName)

	self.weatherText = areaName

	if pg.game.setting:getShowDebugId() then
		self.weatherText = string.format("%s-%s", areaName, tostring(self.smallAreaId))
	end

	self.txtNameSmallUSDFText.gameObject:SetActiveEx(false)
	self.widgetRectTransform.gameObject:SetActiveEx(false)
	self:refreshTitleTime()
	self.txtName2USDFText.gameObject:SetActiveEx(true)
	self.imageUImage.gameObject:SetActiveEx(true)
	self.txtNumUSDFText.gameObject:SetActiveEx(true)

	if self.areaTeleportNameText then
		self.areaTeleportNameText.gameObject:SetActiveEx(false)
	end

	local button = self.areaTeleportButton

	if not button then
		return
	end

	local spawnerId, mark = self:findFirstUnlockedLeylineCluster(self.smallAreaId)

	if not spawnerId or not mark then
		button.gameObject:SetActiveEx(false)

		button.luaClick = nil

		self.txtName2USDFText.gameObject:SetActiveEx(false)
		self.imageUImage.gameObject:SetActiveEx(false)

		return
	end

	local titleInfo = MapHelper.getMapMarkTitleDisplayInfo(mark, MapHelper.MapMarkTitleDisplayType.Split)

	ClientTextUtils.setText(self.txtName2USDFText, pg.getFormatText(pg.getGameString("MAP_AREA_TELEPORT_TO_LEYLINE_CLUSTER"), titleInfo.normal.displayText))

	self.imageUImage.url = MapUtils.getMarkDefaultResIcon(mark.markConfigId)

	button.gameObject:SetActiveEx(true)

	function button.luaClick()
		self.ctrl:teleportToMark(spawnerId, mark)
	end
end

function MapPetAreaComponent:applyLeylineClusterSidebar()
	local sidebar = self.sidebar
	local titleInfo = MapHelper.getMapMarkTitleDisplayInfo(sidebar.mark, MapHelper.MapMarkTitleDisplayType.Split)
	local titleData = titleInfo.normal

	self.weatherText = titleData.displayText

	if pg.game.setting:getShowDebugId() then
		self.weatherText = string.format("%s-%s", titleData.displayText, tostring(sidebar.spawnerId))
	end

	ClientTextUtils.setText(self.txtNameSmallUSDFText, titleData.prefixText)
	self.txtNameSmallUSDFText.gameObject:SetActiveEx(titleData.withTitleType)
	self.widgetRectTransform.gameObject:SetActiveEx(true)
	self:refreshTitleTime()
	self.txtName2USDFText.gameObject:SetActiveEx(false)
	self.imageUImage.gameObject:SetActiveEx(false)
	self.txtNumUSDFText.gameObject:SetActiveEx(true)

	if self.areaTeleportNameText then
		self.areaTeleportNameText.gameObject:SetActiveEx(true)
		ClientTextUtils.setTextWithId(self.areaTeleportNameText, 1076339221)
	end

	local button = self.areaTeleportButton

	if not button then
		return
	end

	button.gameObject:SetActiveEx(true)

	local spawnerId, mark = sidebar.spawnerId, sidebar.mark

	function button.luaClick()
		self.ctrl:teleportToMark(spawnerId, mark)
	end
end

function MapPetAreaComponent:refreshCollectionView()
	if IsNil(self.objectReference) or not self.smallAreaId or not self.dadgeListUCentralList then
		return
	end

	MapUtils.renderBadgeList(self.dadgeListUCentralList, self.smallAreaId)

	local redDot1, redDot2, redDot3 = pg.game.map:getPetAreaRewardStateById(self.smallAreaId)

	pg.global.setRedDot(RedDotConst.RedDotPath.FUNC_MENU_MAP_DISTRIBUTE_TAB_ICON, self.buttonIconMysticUButton, redDot1 or redDot2 or redDot3, RedDotConst.RedDotStyle.REWARD)
end

function MapPetAreaComponent:getAreaPetProgress(areaId)
	local smallAreas = MapAreaToSmallArea[areaId]

	if not smallAreas then
		return 0
	end

	local catchCount = 0
	local totalCount = 0

	for _, smallAreaId in ipairs(smallAreas) do
		if MapSmallAreaIdToIndex[smallAreaId] then
			local subCatchCount, subTotalCount = Utils.getBlockCatchedCount(pg.me, smallAreaId)

			catchCount = catchCount + subCatchCount
			totalCount = totalCount + subTotalCount
		end
	end

	return totalCount > 0 and catchCount / totalCount or 0
end

function MapPetAreaComponent:getAreaPetProgressStr(areaId)
	local progress = self:getAreaPetProgress(areaId)

	if progress > 0 then
		progress = math.max(progress, 0.01)
	end

	return ClientTextUtils.concatByLanguage(string.format("%d", progress * 100), "%")
end

function MapPetAreaComponent:getSmallAreaPetProgress(smallAreaId)
	local rate = Utils.getBlockCatchedRate(pg.me, smallAreaId)

	return rate or 0
end

function MapPetAreaComponent:getSmallAreaPetProgressStr(smallAreaId)
	return ClientTextUtils.concatByLanguage(string.format("%d", self:getSmallAreaPetProgress(smallAreaId) * 100), "%")
end

return MapPetAreaComponent
