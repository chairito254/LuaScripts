-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\AppearanceExpiryUIService.lua

local AppearanceOwnershipUtils = require("Common.Utils.AppearanceOwnershipUtils")
local AppearanceOwnershipUIUtils = require("Utils.AppearanceOwnershipUIUtils")
local AppearanceData = require("Data.appearance_data")
local ItemData = require("Data.item_data")
local Time = require("Core.Common.Time")
local UIConst = require("Const.UIConst")
local AppearanceExpiryUIService = {}

function AppearanceExpiryUIService.markDirty(player)
	if player and player == pg.me then
		player._appearanceOwnershipDirty = true
	end
end

local function canShowNotice(player)
	local game, global = pg.game, pg.global
	local ui, scene = global and global.ui, global and global.scene

	if not game or not game.loading or not game.loading:isFinished() or not scene or not scene.isSceneReady or not ui or not ui.tips or not ui.tips:checkUIOpen() then
		return false
	end

	if player.isInCombat and player:isInCombat() then
		return false
	end

	if global.abilityMgr and global.abilityMgr.isPlayingCutScene then
		return false
	end

	local cutscene = game.cutscene and game.cutscene:getCurCutScene()

	if cutscene and cutscene:isPlaying() then
		return false
	end

	if game.dialogue and game.dialogue:isPlayingDialogueGraph() then
		return false
	end

	if game.communication and game.communication:isInNormalDialogue() then
		return false
	end

	if ui:checkUIShow(scene.curLoadingPanelId or UIConst.UI_ID_LOADING) or ui:checkUIShow(UIConst.UI_ID_LOADING_SHOW) or ui:checkUIShow(UIConst.UI_ID_NET_LOADING) then
		return false
	end

	return true
end

local function showPendingNotices(player, now)
	local pending = player.appearanceExpiredNotices

	if not pending then
		return
	end

	player._appearanceNoticesShown = player._appearanceNoticesShown or {}

	local shown = player._appearanceNoticesShown
	local ack, names, ids = {}, {}, {}

	for id, stamp in pairs(pending) do
		if stamp > 0 then
			if shown[id] == stamp then
				ack[id] = stamp
			else
				ids[#ids + 1] = id
			end
		end
	end

	if #ids > 0 and canShowNotice(player) then
		table.sort(ids)

		for _, id in ipairs(ids) do
			local config = ItemData[id] or AppearanceData[id] or {}

			names[#names + 1] = pg.getLocalizationText(config.itemName or config.name or tostring(id))
			shown[id] = pending[id]
			ack[id] = pending[id]
		end

		local message = AppearanceOwnershipUIUtils.getText("APPEARANCE_EXPIRED_DEFAULT")

		message = string.gsub(message, "{0}", function()
			return table.concat(names, pg.getGameString("INTERVAL_SYMBOL"))
		end)

		pg.global.showBubbleMessageRaw(message, 3)
	end

	if next(ack) and (not player._appearanceNoticeAckAt or now >= player._appearanceNoticeAckAt) then
		player._appearanceNoticeAckAt = now + 5

		player:serverMsg("RPC_CS_AckAppearanceExpiredNotices", ack)
	end

	for id, stamp in pairs(shown) do
		if pending[id] ~= stamp then
			shown[id] = nil
		end
	end
end

function AppearanceExpiryUIService.tick(player)
	if player ~= pg.me then
		return
	end

	local now = Time.secondCache or Time.getSecond()

	if player._appearanceExpiryPollAt and now < player._appearanceExpiryPollAt then
		return
	end

	player._appearanceExpiryPollAt = now + 1

	if player._appearanceOwnershipDirty or not player._appearanceOwnershipInitialized or player._appearanceNextExpiry and now >= player._appearanceNextExpiry then
		player._appearanceOwnershipDirty = false
		player._appearanceOwnershipInitialized = true

		local nextExpiry

		for _, unit in pairs(player.appearanceInfo or {}) do
			local expiry = AppearanceOwnershipUtils.getExpireTime(unit)

			if now < expiry and (not nextExpiry or expiry < nextExpiry) then
				nextExpiry = expiry
			end
		end

		local bag = player.petJewelryItemBag

		if bag and bag.items then
			for _, item in bag:items() do
				local startTime, expiry = item:getValidStartTime(), item:getValidEndTime()

				if now < startTime and (not nextExpiry or startTime < nextExpiry) then
					nextExpiry = startTime
				end

				if now < expiry and (not nextExpiry or expiry < nextExpiry) then
					nextExpiry = expiry
				end
			end
		end

		player._appearanceNextExpiry = nextExpiry

		facade:SendMessageCommand(AppearanceOwnershipUIUtils.CHANGED)
	end

	showPendingNotices(player, now)
end

function AppearanceExpiryUIService.repairEntity(entity)
	if not entity or not entity.customShow then
		return false
	end

	local changed = false
	local current = pg.me and pg.me.curShow and pg.me.curShow.customShow or {}

	for slotId, configId in pairs(entity.customShow) do
		if configId > 0 and not AppearanceOwnershipUtils.isOwned(pg.me, configId) then
			local replacement = current[slotId] or 0

			if replacement > 0 and not AppearanceOwnershipUtils.isOwned(pg.me, replacement) then
				replacement = 0
			end

			entity.customShow[slotId] = replacement

			if entity.customShowPreview and entity.customShowPreview[slotId] == configId then
				entity.customShowPreview[slotId] = nil
			end

			changed = true
		end
	end

	return changed
end

return AppearanceExpiryUIService
