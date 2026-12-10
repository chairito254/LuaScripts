-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\HomelandComponent\\ClientHomeSeasonGiftComponent.lua

local Class = require("Core.Framework.Class")
local NoticeDef = require("Common.NoticeDef")
local PlayableConst = require("Common.Const.PlayableConst")
local Utils = require("Common.Utils.Utils")
local HomeSeasonPumpkinPosData = require("Data.home_season_pumpkin_pos_data")
local HomeSeasonBuffData = require("Data.home_season_buff_data")
local HomeSeasonBuffTextData = require("Data.home_season_buff_text_data")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local EventConst = require("Const.EventConst")
local InteractData = require("Data.interact_data")
local EffectData = require("Data.effect_data")
local Const = require("Common.Const.Const")
local ClientHomeSeasonGiftComponent = Class.Component("ClientHomeSeasonGiftComponent")

function ClientHomeSeasonGiftComponent:start()
	if not self.giftConfig then
		return
	end

	self:refreshCampGiftModel()
end

function ClientHomeSeasonGiftComponent:refreshCampGiftName()
	local nameTextId = self:getCampGiftNameTextId()

	if self.giftNameTextId == nameTextId then
		return
	end

	self.giftNameTextId = nameTextId

	self.eventEmitter:emit(EventConst.NPC_SPECIAL_STATE_UPDATE)
	self:refreshInteractTrigger()
end

function ClientHomeSeasonGiftComponent:destroy()
	if not self.giftConfig then
		return
	end

	self:clearCampGiftModel()
	self:clearCampGiftClaim()
end

function ClientHomeSeasonGiftComponent:needCreateAnimatorComponent()
	local config = HomeSeasonPumpkinPosData[tonumber(self.staticId)]

	return self:isCampDailyRewardNpc() and config ~= nil and config.campRewardType == Const.HOME_SEASON_CAMP_REWARD_TYPE.AFTER_ANIMATION
end

function ClientHomeSeasonGiftComponent:initCampRewardConfig()
	if not self:isCampDailyRewardNpc() then
		return true
	end

	local config = HomeSeasonPumpkinPosData[tonumber(self.staticId)]

	if not config then
		return true
	end

	local rewardType = config.campRewardType

	if rewardType == nil then
		rewardType = Const.HOME_SEASON_CAMP_REWARD_TYPE.DIRECT
	end

	if rewardType ~= Const.HOME_SEASON_CAMP_REWARD_TYPE.DIRECT and rewardType ~= Const.HOME_SEASON_CAMP_REWARD_TYPE.AFTER_ANIMATION then
		return false
	end

	local interactionId = config.interactionId

	if interactionId == 0 then
		interactionId = nil
	end

	if interactionId == nil and rewardType == Const.HOME_SEASON_CAMP_REWARD_TYPE.AFTER_ANIMATION then
		interactionId = self:getHomeSeasonNpcInteractionId()
	end

	if interactionId ~= nil and (type(interactionId) ~= "number" or not InteractData[interactionId]) then
		return false
	end

	if rewardType == Const.HOME_SEASON_CAMP_REWARD_TYPE.DIRECT then
		return true, interactionId
	end

	if not interactionId or ToBool(self:getConfigData().animController) then
		return false
	end

	local openEffect = config.openEffect

	if openEffect ~= nil and (type(openEffect) ~= "string" or openEffect ~= "" and not EffectData[openEffect]) then
		return false
	end

	self.giftConfig = config

	return self:initCampGiftNameConfig(), interactionId
end

function ClientHomeSeasonGiftComponent:initCampGiftNameConfig()
	local config = self.giftConfig
	local nameIds, nameSet = {}, {}

	for _, buff in pairs(HomeSeasonBuffData) do
		if buff.seasonId == config.seasonId then
			if not Utils.isTable(buff.stageId) then
				return false
			end

			for _, stageId in ipairs(buff.stageId) do
				if stageId == config.stageId then
					if not Utils.isTable(buff.nameDesc) then
						return false
					end

					for _, nameId in ipairs(buff.nameDesc) do
						local nameConfig = HomeSeasonBuffTextData[nameId]

						if not nameConfig or not nameConfig.nameDesc or nameConfig.nameDesc <= 0 then
							return false
						end

						if not nameSet[nameId] then
							nameSet[nameId] = true
							nameIds[#nameIds + 1] = nameId
						end
					end

					break
				end
			end
		end
	end

	if #nameIds == 0 then
		return false
	end

	table.sort(nameIds)

	for index, nameId in ipairs(nameIds) do
		nameIds[index] = HomeSeasonBuffTextData[nameId].nameDesc
	end

	local pointIndex = 0
	local staticId = tonumber(self.staticId)

	for pointId, point in pairs(HomeSeasonPumpkinPosData) do
		if pointId < staticId and point.sceneId == config.sceneId and point.seasonId == config.seasonId and point.stageId == config.stageId and point.campRewardType == Const.HOME_SEASON_CAMP_REWARD_TYPE.AFTER_ANIMATION then
			pointIndex = pointIndex + 1
		end
	end

	self.giftNameTextIds = nameIds
	self.giftNamePointIndex = pointIndex
	self.giftNameDayKey = nil

	return true
end

function ClientHomeSeasonGiftComponent:getCampGiftNameTextId()
	if not self.giftNameTextIds or not self.space then
		return
	end

	local dayKey = TimeUtils.getServerDayBegin(Time.secondCache)
	local lineId = self.space.lineId

	if self.giftNameDayKey ~= dayKey or self.giftNameLineId ~= lineId then
		local randomConfig = Const.HOME_SEASON_GIFT_RANDOM
		local seedRange = randomConfig.MODULUS - 1
		local dayIndex = math.floor(dayKey / Const.SECONDS_ONE_DAY)
		local seed = (lineId % seedRange + dayIndex % seedRange) % seedRange + 1

		for _ = 1, randomConfig.WARMUP_STEPS do
			seed = seed * randomConfig.MULTIPLIER % randomConfig.MODULUS
		end

		local names = {}

		for index, nameTextId in ipairs(self.giftNameTextIds) do
			names[index] = nameTextId
		end

		for index = #names, 2, -1 do
			seed = seed * randomConfig.MULTIPLIER % randomConfig.MODULUS

			local randomIndex = seed % index + 1

			names[index], names[randomIndex] = names[randomIndex], names[index]
		end

		self.giftShuffledNameTextIds = names
		self.giftNameDayKey = dayKey
		self.giftNameLineId = lineId
	end

	local index = self.giftNamePointIndex % #self.giftShuffledNameTextIds + 1

	return self.giftShuffledNameTextIds[index]
end

function ClientHomeSeasonGiftComponent:refreshCampGiftModel()
	if not self.giftConfig or self.destroyed then
		return
	end

	local modelView = self.eModel and self.eModel.modelView

	if not NotNil(modelView) or not modelView.firstLoaded then
		return
	end

	local modelRoot = modelView.skeletonView.skeletonRoot

	if not NotNil(modelRoot) or not modelRoot.gameObject.activeInHierarchy or modelRoot == self.giftModelRoot then
		return
	end

	self:clearCampGiftModel()

	local clipAnimation = modelView.modelRoot:GetComponentInChildren(typeof(CS.Animancer.NamedAnimancerComponent))
	local animations = NotNil(clipAnimation) and clipAnimation.Animations or nil
	local clip = animations and animations.Length > 0 and animations[0] or nil

	if not NotNil(clip) or string.isNilOrEmpty(clip.name) or not (clip.length > 0) or not (clip.length < math.huge) or clip.isLooping then
		pg.global.showBubbleMessage(NoticeDef.ERROR_CONFIG_HAS_ERROR)

		return
	end

	self.giftModelRoot = modelRoot
	self.giftOpenAnimName = clip.name
end

function ClientHomeSeasonGiftComponent:clearCampGiftModel()
	if self.giftOpenEffectId then
		self:stopEffectById(self.giftOpenEffectId)

		self.giftOpenEffectId = nil
	end

	self.giftModelRoot = nil
	self.giftOpenAnimName = nil

	if self.giftInteractTimer then
		self:clearCampGiftClaim()
	end
end

function ClientHomeSeasonGiftComponent:canCampGiftInteract()
	if pg.me.homeSeasonPendingGift or not NotNil(self.giftModelRoot) or not self.giftModelRoot.gameObject.activeInHierarchy then
		return false
	end

	return true
end

function ClientHomeSeasonGiftComponent:clearCampGiftClaim()
	if self.giftInteractTimer then
		self:removeTimer(self.giftInteractTimer)

		self.giftInteractTimer = nil
	end

	local player = self.giftClaimPlayer

	if player and player.homeSeasonPendingGift == self then
		player.homeSeasonPendingGift = nil
	end

	self.giftClaimPlayer = nil

	local actor, state = self.giftActor, self.giftActorState

	self.giftActor, self.giftActorState = nil

	if actor and not actor.destroyed and NotNil(state) and state.IsPlaying then
		actor:stopAnimation(self.giftActorAnimation)
	end

	self.giftActorAnimation = nil
end

function ClientHomeSeasonGiftComponent:canContinueCampGiftClaim()
	local player = self.giftClaimPlayer

	return not self.destroyed and player and pg.me == player and player.homeSeasonPendingGift == self and player.space == self.space and self.space:isSelfHomeCamp(player) and NotNil(self.giftModelRoot) and self.giftModelRoot.gameObject.activeInHierarchy and (not self.giftActor or pg.pawn == self.giftActor and not self.giftActor.destroyed)
end

function ClientHomeSeasonGiftComponent:claimCampGift()
	if not self:canHomeSeasonNpcInteractive() then
		return
	end

	local player = pg.me

	self.giftClaimPlayer = player
	player.homeSeasonPendingGift = self

	self:requestCampGiftReward(player)
end

function ClientHomeSeasonGiftComponent:playCampGift()
	if not self:canContinueCampGiftClaim() then
		self:clearCampGiftClaim()

		return
	end

	local interactConfig = InteractData[self.interactionListData[1].actionPrototypeId]

	if not ToBool(interactConfig.startAnim) then
		self:openCampGift()

		return
	end

	local actor = pg.pawn

	if not actor or not actor:checkCanPlayInteractAnim(interactConfig.isAnimConflictByCancel, true) then
		self:clearCampGiftClaim()

		return
	end

	local state = actor:playAnimation(interactConfig.startAnim, true)

	if not NotNil(state) then
		self:openCampGift()

		return
	end

	self.giftActor, self.giftActorState = actor, state
	self.giftActorAnimation = interactConfig.startAnim

	local actionTime

	if pg.game.controller:isInControlMainPlayer() then
		actionTime = interactConfig.actionTime or 0
	else
		actionTime = interactConfig.actionTimeByPet or 0
	end

	if type(actionTime) ~= "number" or not (actionTime >= 0) or not (actionTime < math.huge) then
		self:clearCampGiftClaim()
		pg.global.showBubbleMessage(NoticeDef.ERROR_CONFIG_HAS_ERROR)

		return
	end

	if actionTime == 0 then
		self:openCampGift()

		return
	end

	self.giftInteractTimer = self:addTimer(actionTime, function()
		self.giftInteractTimer = nil

		self:openCampGift()
	end)

	state:AddEndCallback(function(reason)
		if self.giftActorState == state and self.giftInteractTimer and reason ~= PlayableConst.END_REASON.PLAYBACK then
			self:clearCampGiftClaim()
		end
	end)
end

function ClientHomeSeasonGiftComponent:openCampGift()
	if not self:canContinueCampGiftClaim() then
		self:clearCampGiftClaim()

		return
	end

	local state = self:playAnimancerAnim(self.giftOpenAnimName, 0, true)

	if not state or not (state.Length > 0) or not (state.Length < math.huge) or state.IsLooping then
		self:stopAnimancerAnim(true)
		self:clearCampGiftClaim()
		pg.global.showBubbleMessage(NoticeDef.ERROR_CONFIG_HAS_ERROR)

		return
	end

	if self.giftOpenEffectId then
		self:stopEffectById(self.giftOpenEffectId)

		self.giftOpenEffectId = nil
	end

	local openEffect = self.giftConfig.openEffect

	if openEffect and openEffect ~= "" then
		self.giftOpenEffectId = self:playEffectOn(openEffect, nil, self.giftModelRoot)
	end

	self:clearCampGiftClaim()
end

function ClientHomeSeasonGiftComponent:requestCampGiftReward(player)
	local function onResult(result)
		if player.homeSeasonPendingGift ~= self then
			return
		end

		if self.destroyed or pg.me ~= player or player.space ~= self.space then
			self:clearCampGiftClaim()

			return
		end

		if not Utils.isTable(result) or not tonumber(result.buffId) then
			self:clearCampGiftClaim()
			pg.global.showBubbleMessage(NoticeDef.GET_REWARD_FAIL)

			return
		end

		self:playCampGift()
		self:playHomeSeasonDailyCampRewardDialogue(result, tonumber(self.staticId), self:getGlobalId())
	end

	if not player:serverMsg("RPC_CS_ReceiveHomeSeasonDailyCampReward", onResult) then
		onResult()
	end
end

return ClientHomeSeasonGiftComponent
