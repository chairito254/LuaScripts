-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HomelandPetManage\\Component\\PlotDetailManageComponent.lua

local logger = require("Core.Log.LoggerManager").getLogger("PlotDetailManageComponent")
local Class = require("Core.Framework.Class")
local PetManagementUtils = require("Utils.PetManagementUtils")
local HomeLandUtils = require("Common.Utils.HomeLandUtils")
local UIConst = require("Const.UIConst")
local UIComponent = require("Guis.Helper.UIComponent")
local PlotDetailManageComponent = Class.LightClass("PlotDetailManageComponent", UIComponent)
local ClientTextUtils = require("Utils.ClientTextUtils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local Time = require("Core.Common.Time")
local ItemData = require("Data.item_data")
local NoticeDef = require("Common.NoticeDef")
local ItemUtils = require("Common.Utils.ItemUtils")
local Utils = require("Common.Utils.Utils")
local Const = require("Common.Const.Const")
local ClientConst = require("Const.ClientConst")
local GlobalData = require("Core.Client.GlobalData")
local ClientUtils = require("Utils.ClientUtils")
local PetManagementDataHelper = require("Utils.PetManagementDataHelper")
local HomelandOperateData = require("Data.homeland_operate_data")
local HomelandFacilityData = require("Data.homeland_facility_data")
local PetTalentData = require("Data.pet_talent_data")
local PetData = require("Data.pet_data")
local HomeAbilityData = require("Data.home_ability_data")
local HotkeyConst = require("Const.HotkeyConst")
local TimerManager = require("Core.Timer.TimerManager")
local KeyBindingPro = CS.FunPlus.WorldX.GUIS.Panels.Utils.KeyBindingPro

PlotDetailManageComponent.PetWorkMode = {
	Rest = 1,
	Work = 2
}

function PlotDetailManageComponent:findObjects()
	return
end

function PlotDetailManageComponent:initView()
	self.ornamentInfo = nil
	self.petList = {}
	self.isMaxWork = true

	self.uWidget:LoadDefaultUrlManually(function()
		self:onContentLoaded()
		self:addListener()
		self:refreshPlotDetailManage(self.ornamentInfo)
	end)
end

function PlotDetailManageComponent:onContentLoaded()
	local content = self.uWidget.content
	local objectReference = content:GetComponent("ObjectReference")

	self.textUSDFText = objectReference:GetRefValue("textUSDFText")
	self.listRecommendUList = objectReference:GetRefValue("listRecommendUList")
	self.listCharacterUList = objectReference:GetRefValue("listCharacterUList")
	self.listPetRecommendUList = objectReference:GetRefValue("listPetRecommendUList")
	self.listPetUList = objectReference:GetRefValue("listPetUList")
	self.elementGradeUButton = objectReference:GetRefValue("elementGradeUButton")
	self.layoutBoxUWidget = objectReference:GetRefValue("layoutBoxUWidget")
	self.txtGradeUSDFText = objectReference:GetRefValue("txtGradeUSDFText")
	self.emptyUWidget = objectReference:GetRefValue("emptyUWidget")
	self.txtEmptyUSDFText = objectReference:GetRefValue("txtEmptyUSDFText")
end

function PlotDetailManageComponent:addListener()
	ClientTextUtils.setText(self.textUSDFText, pg.getGameString("RECOMMEND"))
	ClientTextUtils.setText(self.txtEmptyUSDFText, pg.getGameString("HOMELAND_NO_PETS"))

	function self.listCharacterUList.luaRenderItem(button, _, itemData)
		local talentTemplateId = itemData.templateId

		LuaUIUtils.renderTalentItem(button, talentTemplateId)

		local objectReference = button:GetComponent("ObjectReference")
		local rayBoxUWidget = objectReference:GetRefValue("rayBoxUWidget")

		rayBoxUWidget.gameObject:SetActiveEx(true)

		function button.luaClick()
			local talentData = {}
			local name = PetTalentData[talentTemplateId].talentName
			local icon = PetTalentData[talentTemplateId].talentIcon
			local quality = PetTalentData[talentTemplateId].rarity
			local id = talentTemplateId
			local group = PetTalentData[talentTemplateId].group
			local homeDesc = PetTalentData[talentTemplateId].homeDesc
			local breedTalent = {}

			breedTalent[#breedTalent + 1] = {
				name = name,
				icon = icon,
				quality = quality,
				id = id,
				group = group,
				homeDesc = homeDesc
			}
			talentData.targetRect = self.layoutBoxUWidget
			talentData.autoHor = true
			talentData.type = UIConst.GIFT_TYPE.HOME
			talentData.breedTalent = breedTalent
			talentData.title = pg.getGameString("HOME_PERSONALITY_RECOMMEND")

			pg.global.ui:open(UIConst.UI_ID_PET_GIFT_TIPS_RECOMMEND, talentData)
		end
	end

	function self.listPetRecommendUList.luaRenderItem(button, index, data)
		if data.tIndex == 1 then
			button.name = self.model.NULLPET_TAG .. self.model.HOME_SPLIT .. tostring(index + 1)
			button.interactable = false

			return
		end

		self:refreshPetListView(button, data)

		button.name = self.model.WORKPET_TAG .. self.model.HOME_SPLIT .. tostring(index + 1)
	end

	function self.listPetUList.luaRenderItem(button, index, data)
		local petList = {}

		if data.mode == self.PetWorkMode.Rest then
			petList = self.restPetList
		elseif data.mode == self.PetWorkMode.Work then
			petList = self.workPetList
		end

		local objectReference = button:GetComponent("ObjectReference")
		local textTextPlus = objectReference:GetRefValue("textTextPlus")
		local listPetInfoUList = objectReference:GetRefValue("listPetInfoUList")
		local iconJobUImage = objectReference:GetRefValue("iconJobUImage")

		iconJobUImage.url = data.icon

		ClientTextUtils.setText(textTextPlus, data.text)

		function listPetInfoUList.luaRenderItem(button, index, data)
			self:refreshPetListView(button, data)
		end

		listPetInfoUList:SetList(petList)
	end
end

function PlotDetailManageComponent:_bindPetItemGamepadHotkeys(button)
	if not button or not button.gameObject then
		return
	end

	local yBind = KeyBindingPro.GetOrAddKeyBindingByName(button.gameObject, "PlotDetailManage_PetItemY")

	yBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonNorth
	yBind.isVirtual = true

	function yBind.luaTrigger(inputInfo)
		if inputInfo.phase == "Performed" then
			self:onGamepadNorthPressed(button)
		end

		return true
	end

	local xBind = KeyBindingPro.GetOrAddKeyBindingByName(button.gameObject, "PlotDetailManage_PetItemX")

	xBind.actionPath = HotkeyConst.INPUT_MAP_ACTION_KEY.GamepadButtonWest
	xBind.isVirtual = true

	function xBind.luaTrigger(inputInfo)
		if inputInfo.phase ~= "Performed" then
			return true
		end

		return not self:onGamepadWestPressed(button)
	end
end

function PlotDetailManageComponent:refreshPetListView(button, data)
	button.dataFromUList = data

	self:_bindPetItemGamepadHotkeys(button)

	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")
	local btnCancelWorkingUContainer = objectReference:GetRefValue("btnCancelWorkingUContainer")
	local iconFavUContainer = objectReference:GetRefValue("iconFavUContainer")
	local petExchangeUButton = objectReference:GetRefValue("petExchangeUButton")
	local iconWorkStateUImage = objectReference:GetRefValue("iconWorkStateUImage")
	local panelHomeworkUButton = objectReference:GetRefValue("panelHomeworkUButton")
	local numUSDFText = objectReference:GetRefValue("numUSDFText")
	local abilityUWidget = objectReference:GetRefValue("abilityUWidget")
	local listAbilityUList = objectReference:GetRefValue("listAbilityUList")
	local petCharUButton = objectReference:GetRefValue("petCharUButton")
	local petCharacterUWidget = objectReference:GetRefValue("petCharacterUWidget")
	local petIdRectTransform = objectReference:GetRefValue("petIdRectTransform")

	abilityUWidget:SetActive(false)

	local petInfo = pg.space.pets[data.petId]
	local renderInfo = {
		petId = petInfo.templateId,
		label = petInfo.label
	}

	iconUImage:SetUrlWithCallback(LuaUIUtils.getPetIcon(PetData[renderInfo.petId].iconName, LuaUIUtils.PET_ICON, renderInfo.label), function()
		if iconUImage.sprite == nil then
			iconUImage.url = LuaUIUtils.getPetIcon(PetData[renderInfo.petId].iconName, LuaUIUtils.PET_ICON, 0)
		end
	end)

	button.draggable = not data.currentWork and not data.workLocked

	if data.currentWork then
		CS.XGUI.EventSystems.DragEventListener.Remove(button.gameObject)
	end

	if not data.currentWork and data.workLocked then
		local listener = CS.XGUI.EventSystems.DragEventListener.Get(button.gameObject)

		listener.onInitDrag = nil
		listener.onDrag = nil
		listener.onEndDrag = nil

		function listener.onBeginDrag()
			if button.dataFromUList == data then
				LuaUIUtils.showPetWorkLockTip(data.petId, true)
			end
		end
	end

	button.visualInteractable = not data.currentWork
	button.enabledTooltip = false

	local requireAbilityId, requireAbilityLevel = self:getRequireAbilityInfo()
	local petData = PetData[petInfo.templateId]
	local petAbilityLevel = requireAbilityId and petData.homeAbility and petData.homeAbility[requireAbilityId]
	local facilityType = Utils.getHomeFacilityType(self.ornamentInfo.homeId)
	local facilityInfo = pg.space.facility[self.ornamentInfo.ornamentId]

	petCharUButton:SetActive(petAbilityLevel ~= nil)

	if petAbilityLevel then
		LuaUIUtils.renderHomeAbility(petCharUButton, requireAbilityId, petAbilityLevel)
		petCharUButton:TryChangePage("Condition", requireAbilityLevel <= petAbilityLevel and 1 or 0)
	end

	local workRate = data.opId and Utils.calcWorkRate(facilityType, data.opId, data.workload, facilityInfo.formulaId)

	panelHomeworkUButton:SetActive(data.opId ~= nil)

	if workRate then
		button:TryChangePage("Reason", 1)
		panelHomeworkUButton:TryChangePage("WorkRatio", workRate >= 1 and 1 or 2)
		ClientTextUtils.setText(numUSDFText, string.format("%s%%", math.floor(workRate * 100)))
	else
		ClientTextUtils.setText(numUSDFText, "0%")
		panelHomeworkUButton:TryChangePage("WorkRatio", 0)
	end

	if data.fitPersonality and data.fitPersonality ~= 0 then
		petCharacterUWidget:SetActive(true)
		LuaUIUtils.renderTalentItem(petExchangeUButton, data.fitPersonality)
	else
		petCharacterUWidget:SetActive(false)
	end

	iconWorkStateUImage:SetActive(data.isWork == true)
	LuaUIUtils.setHomePetCancelButton(btnCancelWorkingUContainer, false)
	LuaUIUtils.renderPetWorkLock(button, objectReference, data, data.currentWork and self.ornamentInfo.ornamentId)

	function button.luaClick()
		if data.currentWork or data.workLocked or self.isMaxWork then
			return
		end

		self:setWorkNewPet(data)
	end

	function button.luaEndDrag(dropWidget, pointerWidget)
		if data.currentWork then
			return
		end

		self:dragWorkOrRestPetEnd(data, dropWidget)
	end
end

function PlotDetailManageComponent:onGamepadNorthPressed(button)
	if not pg.game.input or not pg.game.input:isUsingGamepad() then
		return
	end

	local navMgr = CS.XGUI.Navigation.NavManager.Instance

	if not navMgr or navMgr.CurrentFocusedUContent ~= button then
		return
	end

	local data = button.dataFromUList

	if not data or data.tIndex == 1 or not data.petId or data.currentWork then
		return
	end

	if data.workLocked then
		LuaUIUtils.showPetWorkLockTip(data.petId, true)
	elseif self.isMaxWork then
		local slot = self:_findFirstWorkSlot()

		if slot then
			self:setWorkNewPet(data, slot)
		end
	else
		self:setWorkNewPet(data)
	end
end

function PlotDetailManageComponent:onGamepadWestPressed(button)
	if not pg.game.input or not pg.game.input:isUsingGamepad() then
		return false
	end

	local navMgr = CS.XGUI.Navigation.NavManager.Instance

	if not navMgr or navMgr.CurrentFocusedUContent ~= button then
		return false
	end

	local data = button.dataFromUList

	if data and data.currentWork and data.canToggleLock then
		LuaUIUtils.togglePetWorkLock(self.ornamentInfo.ornamentId, data.posIndex, data.petId)
	else
		self:trySetDefaultFocus()
	end

	return true
end

function PlotDetailManageComponent:_findFirstWorkSlot()
	local lockedSlot

	for _, slot in ipairs(self.petList) do
		if slot.petId then
			if not slot.workLocked then
				return slot
			end

			lockedSlot = lockedSlot or slot
		end
	end

	return lockedSlot
end

function PlotDetailManageComponent:trySetDefaultFocus()
	if not pg.game.input or not pg.game.input:isUsingGamepad() then
		return
	end

	if not self.listPetRecommendUList then
		return
	end

	local navMgr = CS.XGUI.Navigation.NavManager.Instance

	if not navMgr then
		return
	end

	if self.petList then
		for idx, slot in ipairs(self.petList) do
			if slot.tIndex == 0 and slot.petId then
				local ok, btn = self.listPetRecommendUList:TryGetChildAt(idx - 1)

				if ok and btn then
					navMgr:FocusItem(btn)

					return
				end
			end
		end
	end
end

function PlotDetailManageComponent:setWorkNewPet(data, targetSlot)
	local space = pg.space
	local ornamentId = self.ornamentInfo.ornamentId

	if HomeLandUtils.getPetWorkLock(space, data.petId) then
		LuaUIUtils.showPetWorkLockTip(data.petId, true)

		return
	end

	if targetSlot and targetSlot.workLocked then
		LuaUIUtils.showPetWorkLockTip(targetSlot.petId, true)

		return
	end

	local function allocate()
		if pg.space ~= space then
			return
		end

		if targetSlot then
			space:replaceHomePetWork(data.petId, ornamentId, targetSlot.posIndex, targetSlot.petId or "")
		else
			space:allocateHomePetWork(data.petId, ornamentId, Const.HOMELAND_FACILITY_OP_TYPE.MOVING, true)
		end
	end

	if data.isWork then
		ClientUtils.showConfirmRaw(pg.getGameString("HOMELAND_PLOT_WORKPET_CONFIRM_TITLE"), pg.getGameString("HOMELAND_PLOT_WORKPET_CONFIRM_DESC"), allocate)
	else
		allocate()
	end
end

function PlotDetailManageComponent:dragWorkOrRestPetEnd(petInfo, dropWidget)
	if not dropWidget then
		return
	end

	local info = string.split(dropWidget.gameObject.name, self.model.HOME_SPLIT)
	local slot = self.petList[tonumber(info[2])]

	if slot and (info[1] == self.model.WORKPET_TAG and slot.petId or info[1] == self.model.NULLPET_TAG and not slot.petId) then
		self:setWorkNewPet(petInfo, slot)
	end
end

function PlotDetailManageComponent:refreshPlotDetailManage(ornamentInfo)
	if not ornamentInfo then
		return
	end

	local lastOrnamentId = self.ornamentInfo and self.ornamentInfo.ornamentId

	self.ornamentInfo = ornamentInfo

	if not self.uWidget:CheckURLLoaded() then
		return
	end

	local facilityInfo = pg.me.space.facility[ornamentInfo.ornamentId]

	if not self.model:canHomeObjectPlacePet(ornamentInfo.homeId, facilityInfo) then
		self.restPetList, self.workPetList = nil

		return
	end

	self:refreshAccessAndAbility()
	self:refreshPetWorkList()
	self:refreshHomelandPetList()

	local petListBoxInfo = self:getPetListBoxInfo()

	self.emptyUWidget:SetActive(#petListBoxInfo == 0)
	self.listPetUList:SetActive(#petListBoxInfo > 0)
	self.listPetUList:SetList(petListBoxInfo)

	if lastOrnamentId ~= ornamentInfo.ornamentId then
		if self.focusTimer then
			TimerManager.removeTimer(self.focusTimer)

			self.focusTimer = nil
		end

		self.focusTimer = TimerManager.addNextFrameCb(function()
			self.focusTimer = nil

			self:trySetDefaultFocus()
		end)
	end
end

function PlotDetailManageComponent:getPetListBoxInfo()
	local res = {}

	if self.restPetList and #self.restPetList > 0 then
		table.insert(res, {
			icon = "$UI_Home_ToplogoState_Sleep.png",
			text = pg.getGameString("HOMELAND_PLOT_REST"),
			mode = self.PetWorkMode.Rest
		})
	end

	if self.workPetList and #self.workPetList > 0 then
		table.insert(res, {
			icon = "$UI_Home_TopLogoState_Hammer.png",
			text = pg.getGameString("HOME_FACILITY_WORKING"),
			mode = self.PetWorkMode.Work
		})
	end

	return res
end

function PlotDetailManageComponent:refreshHomelandPetList()
	if not self.ornamentInfo then
		return
	end

	local workPetList, restPetList, lockedPetList = {}, {}, {}
	local space = pg.space
	local ornamentId = self.ornamentInfo.ornamentId
	local facility = space.facility[ornamentId]
	local facilityId = Utils.getHomeObjectFacilityId(self.ornamentInfo.homeId)
	local requireAbilityId = self:getRequireAbilityInfo()

	for petId, pet in pairs(space.pets) do
		if HomeLandUtils.isHomePetInProduceArea(space, petId) then
			local workLock = HomeLandUtils.getPetWorkLock(space, petId)
			local lockedElsewhere = workLock and workLock.ornamentId ~= ornamentId
			local petData = PetData[pet.templateId]
			local ability = requireAbilityId and petData.homeAbility and petData.homeAbility[requireAbilityId] or 0

			if ability > 0 and (not workLock or lockedElsewhere) and Utils.checkHomePetStateValid(pet, space) and Utils.checkHomePetCanDoOperId(pet.templateId, facility.facilityState) then
				local allocation = space.allocation[petId]
				local working = allocation and not Const.HOMELAND_IGNORE_WORK_TYPE[allocation.opId]
				local list

				if lockedElsewhere then
					list = lockedPetList
				elseif not working then
					list = restPetList
				elseif allocation.ornamentId ~= ornamentId then
					list = workPetList
				end

				if list then
					local petByMe = pg.me.pets[petId]

					list[#list + 1] = {
						tIndex = 0,
						petId = petId,
						opId = requireAbilityId and facility.facilityState,
						workload = Utils.calcHomePetTimeWorkload(petByMe, facility.facilityState, facilityId, space:checkHomePetHasFood()),
						fitPersonality = Utils.getHomePetFitPersonality(petByMe, facilityId),
						isWork = working == true or lockedElsewhere == true,
						workLocked = lockedElsewhere == true
					}
				end
			end
		end
	end

	for _, data in ipairs(lockedPetList) do
		workPetList[#workPetList + 1] = data
	end

	self.workPetList = workPetList
	self.restPetList = restPetList
end

function PlotDetailManageComponent:refreshPetWorkList(onlyChanged)
	if not self.ornamentInfo then
		return
	end

	local space = pg.space
	local ornamentId = self.ornamentInfo.ornamentId
	local facility = space.facility[ornamentId]
	local slots = LuaUIUtils.getFacilityPetSlots(space, ornamentId)
	local maxPetCount = Utils.getFacilityMaxPetCount(self.ornamentInfo.homeId)
	local isOwner = space:isSelfHomeland(pg.me)
	local canLock = isOwner and maxPetCount > 0 and HomeLandUtils.canLockPetWork(space, ornamentId)

	onlyChanged = onlyChanged and #self.petList == maxPetCount

	if not onlyChanged then
		table.clear(self.petList)
	end

	local occupantsChanged = not onlyChanged

	self.isMaxWork = true

	for posIndex = 1, maxPetCount do
		local petId = slots[posIndex]
		local slot = {
			tIndex = 1,
			posIndex = posIndex
		}

		if petId then
			local allocation = space.allocation[petId]
			local working = allocation and allocation.ornamentId == ornamentId and not Const.HOMELAND_IGNORE_WORK_TYPE[allocation.opId]

			slot.tIndex = 0
			slot.petId = petId
			slot.currentWork = true
			slot.workLocked = facility.lockedPets and facility.lockedPets[posIndex] == petId
			slot.canToggleLock = canLock or isOwner and slot.workLocked == true

			if working then
				slot.isWork = true
				slot.opId = allocation.opId
				slot.workload = allocation.workload
				slot.fitPersonality = allocation.fitTalent
			end
		else
			self.isMaxWork = false
		end

		local previous = self.petList[posIndex]

		if onlyChanged and previous.petId == petId then
			if previous.workLocked ~= slot.workLocked or previous.canToggleLock ~= slot.canToggleLock then
				previous.workLocked = slot.workLocked
				previous.canToggleLock = slot.canToggleLock

				local visible, button = self.listPetRecommendUList:TryGetChildAt(posIndex - 1)

				if visible then
					if button.dataFromUList == previous then
						LuaUIUtils.renderPetWorkLock(button, button:GetComponent("ObjectReference"), previous, ornamentId)
					else
						self.listPetRecommendUList:SetElement(posIndex - 1, previous)
					end
				end
			end
		else
			self.petList[posIndex] = slot

			if onlyChanged then
				self.listPetRecommendUList:SetElement(posIndex - 1, slot)
			end

			occupantsChanged = true
		end
	end

	if not onlyChanged then
		self.listPetRecommendUList:SetList(self.petList)
	end

	return occupantsChanged
end

function PlotDetailManageComponent:updateCandidateLockItems(list, before, after)
	local positions = {}

	for i, pet in ipairs(after) do
		positions[pet.petId] = i
	end

	local kept = {}
	local nextKept = #after + 1

	for i = #before, 1, -1 do
		local pet = before[i]
		local pos = positions[pet.petId]

		if not pos or nextKept <= pos or pet.workLocked ~= after[pos].workLocked and i ~= pos then
			list:RemoveElement(i - 1)
		else
			nextKept = pos
			kept[pet.petId] = pet
		end
	end

	for i, pet in ipairs(after) do
		local previous = kept[pet.petId]

		if not previous then
			list:InsertElement(i - 1, pet)
		elseif previous.workLocked ~= pet.workLocked then
			list:SetElement(i - 1, pet)
		else
			after[i] = previous
		end
	end
end

function PlotDetailManageComponent:refreshPetWorkLocks(changedId, ornament)
	if not self.ornamentInfo or self.ornamentInfo.ornamentId ~= ornament.ornamentId or not self.restPetList or not self.uWidget:CheckURLLoaded() then
		return false
	end

	if not self.model:canHomeObjectPlacePet(ornament.homeId, pg.space.facility[ornament.ornamentId]) then
		return false
	end

	if changedId == ornament.ornamentId and not self:refreshPetWorkList(true) then
		return true
	end

	local oldRest, oldWork = self.restPetList, self.workPetList

	self:refreshHomelandPetList()

	local groups = self:getPetListBoxInfo()

	if (#oldRest == 0 and #oldWork == 0) ~= (#groups == 0) then
		self.emptyUWidget:SetActive(#groups == 0)
		self.listPetUList:SetActive(#groups > 0)
	end

	local index = 0

	for _, mode in ipairs({
		self.PetWorkMode.Rest,
		self.PetWorkMode.Work
	}) do
		local before = mode == self.PetWorkMode.Rest and oldRest or oldWork
		local after = mode == self.PetWorkMode.Rest and self.restPetList or self.workPetList

		if #after > 0 then
			if #before == 0 then
				self.listPetUList:InsertElement(index, groups[index + 1])
			else
				local visible, group = self.listPetUList:TryGetChildAt(index)

				if visible then
					local refs = group:GetComponent("ObjectReference")

					self:updateCandidateLockItems(refs:GetRefValue("listPetInfoUList"), before, after)
				end
			end

			index = index + 1
		elseif #before > 0 then
			self.listPetUList:RemoveElement(index)
		end
	end

	return true
end

function PlotDetailManageComponent:refreshAccessAndAbility()
	local facilityId = Utils.getHomeObjectFacilityId(self.ornamentInfo.homeId)
	local hasAccessRecommend = false

	if not facilityId then
		self.listCharacterUList:SetList({})
	else
		local facilityInfo = HomelandFacilityData[facilityId] or {}

		if facilityInfo.personalityDes then
			hasAccessRecommend = true

			local personalityList = {}

			table.insert(personalityList, {
				templateId = facilityInfo.personalityDes
			})
			self.listCharacterUList:SetList(personalityList)
		else
			self.listCharacterUList:SetList({})
		end
	end

	local hasAbilityRecommend = false
	local requireAbilityId, petAbilityLevel = self:getRequireAbilityInfo()

	if requireAbilityId and petAbilityLevel then
		local homeAbilityData = HomeAbilityData[requireAbilityId]

		if not homeAbilityData then
			self.elementGradeUButton:SetActive(false)
		else
			self.elementGradeUButton:SetActive(true)

			hasAbilityRecommend = true

			ClientTextUtils.setText(self.txtGradeUSDFText, "L" .. petAbilityLevel)

			self.elementGradeUButton.icon.url = homeAbilityData.icon
			self.elementGradeUButton.background.colorCode = homeAbilityData.iconColor
		end
	else
		self.elementGradeUButton:SetActive(false)
	end

	self.elementGradeUButton.interactable = false

	self.textUSDFText:SetActive(hasAbilityRecommend or hasAccessRecommend)
end

function PlotDetailManageComponent:getRequireAbilityInfo()
	if not self.ornamentInfo then
		return
	end

	local facilityInfo = pg.space.facility[self.ornamentInfo.ornamentId]

	if not facilityInfo then
		return nil
	end

	return Utils.getHomePetTimeWorkloadAbilityLevel(facilityInfo.facilityState)
end

function PlotDetailManageComponent:onDestroy()
	if self.focusTimer then
		TimerManager.removeTimer(self.focusTimer)

		self.focusTimer = nil
	end

	self.petList = {}
	self.isMaxWork = true

	UIComponent.onDestroy(self)
end

function PlotDetailManageComponent:onEnterPage()
	return
end

return PlotDetailManageComponent
