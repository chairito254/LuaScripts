-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline102.lua

local DirectHitTimeline = require("Common.Ability.Timeline.DirectHitTimeline")
local lockTarget = {
	lockTarget = "CASTER",
	target = "OWNER",
	name = "lockTarget"
}
local effect = {
	target = "OWNER",
	name = "playHitEffect"
}
local sound = {
	target = "OWNER",
	name = "playHitSound"
}
local modelShake = {
	target = "OWNER",
	name = "applyHitModelShake"
}
local ownerCamera = {
	target = "OWNER",
	name = "applyHitCameraImpulse"
}
local casterCamera = {
	target = "CASTER",
	name = "applyHitCameraImpulse"
}
local frameFreeze = {
	name = "applyHitFrameFreeze"
}
local enterMask = {
	name = "setMask",
	mask = {
		inBackswing = 0,
		canRotate = 0,
		canMove = 0,
		inHit = 1,
		inCombo = 0,
		inCast = 0
	}
}
local backswing = {
	name = "setMask",
	mask = {
		inHitBackswing = 1
	}
}
local exitMask = {
	name = "setMask",
	mask = {
		inHitBackswing = 0,
		inHit = 0
	}
}
local animations = {
	normal = {
		rootMotionScale = 0.6,
		target = "OWNER",
		animId = "Hit_L",
		name = "playHitAnimation"
	},
	carryEgg = {
		rootMotionScale = 0.6,
		target = "OWNER",
		animId = "BEgg_Hit_L",
		name = "playHitAnimation"
	},
	holdEgg = {
		rootMotionScale = 0.6,
		target = "OWNER",
		animId = "HEgg_Hit_L",
		name = "playHitAnimation"
	}
}
local DirectHitTimeline102 = {
	layer = "Base",
	length = 1
}

DirectHitTimeline102.notifyTime = 0.4

function DirectHitTimeline102:enter(action, ctx)
	DirectHitTimeline.execute(action, action.lockTarget, lockTarget, ctx)
	DirectHitTimeline.execute(action, action.playHitEffect, effect, ctx)
	DirectHitTimeline.execute(action, action.playHitSound, sound, ctx)
	DirectHitTimeline.execute(action, action.applyHitModelShake, modelShake, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, ownerCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, casterCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.playAnimation(action, ctx, animations)
	DirectHitTimeline.execute(action, action.setMask, enterMask, ctx)
end

function DirectHitTimeline102:notify(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, backswing, ctx)
end

function DirectHitTimeline102:exit(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, exitMask, ctx)
end

return DirectHitTimeline102
