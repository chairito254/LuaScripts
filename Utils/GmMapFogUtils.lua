-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\GmMapFogUtils.lua

local TimerManager = require("Core.Timer.TimerManager")
local UIConst = require("Const.UIConst")
local MapHelper = require("GameApp.Map.MapHelper")
local SceneUtils = require("Common.Utils.SceneUtils")
local MapSmallAreaIdToIndex = require("Data.map_small_area_id_to_index")
local GmMapFogUtils = {}
local timerId, active

function GmMapFogUtils.isWholeUnlocked(player, sceneId)
	local rootSceneId = MapHelper.getRootScene(SceneUtils.getMainSceneId(sceneId))

	for unlockedSceneId, unlocked in pairs(player.mapFogWholeUnlocked) do
		if unlocked and MapHelper.getRootScene(SceneUtils.getMainSceneId(unlockedSceneId)) == rootSceneId then
			return true
		end
	end

	return false
end

function GmMapFogUtils.getFogStateData(player, sceneId, wholeUnlocked)
	local map = pg.game.map
	local desired = map.desiredCleanSmallArea and map.desiredCleanSmallArea[sceneId]
	local cleanAreas

	if desired then
		cleanAreas = {}

		for _, smallAreaId in ipairs(desired) do
			cleanAreas[smallAreaId] = true
		end
	end

	local scenes = desired and {
		sceneId
	} or MapHelper.getAllChildrenScene(sceneId)
	local states = {}

	for _, childSceneId in ipairs(scenes) do
		local indexOffset = #states

		for _, smallAreaId in ipairs(map:getBlockIds(childSceneId)) do
			local index = MapSmallAreaIdToIndex[smallAreaId]

			if index then
				local clean = wholeUnlocked or cleanAreas and cleanAreas[smallAreaId] or not cleanAreas and player:getAreaFirstInData(smallAreaId)

				states[index + indexOffset] = clean and 1 or 0
			end
		end
	end

	return states
end

function GmMapFogUtils.release()
	local state = active

	active = nil

	if not state then
		return
	end

	local ui = pg.global and pg.global.ui

	if pg.me ~= state.player or not ui or ui.map ~= state.ctrl or not ui:checkUIShow(UIConst.UI_ID_MAP) or state.ctrl.sceneId ~= state.sceneId or state.ctrl.mapFogGenerator ~= state.generator or IsNil(state.generator) or IsNil(state.fog) or not pg.game or not pg.game.map then
		return
	end

	if state.fogStateApplied then
		state.generator:SetMapMaterialInfoForFog(GmMapFogUtils.getFogStateData(state.player, state.sceneId, false))
	end

	local overlay = state.ctrl.mapAreaOverlayComponent

	if overlay and overlay == state.overlay and overlay.stateData then
		state.generator:SetAreaStateData(overlay.stateData)
	end

	if state.player.mapFogContentDisplayFlag ~= nil then
		state.fog.gameObject:SetActiveEx(state.player.mapFogContentDisplayFlag)
	end
end

function GmMapFogUtils.update()
	local player = pg.me
	local ui = pg.global and pg.global.ui
	local ctrl = ui and ui.map

	if not player or not player.mapFogWholeUnlocked or player.mapFogContentDisplayFlag ~= false or not pg.game or not pg.game.map or not ctrl or not ui:checkUIShow(UIConst.UI_ID_MAP) or not ctrl.sceneId or not GmMapFogUtils.isWholeUnlocked(player, ctrl.sceneId) then
		GmMapFogUtils.release()

		return
	end

	local content = ctrl.view and ctrl.view.mapScrollContent
	local fog = not IsNil(content) and ctrl.view.fogTransform or nil
	local generator = ctrl.mapFogGenerator

	if IsNil(fog) or IsNil(generator) then
		GmMapFogUtils.release()

		return
	end

	if not active or active.player ~= player or active.ctrl ~= ctrl or active.generator ~= generator or active.fog ~= fog or active.sceneId ~= ctrl.sceneId then
		GmMapFogUtils.release()

		active = {
			player = player,
			ctrl = ctrl,
			fog = fog,
			generator = generator,
			sceneId = ctrl.sceneId
		}
	end

	local state = active
	local reactivated = not fog.gameObject.activeSelf

	if reactivated then
		fog.gameObject:SetActiveEx(true)
	end

	local chunks = generator:GetChunkData()

	if chunks == nil or chunks.Length == 0 then
		return
	end

	if not state.fogStateApplied or reactivated or state.chunks ~= chunks or state.bitMaskComponent ~= ctrl.bitMaskComponent then
		local states = GmMapFogUtils.getFogStateData(player, ctrl.sceneId, true)

		if next(states) then
			generator:SetMapMaterialInfoForFog(states)

			state.fogStateApplied = true
		end

		state.chunks, state.bitMaskComponent = chunks, ctrl.bitMaskComponent
	end

	local overlay = ctrl.mapAreaOverlayComponent

	if overlay and overlay.enabled and not overlay.simpleMode and overlay.stateData and (state.overlay ~= overlay or state.areaStateData ~= overlay.stateData) then
		local states = {}

		for index in pairs(overlay.stateData) do
			states[index] = overlay.AreaState.Reach
		end

		generator:SetAreaStateData(states)

		state.overlay, state.areaStateData = overlay, overlay.stateData
	end
end

function GmMapFogUtils.start()
	if timerId then
		return
	end

	timerId = TimerManager.addRepeatTimer(0.05, GmMapFogUtils.update)
end

function GmMapFogUtils.dispose()
	if timerId then
		TimerManager.removeTimer(timerId)

		timerId = nil
	end

	GmMapFogUtils.release()
end

return GmMapFogUtils
