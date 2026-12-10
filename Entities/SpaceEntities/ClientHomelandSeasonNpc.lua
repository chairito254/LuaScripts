-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\ClientHomelandSeasonNpc.lua

local Class = require("Core.Framework.Class")
local ClientPuppet = require("Entities.SpaceEntities.ClientPuppet")
local ClientUtils = require("Utils.ClientUtils")
local DialogueConst = require("Const.DialogueConst")
local InteractionConst = require("Common.Const.InteractionConst")
local QuestCommonUtils = require("Common.Utils.QuestCommonUtils")
local NoticeDef = require("Common.NoticeDef")
local Time = require("Core.Common.Time")
local TimeUtils = require("Common.Utils.TimeUtils")
local ClientConst = require("Const.ClientConst")
local HomeSeasonUtils = require("Utils.HomeSeasonUtils")
local HomeSeasonBuffData = require("Data.home_season_buff_data")
local LogSourceData = require("Data.log_source_data")
local ItemConstSourceData = require("Data.item_const_source_data")
local HomeSeasonConfigData = require("Data.home_season_config_data")
local HomeSeasonModuleData = require("Data.home_season_module_data")
local HomeSeasonPumpkinData = require("Data.home_season_pumpkin_data")
local HomeSeasonPumpkinPosData = require("Data.home_season_pumpkin_pos_data")
local InteractData = require("Data.interact_data")
local Lume = require("Core.Common.lume")
local EventConst = require("Common.Const.EventConst")
local UIConst = require("Const.UIConst")
local TimerManager = require("Core.Timer.TimerManager")
local HOME_SEASON_NPC_TYPE_CAMP_DAILY = 2
local PUMPKIN_GIFT_MODULE = HomeSeasonModuleData[207]
local PUMPKIN_STORY_FINAL_QUEST_ID = 6527022
local ClientHomelandSeasonNpc = Class.Class("ClientHomelandSeasonNpc", ClientPuppet)
local ClientHomeSeasonGiftComponent = require("Entities.SpaceEntities.HomelandComponent.ClientHomeSeasonGiftComponent")
local ClientAnimatorComponent = require("Entities.SpaceEntities.CommonComponent.ClientAnimatorComponent")

Class.AddComponents(ClientHomelandSeasonNpc, {
	ClientAnimatorComponent,
	ClientHomeSeasonGiftComponent
})

function ClientHomelandSeasonNpc:start()
	local rewardConfigValid, pointInteractionId = self:initCampRewardConfig()
	local interactionId = pointInteractionId or self:getHomeSeasonNpcInteractionId() or InteractionConst.DEFAULT_INTERACTION_PROTOTYPE_ID
	local interactConfig = InteractData[interactionId] or {}
	local interactiveDist = interactConfig.interactiveDist or 2

	self.interactionListData = {
		{
			globalId = self:getGlobalId(),
			actionPrototypeId = interactionId,
			interactionType = InteractionConst.INTERACTION_TYPE_ENT_FUNC,
			interactiveDist = interactiveDist,
			interactiveIconDist = interactConfig.interactiveIconDist,
			overrideInteractDis = interactiveDist,
			canInteractiveFunc = function()
				return self:canHomeSeasonNpcInteractive()
			end,
			interactFunc = function()
				if not rewardConfigValid then
					pg.global.showBubbleMessage(NoticeDef.ERROR_CONFIG_HAS_ERROR)
				elseif self.giftConfig then
					self:claimCampGift()
				else
					self:npcFuncInteract(InteractionConst.DEFAULT_INTERACTION_CUSTOM_ID, 1)
				end
			end
		}
	}

	ClientHomelandSeasonNpc.super.start(self)

	self.lastHomeSeasonNpcPhase = self.homeSeasonNpcPhase or 0
	self.pendingUpgradePhase = nil

	self:postComponentMethod("EVENT_InitInteractionList")

	if not self:isCampDailyRewardNpc() then
		self:refreshHomeSeasonNpcScale()
	end

	self:refreshCampSeasonUnlockVisible()
end

function ClientHomelandSeasonNpc:onEnterSpace()
	ClientHomelandSeasonNpc.super.onEnterSpace(self)
	self:refreshHomeSeasonNpcScale()
	self:refreshCampSeasonUnlockVisible()
	self:refreshCampGiftName()
end

function ClientHomelandSeasonNpc:refreshCampSeasonUnlockVisible()
	if not self:isCampDailyRewardNpc() then
		return
	end

	local visible = HomeSeasonUtils.isSeasonUnlockConditionMet(pg.me)

	self:setActive(ClientConst.MODEL_VISIBLE_KEY.HOME_SEASON_UNLOCK, visible)

	if self.eModel then
		self:refreshActive()
	end
end

function ClientHomelandSeasonNpc:isCampDailyRewardNpc()
	local npcType = tonumber(self.homeSeasonNpcType)

	if npcType == HOME_SEASON_NPC_TYPE_CAMP_DAILY then
		return true
	end

	return false
end

function ClientHomelandSeasonNpc:getHomeSeasonNpcInteractionId()
	if not self:isCampDailyRewardNpc() then
		return HomeSeasonConfigData.homeSeasonOrderNpcInterationId
	end

	return HomeSeasonConfigData.homeSeasonCampRewardNpcInterationId
end

function ClientHomelandSeasonNpc:canClaimHomeSeasonDailyCampReward()
	local player = pg.me
	local now = Time.secondCache

	if not HomeSeasonUtils.isSeasonAvailable(player, now) then
		return false
	end

	local seasonId = player.homeSeasonId
	local pointConfig = HomeSeasonPumpkinPosData[tonumber(self.staticId)]

	if pointConfig and (pointConfig.seasonId ~= seasonId or pointConfig.stageId ~= HomeSeasonUtils.getCurrentStageId(seasonId, now)) then
		return false
	end

	local dayKey = tonumber(player.homeSeasonDailyCampRewardDayKey) or 0
	local todayKey = TimeUtils.getServerDayBegin(now)

	return dayKey == 0 or dayKey ~= todayKey
end

function ClientHomelandSeasonNpc:canHomeSeasonNpcInteractive()
	local space = pg.me and pg.me.space

	if not space then
		return false
	end

	if self:isCampDailyRewardNpc() then
		local isPumpkinGiftSeason = pg.me.homeSeasonId == PUMPKIN_GIFT_MODULE.seasonId

		if isPumpkinGiftSeason and not QuestCommonUtils.questInSubmit(pg.me, PUMPKIN_STORY_FINAL_QUEST_ID) then
			return false
		end

		if self.giftConfig and not self:canCampGiftInteract() then
			return false
		end

		return HomeSeasonUtils.isSeasonUnlockConditionMet(pg.me) and space.isSelfHomeCamp and space:isSelfHomeCamp(pg.me) and self:canClaimHomeSeasonDailyCampReward()
	end

	return space:isSelfHomeland(pg.me)
end

function ClientHomelandSeasonNpc:getName()
	return self:getCampGiftNameTextId() or ClientHomelandSeasonNpc.super.getName(self)
end

function ClientHomelandSeasonNpc:getInteractionListData()
	return self.interactionListData
end

function ClientHomelandSeasonNpc:destroy()
	self:clearCampRewardObtainWatch()
	ClientHomelandSeasonNpc.super.destroy(self)
end

function ClientHomelandSeasonNpc:clearCampRewardObtainWatch()
	local timerId = self.obtainWatchTimer

	self.obtainWatchTimer = nil

	if timerId then
		self:removeTimer(timerId)
	end

	if self.obtainCloseFrame then
		TimerManager.delFrameCb(self.obtainCloseFrame)

		self.obtainCloseFrame = nil
	end

	if self.onObtainClosed then
		pg.global.eventEmitter:removeEventListener(EventConst.ON_ITEM_OBTAIN_CLOSE_PANEL, self.onObtainClosed)

		self.onObtainClosed = nil
	end
end

function ClientHomelandSeasonNpc:playCampRewardDialogue(dialogueId, npcStaticId, globalId, onFinish)
	self:clearCampRewardObtainWatch()

	local me = pg.me

	if not me then
		return
	end

	local space = me.space

	if space ~= self.space then
		return
	end

	local entity = npcStaticId and space and space:getEntityByStaticId(npcStaticId)

	pg.game.communication:startNpcDialog(dialogueId, entity and entity.id or globalId, {
		delayAfterFullScreenPanel = 1,
		src = DialogueConst.SrcType.Interaction,
		callback = onFinish
	})
end

function ClientHomelandSeasonNpc:onCampRewardObtainClosed(dialogueId, npcStaticId, globalId, onFinish)
	if self.obtainCloseFrame then
		TimerManager.delFrameCb(self.obtainCloseFrame)
	end

	self.obtainCloseFrame = TimerManager.addSpecificFrameCb(2, false, function()
		self.obtainCloseFrame = nil

		if self.destroyed then
			return
		end

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_COMMON_OBTAIN) then
			return
		end

		self:playCampRewardDialogue(dialogueId, npcStaticId, globalId, onFinish)
	end)
end

function ClientHomelandSeasonNpc:listenCampRewardObtainClose(dialogueId, npcStaticId, globalId, onFinish)
	if self.onObtainClosed then
		return
	end

	function self.onObtainClosed()
		self:onCampRewardObtainClosed(dialogueId, npcStaticId, globalId, onFinish)
	end

	pg.global.eventEmitter:addEventListener(EventConst.ON_ITEM_OBTAIN_CLOSE_PANEL, self.onObtainClosed)
end

function ClientHomelandSeasonNpc:playCampRewardDialogueAfterObtain(dialogueId, npcStaticId, globalId, onFinish)
	self:clearCampRewardObtainWatch()

	if pg.global.ui:checkUIOpen(UIConst.UI_ID_COMMON_OBTAIN) then
		self:listenCampRewardObtainClose(dialogueId, npcStaticId, globalId, onFinish)

		return
	end

	local sourceConfig = LogSourceData[ItemConstSourceData.ITEM_SOURCE_HOMESEASON_TASK_REWARD]
	local showDelay = sourceConfig and sourceConfig.showDelay or 0
	local elapsed = 0

	self.obtainWatchTimer = self:addRepeatTimer(0.1, function()
		if not self.obtainWatchTimer then
			return
		end

		if pg.global.ui:checkUIOpen(UIConst.UI_ID_COMMON_OBTAIN) then
			local timerId = self.obtainWatchTimer

			self.obtainWatchTimer = nil

			self:removeTimer(timerId)
			self:listenCampRewardObtainClose(dialogueId, npcStaticId, globalId, onFinish)

			return
		end

		elapsed = elapsed + 1

		if elapsed >= 15 + showDelay * 10 then
			self:playCampRewardDialogue(dialogueId, npcStaticId, globalId, onFinish)
		end
	end)
end

function ClientHomelandSeasonNpc:playHomeSeasonDailyCampRewardDialogue(result, npcStaticId, globalId)
	local buffId = tonumber(result and result.buffId)

	if not buffId or not pg.me then
		return
	end

	local confirmShown = false

	local function showEffectConfirm()
		if confirmShown or not pg.me then
			return
		end

		confirmShown = true

		pg.global.showConfirmMsgRaw(pg.getGameString("HINT"), pg.getGameString("HOME_SEASON_BUFF_EFFECT_CONFIRM"), function()
			if pg.me then
				pg.me:enterSelfHomeland()
			end
		end)
	end

	local buffConfig = HomeSeasonBuffData[buffId]
	local dialogueId = buffConfig and tonumber(buffConfig.dialogueId)

	if not dialogueId or dialogueId <= 0 then
		showEffectConfirm()

		return
	end

	self:playCampRewardDialogueAfterObtain(dialogueId, npcStaticId, globalId, showEffectConfirm)
end

function ClientHomelandSeasonNpc:npcFuncInteract(funcMenuId, index)
	if self:isCampDailyRewardNpc() then
		if not self:canHomeSeasonNpcInteractive() then
			return
		end

		local npcStaticId = tonumber(self.staticId)

		if not npcStaticId or npcStaticId <= 0 then
			npcStaticId = nil
		end

		local globalId = self:getGlobalId()

		pg.me:serverMsg("RPC_CS_ReceiveHomeSeasonDailyCampReward", function(result)
			self:playHomeSeasonDailyCampRewardDialogue(result, npcStaticId, globalId)
		end)

		return
	end

	local phase = self.homeSeasonNpcPhase or 0
	local npcConfig = HomeSeasonPumpkinData
	local pendingUpgradePhase = self.pendingUpgradePhase

	if pendingUpgradePhase then
		local pendingPhaseConfig = npcConfig[pendingUpgradePhase]

		self.pendingUpgradePhase = nil

		if pendingPhaseConfig and pendingPhaseConfig.upgradeDialogueId then
			pg.game.dialogue:playDialogueGraph(pendingPhaseConfig.upgradeDialogueId, nil, nil, {
				globalId = self:getGlobalId(),
				dialogueSrc = DialogueConst.SrcType.Interaction
			})

			return
		end
	end

	local pool = {}

	for currentPhase = 1, phase do
		local currentPhaseConfig = npcConfig[currentPhase]

		if currentPhaseConfig then
			local joinDialogueIds = currentPhaseConfig.joinDialogueIds or {}

			for _, dialogueId in ipairs(joinDialogueIds) do
				pool[dialogueId] = 1
			end
		end
	end

	if next(pool) == nil then
		return
	end

	local dialogueId = Lume.weightedchoice(pool)

	if not dialogueId then
		return
	end

	pg.game.dialogue:playDialogueGraph(dialogueId, nil, nil, {
		globalId = self:getGlobalId(),
		dialogueSrc = DialogueConst.SrcType.Interaction
	})
end

function ClientHomelandSeasonNpc:getHomeSeasonModelScale()
	if self:isCampDailyRewardNpc() then
		local staticId = tonumber(self.staticId)
		local posConfig = staticId and HomeSeasonPumpkinPosData[staticId]

		if posConfig then
			local scale = tonumber(posConfig.scale)

			if not scale then
				return nil
			end

			return {
				scale,
				scale,
				scale
			}
		end

		return nil
	end

	local phase = tonumber(self.homeSeasonNpcPhase) or 0

	if phase <= 0 then
		return nil
	end

	local phaseConfig = HomeSeasonPumpkinData[phase]

	return phaseConfig and phaseConfig.modelScaleRange
end

function ClientHomelandSeasonNpc:refreshHomeSeasonNpcScale()
	if not self.eModel then
		return
	end

	local scale = self:getHomeSeasonModelScale()
	local uniformScale = 1

	if scale then
		uniformScale = scale[2] or 1

		if self.setModelScale then
			self:setModelScale(ClientConst.MODEL_SCALE_KEY.HOME_SEASON, uniformScale)
		end
	end

	if self.refreshTopLogoHeight then
		self:refreshTopLogoHeight()
	end
end

function ClientHomelandSeasonNpc:onEModelCreateEffect()
	ClientHomelandSeasonNpc.super.onEModelCreateEffect(self)
	self:refreshHomeSeasonNpcScale()
	self:refreshCampSeasonUnlockVisible()
end

function ClientHomelandSeasonNpc:onModelRefreshed()
	ClientHomelandSeasonNpc.super.onModelRefreshed(self)
	self:refreshCampGiftModel()
	self:refreshHomeSeasonNpcScale()
end

function ClientHomelandSeasonNpc:onSkeletonUnloaded()
	self:clearCampGiftModel()
	ClientHomelandSeasonNpc.super.onSkeletonUnloaded(self)
end

function ClientHomelandSeasonNpc:on_homeSeasonNpcPhase_changed(ov, nv)
	local oldPhase = self.lastHomeSeasonNpcPhase or ov or 0
	local newPhase = nv or self.homeSeasonNpcPhase or 0

	self.lastHomeSeasonNpcPhase = newPhase

	self:refreshHomeSeasonNpcScale()

	if self:isCampDailyRewardNpc() then
		return
	end

	if oldPhase < newPhase and pg.me.space:isSelfHomeland(pg.me) then
		self.pendingUpgradePhase = newPhase
	end
end

function ClientHomelandSeasonNpc:getTopLogoFollowStrategy()
	return ClientUtils.getEntityTopLogoFollowStrategy(self)
end

function ClientHomelandSeasonNpc:getTopLogoHeight(strategy, entry)
	local height = ClientUtils.getEntityTopLogoHeight(self, strategy, entry)
	local scale = self:getHomeSeasonModelScale()
	local scaleY = scale and scale[2]

	if not height or not scaleY then
		return height
	end

	local offset = 2

	return height + scaleY * offset
end

return ClientHomelandSeasonNpc
