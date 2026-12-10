-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Ability\\HitPresentationQueue.lua

local TablePool = require("Common.Container.TablePool")
local ClientAbilityConst = require("Const.ClientAbilityConst")
local ClientSwitch = require("Common.ClientSwitch")
local Utils = require("Common.Utils.Utils")
local lume = require("Core.Common.lume")
local HitPresentationQueue = {}
local P, K = ClientAbilityConst.HIT_ACTION_PRIORITY, ClientAbilityConst.HIT_ACTION_KIND
local itemTableTypes = {
	[K.BUNDLE] = 2,
	[K.HIT_SOUND] = 2,
	[K.HIT_SHAKE] = 2,
	[K.MODEL_SHAKE] = 2
}
local pending = {}
local discarded = {}
local dedupe = {
	{},
	{},
	{},
	{},
	{},
	{}
}
local tempId = 0
local cycleLimit = 1

function HitPresentationQueue.computePriority(casterEntity, targetEntity)
	if pg.pawn and casterEntity == pg.pawn then
		return P.PAWN
	end

	if casterEntity and (casterEntity.isMainPlayer or casterEntity.isMainPet) then
		return P.MAIN_SIDE
	end

	if targetEntity and (targetEntity.isMainPlayer or targetEntity.isMainPet) then
		return P.TARGET_MAIN
	end

	if Utils.isBoss(casterEntity) or Utils.isBoss(targetEntity) then
		return P.BOSS
	end

	return P.OTHER
end

function HitPresentationQueue.getFrameLimit()
	local setting = pg.game and pg.game.setting
	local quality = setting and setting.curVideoQuality
	local limit = ClientAbilityConst.HIT_ACTION_FRAME_LIMIT[quality]

	return limit or 1
end

function HitPresentationQueue.release(item)
	if not item then
		return
	end

	local tableType = itemTableTypes[item.kind] or 1
	local cleanup = item.cleanup

	item.cleanup = nil

	if cleanup then
		cleanup(item)
	end

	item.apply, item.target = nil

	TablePool.returnTable(item, tableType)
end

function HitPresentationQueue.discardEntry(entry)
	for i = 1, entry.count do
		local item = entry[i]

		entry[i] = nil

		HitPresentationQueue.release(item)
	end

	TablePool.returnTable(entry, 1)
end

function HitPresentationQueue.evict(index)
	local entry = table.remove(pending, index)

	if entry.id > 0 then
		discarded[entry.id] = true
	end

	HitPresentationQueue.discardEntry(entry)
end

function HitPresentationQueue.admit(priority, groupId)
	if discarded[groupId] then
		return false
	end

	if not ClientSwitch.EnableHitPresentationFrameLimit or cycleLimit < 0 then
		return true
	end

	local count, worstIndex, worstPriority = #pending

	for i = 1, count do
		local entry = pending[i]

		if entry.id == groupId then
			return true
		end

		if not worstPriority or worstPriority < entry.priority then
			worstIndex, worstPriority = i, entry.priority
		end
	end

	if count < cycleLimit then
		return true
	end

	if worstIndex and priority < worstPriority then
		HitPresentationQueue.evict(worstIndex)

		return true
	end

	if groupId then
		discarded[groupId] = true
	end

	return false
end

function HitPresentationQueue.precheck(hitParams, casterEntity, targetEntity)
	local groupId

	if hitParams then
		groupId = hitParams.combatContextId or 0
	end

	local priority = HitPresentationQueue.computePriority(casterEntity, targetEntity)

	if not HitPresentationQueue.admit(priority, groupId) then
		return nil
	end

	return priority
end

function HitPresentationQueue.newItem(kind, apply, targetEntity, priority, hitParams)
	if not priority then
		return nil
	end

	local item = TablePool.getTable(itemTableTypes[kind] or 1)

	item.kind, item.apply, item.target, item.priority = kind, apply, targetEntity, priority

	if hitParams then
		item.id = hitParams.combatContextId or 0
	else
		tempId = tempId - 1
		item.id = tempId
	end

	return item
end

function HitPresentationQueue.allow(subKind, key)
	if not ClientSwitch.EnableHitPresentationFrameLimit or key == nil then
		return true
	end

	local cache = dedupe[subKind]

	if cache[key] then
		return false
	end

	cache[key] = true

	return true
end

function HitPresentationQueue.applyAndRelease(item)
	local target = item.target

	if not target or not target.isDestroyed then
		item:apply()
	end

	HitPresentationQueue.release(item)
end

function HitPresentationQueue.submit(item)
	if not item then
		return
	end

	if not HitPresentationQueue.admit(item.priority, item.id) then
		HitPresentationQueue.release(item)

		return
	end

	if not ClientSwitch.EnableHitPresentationFrameLimit or cycleLimit < 0 then
		HitPresentationQueue.applyAndRelease(item)

		return
	end

	for i = 1, #pending do
		local entry = pending[i]

		if entry.id == item.id then
			local count = entry.count + 1

			entry.count, entry[count] = count, item

			return
		end
	end

	local entry = TablePool.getTable(1)

	entry.id, entry.priority, entry.count, entry[1] = item.id, item.priority, 1, item
	pending[#pending + 1] = entry
end

function HitPresentationQueue.flush()
	while #pending > 0 do
		local entry = table.remove(pending, 1)

		for i = 1, entry.count do
			local item = entry[i]

			entry[i] = nil

			HitPresentationQueue.applyAndRelease(item)
		end

		TablePool.returnTable(entry, 1)
	end

	lume.clear(discarded)

	for i = 1, #dedupe do
		lume.clear(dedupe[i])
	end

	cycleLimit = HitPresentationQueue.getFrameLimit()
end

function HitPresentationQueue.clear()
	while #pending > 0 do
		HitPresentationQueue.discardEntry(table.remove(pending, 1))
	end

	lume.clear(discarded)
end

return HitPresentationQueue
