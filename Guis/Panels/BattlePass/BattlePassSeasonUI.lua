-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\BattlePass\\BattlePassSeasonUI.lua

local ActivityConst = require("Common.Const.ActivityConst")
local ActivityUtils = require("Common.Utils.ActivityUtils")
local BattlePassData = require("Data.event_battlepass_data")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local logger = require("Core.Log.LoggerManager").getLogger("BattlePassSeasonUI")
local BattlePassSeasonUI = {}
local battlePassSeasonLoads = setmetatable({}, {
	__mode = "k"
})

function BattlePassSeasonUI.getSeasonPhase()
	local activityData = ActivityUtils.getActivityData(pg.me, ActivityConst.EventType.BattlePass)

	return activityData and activityData.activityBase and tonumber(activityData.activityBase.activityPhase)
end

function BattlePassSeasonUI.getSeasonContainers(rootTransform)
	local containers = {}
	local objectReference = rootTransform:GetComponent("ObjectReference")

	if NotNil(objectReference) then
		for phase in pairs(BattlePassData) do
			local container = objectReference:GetRefValue("battlePass" .. phase)

			if IsNil(container) then
				container = objectReference:GetRefValue("battlePass_" .. phase)
			end

			if NotNil(container) then
				containers[phase] = container
			end
		end
	end

	return containers
end

function BattlePassSeasonUI.getSeasonTransform(rootTransform, phase)
	if IsNil(rootTransform) then
		return nil
	end

	local containers = BattlePassSeasonUI.getSeasonContainers(rootTransform)

	if next(containers) == nil then
		return rootTransform
	end

	phase = tonumber(phase) or BattlePassSeasonUI.getSeasonPhase()

	local selected = containers[phase]

	if NotNil(selected) and selected:CheckURLLoaded() then
		return selected.content.transform
	end
end

function BattlePassSeasonUI.loadSeasonTransform(rootTransform, phase, onReady)
	if IsNil(rootTransform) then
		onReady(nil)

		return
	end

	local containers = BattlePassSeasonUI.getSeasonContainers(rootTransform)

	if next(containers) == nil then
		onReady(rootTransform)

		return
	end

	phase = tonumber(phase) or BattlePassSeasonUI.getSeasonPhase()

	for containerPhase, container in pairs(containers) do
		container.gameObject:SetActiveEx(phase == containerPhase)
	end

	local selected = containers[phase]

	if IsNil(selected) then
		logger:error("Battle pass season container not found, phase:%s", tostring(phase))
		onReady(nil)

		return
	end

	local pending = battlePassSeasonLoads[selected]

	if pending then
		pending.onReady = onReady

		return
	end

	if selected:CheckURLLoaded() then
		onReady(selected.content.transform)

		return
	end

	pending = {
		onReady = onReady
	}
	battlePassSeasonLoads[selected] = pending

	UIContainerAsyncUtils.load(selected, nil, function()
		return battlePassSeasonLoads[selected] == pending
	end, function(content)
		battlePassSeasonLoads[selected] = nil

		pending.onReady(content.transform)
	end, function()
		battlePassSeasonLoads[selected] = nil

		logger:error("Battle pass season content load failed, phase:%s", tostring(phase))
		pending.onReady(nil)
	end)
end

function BattlePassSeasonUI.prepareViewContent(ctrl, mediator, complete)
	local phase = BattlePassSeasonUI.getSeasonPhase()

	BattlePassSeasonUI.loadSeasonTransform(mediator.transform, phase, function(transform)
		if ctrl:checkUIClosing() then
			complete(false)

			return
		end

		if phase ~= BattlePassSeasonUI.getSeasonPhase() then
			BattlePassSeasonUI.prepareViewContent(ctrl, mediator, complete)
		else
			complete(NotNil(transform))
		end
	end)
end

return BattlePassSeasonUI
