-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline.lua

local skipActions = pg.component == "client" and require("Const.ClientAbilityConst").TIMELINE_FAST_FORWARD_SKIP_ACTIONS
local carryEgg = {
	name = "isPlayerInCarryEggState",
	carryEggState = 1
}
local holdEgg = {
	name = "isPlayerInCarryEggState",
	carryEggState = 2
}
local DirectHitTimeline = {}

function DirectHitTimeline.checkContext(ctx, actionName)
	if ctx.isDead then
		return false
	end

	return true
end

function DirectHitTimeline.execute(action, method, actionData, ctx)
	if skipActions and pg.component == "client" and ctx.isCutSceneFastForwarding and skipActions[actionData.name] then
		return true
	end

	if not DirectHitTimeline.checkContext(ctx, actionData.name) or not method then
		return false
	end

	local result = method(action, actionData, ctx)

	return result
end

function DirectHitTimeline.playAnimation(action, ctx, animations)
	if not DirectHitTimeline.checkContext(ctx, "playHitAnimation") then
		return
	end

	if ToBool(DirectHitTimeline.execute(action, action.isPlayerInCarryEggState, carryEgg, ctx)) then
		DirectHitTimeline.execute(action, action.playHitAnimation, animations.carryEgg, ctx)
	elseif DirectHitTimeline.checkContext(ctx, "playHitAnimation") then
		if ToBool(DirectHitTimeline.execute(action, action.isPlayerInCarryEggState, holdEgg, ctx)) then
			DirectHitTimeline.execute(action, action.playHitAnimation, animations.holdEgg, ctx)
		else
			DirectHitTimeline.execute(action, action.playHitAnimation, animations.normal, ctx)
		end
	end
end

return DirectHitTimeline
