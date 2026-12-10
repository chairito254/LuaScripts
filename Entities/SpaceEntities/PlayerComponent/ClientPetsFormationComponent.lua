-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientPetsFormationComponent.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local class = require("Core.Framework.Class")
local MessageName = require("Const.MessageName")
local IDManager = require("Core.Common.IDManager")
local lume = require("Core.Common.lume")
local Utils = require("Common.Utils.Utils")
local Time = require("Core.Common.Time")
local TimerManager = require("Core.Timer.TimerManager")
local NoticeDef = require("Common.NoticeDef")
local ClientTextUtils = require("Utils.ClientTextUtils")

local function isInFormation(formationInfo, petId)
	return lume.find(formationInfo.formation, petId) ~= nil or lume.find(formationInfo.exploreFormation, petId) ~= nil
end

local function getRawList(list)
	if list and list.getRawTable then
		return list:getRawTable()
	end

	return list or {}
end

local ClientPetsFormationComponent = class.Component("ClientPetsFormationComponent")

function ClientPetsFormationComponent:ctor()
	return
end

function ClientPetsFormationComponent:RPC_SC_OnChangePrepareFormation(index, formation)
	facade:SendMessageCommand(MessageName.MODIFY_PET_FORMATION)
end

function ClientPetsFormationComponent:on_formation_changed(oldVal, newVal, formationIndex)
	return
end

function ClientPetsFormationComponent:on_exploreFormation_changed(oldVal, newVal, formationIndex)
	facade:SendMessageCommand(MessageName.MODIFY_PET_EXPLORE_FORMATION)
end

function ClientPetsFormationComponent:on_curPetFormationIndex_changed(ov, nv)
	facade:SendMessageCommand(MessageName.FIGHT_GROUP_CHANGE)
end

function ClientPetsFormationComponent:on_quickLinkFormation_changed(oldVal, newVal)
	facade:SendMessageCommand(MessageName.MODIFY_PET_FORMATION)
end

function ClientPetsFormationComponent:RPC_SC_OnRenamePrepareFormation(index, newName)
	newName = ClientTextUtils.removeRichText(newName)

	facade:sendMsgToUI(MessageName.ON_GROUP_NAME_CHANGE, {
		index = index,
		newName = newName
	})
end

function ClientPetsFormationComponent:isInAnyFormation(petId)
	for _, formationInfo in ipairs(self.prepareFormationList) do
		if isInFormation(formationInfo, petId) then
			return true
		end
	end

	return false
end

function ClientPetsFormationComponent:getSavedPetFormation(groupId)
	local formation = self.prepareFormationList[groupId or self.curPetFormationIndex]

	return lume.clone(getRawList(formation and formation.formation))
end

function ClientPetsFormationComponent:selectSavedPetFormation(index, callback, action)
	if not self:isInQuickLinkFormation() and not self.quickLinkFormationRequest then
		self:serverMsg("RPC_CS_SelectPrepareFormation", index)

		if callback then
			callback(true)
		end

		return
	end

	if pg.me ~= self or not self.prepareFormationList[index] then
		if callback then
			callback(false)
		end

		return
	end

	local previous = self.quickLinkFormationRequest

	if previous and previous.index == index and not callback and previous.space == pg.space then
		return
	end

	if previous then
		previous.finish(false)
	end

	local space = pg.space
	local cancelOnIndexChange = previous == nil and index == self.curPetFormationIndex
	local request = {
		index = index,
		space = space,
		callbacks = {}
	}

	if callback then
		request.callbacks[1] = {
			action = action or "confirm",
			callback = callback
		}
	end

	self.quickLinkFormationRequest = request

	local timerId
	local expires = Time.realSecondCache + 10

	local function finish(ok, showError)
		TimerManager.removeTimer(timerId)

		timerId = nil

		if self.quickLinkFormationRequest ~= request then
			return
		end

		self.quickLinkFormationRequest = nil

		if pg.me == self and pg.space == space then
			facade:SendMessageCommand(MessageName.QUICK_LINK_FORMATION_REQUEST_FINISHED)
		end

		if showError and #request.callbacks > 0 then
			pg.global.showBubbleMessage(NoticeDef.ERROR_CLIENT_OPERATION)
		end

		for _, listener in ipairs(request.callbacks) do
			listener.callback(ok)
		end
	end

	request.finish = finish

	local function check()
		if pg.me ~= self or pg.space ~= space or cancelOnIndexChange and self.curPetFormationIndex ~= index then
			finish(false)

			return
		end

		local expected = self:getSavedPetFormation(index)
		local count = math.min(#expected, Utils.getCombatPetMaxNum(self.combatMode))
		local ready = self.curPetFormationIndex == index and not self:isInQuickLinkFormation() and #self.petPrepareList == count

		if ready then
			for i = 1, count do
				if self.petPrepareList[i] ~= expected[i] then
					ready = false

					break
				end
			end
		end

		if ready then
			finish(true)
		elseif Time.realSecondCache >= expires then
			finish(false, true)
		end
	end

	timerId = TimerManager.addRepeatTimer(0.05, check)

	self:serverMsg("RPC_CS_SelectPrepareFormation", index)
	check()
end

function ClientPetsFormationComponent:requestSavedPetFormation(callback, action)
	if pg.me ~= self then
		callback(false)

		return
	end

	local request = self.quickLinkFormationRequest

	if request then
		action = action or "confirm"

		for _, listener in ipairs(request.callbacks) do
			if listener.action == action then
				if action == "match" then
					listener.callback = callback
				else
					callback(false)
				end

				return
			end
		end

		request.callbacks[#request.callbacks + 1] = {
			action = action,
			callback = callback
		}

		return
	end

	if not self:isInQuickLinkFormation() then
		callback(true)

		return
	end

	self:selectSavedPetFormation(self.curPetFormationIndex, callback, action)
end

return ClientPetsFormationComponent
