-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline109.lua

local DirectHitTimeline = require("Common.Ability.Timeline.DirectHitTimeline")
local lockTarget = {
	name = "lockTarget",
	target = "OWNER",
	lockTarget = "CASTER"
}
local effect = {
	name = "playHitEffect",
	target = "OWNER"
}
local sound = {
	name = "playHitSound",
	target = "OWNER"
}
local modelShake = {
	name = "applyHitModelShake",
	target = "OWNER"
}
local ownerCamera = {
	name = "applyHitCameraImpulse",
	target = "OWNER"
}
local casterCamera = {
	name = "applyHitCameraImpulse",
	target = "CASTER"
}
local frameFreeze = {
	name = "applyHitFrameFreeze"
}
local impulseDirection = {
	name = "getHitImpulseDir"
}
local movement = {
	collisionTestDistance = 0,
	isLocalDir = false,
	duration = 0.5,
	name = "moveByDirection",
	needForceOnGround = false
}
local enterMask = {
	name = "setMask",
	mask = {
		canMove = 0,
		inHit = 1,
		inCombo = 0,
		inCast = 0,
		inBackswing = 0,
		canRotate = 0
	}
}
local backswing = {
	name = "setMask",
	mask = {
		inHitBackswing = 1,
		inHit = 0
	}
}
local exitMask = {
	name = "setMask",
	mask = {
		inHitBackswing = 0,
		inHit = 0
	}
}
local DirectHitTimeline109 = {
	length = 1,
	layer = "Base",
	notifyTime = 0.5
}

function DirectHitTimeline109.moveByDirection(action, actionData, ctx)
	if not action.moveByDirection then
		return false
	end

	local velocity = action:getHitImpulseDir(impulseDirection, ctx) * 2.5
	local result = action:moveByDirection(actionData, ctx, velocity)

	return result
end

function DirectHitTimeline109:enter(action, ctx)
	DirectHitTimeline.execute(action, action.lockTarget, lockTarget, ctx)
	DirectHitTimeline.execute(action, action.playHitEffect, effect, ctx)
	DirectHitTimeline.execute(action, action.playHitSound, sound, ctx)
	DirectHitTimeline.execute(action, action.applyHitModelShake, modelShake, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, ownerCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, casterCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.execute(action, DirectHitTimeline109.moveByDirection, movement, ctx)
	DirectHitTimeline.execute(action, action.setMask, enterMask, ctx)
end

function DirectHitTimeline109:notify(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, backswing, ctx)
end

function DirectHitTimeline109:exit(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, exitMask, ctx)
end

function DirectHitTimeline109:cleanup(action, ctx)
	local params = ctx.directHitParams
	local target = params.moveByDirectionTarget

	params.moveByDirectionTarget = nil

	if target then
		target:stopMoveByDirection()
	end
end

return DirectHitTimeline109
