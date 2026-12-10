-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline103.lua

local DirectHitTimeline = require("Common.Ability.Timeline.DirectHitTimeline")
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
local frameFreeze = {
	name = "applyHitFrameFreeze"
}
local casterCamera = {
	name = "applyHitCameraImpulse",
	target = "CASTER"
}
local lockTarget = {
	name = "lockTarget",
	target = "OWNER",
	lockTarget = "CASTER"
}
local enterMask = {
	name = "setMask",
	mask = {
		inHit = 1,
		inCombo = 0,
		inCast = 0,
		inBackswing = 0,
		canRotate = 0,
		canMove = 0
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
		name = "playHitAnimation",
		target = "OWNER",
		animId = "Hit_H",
		rootMotionScale = 0.6
	},
	carryEgg = {
		name = "playHitAnimation",
		target = "OWNER",
		animId = "BEgg_Hit_H",
		rootMotionScale = 0.6
	},
	holdEgg = {
		name = "playHitAnimation",
		target = "OWNER",
		animId = "HEgg_Hit_H",
		rootMotionScale = 0.6
	}
}
local DirectHitTimeline103 = {
	length = 1.4,
	layer = "Base"
}

DirectHitTimeline103.notifyTime = 0.76

function DirectHitTimeline103:enter(action, ctx)
	DirectHitTimeline.execute(action, action.playHitEffect, effect, ctx)
	DirectHitTimeline.execute(action, action.playHitSound, sound, ctx)
	DirectHitTimeline.execute(action, action.applyHitModelShake, modelShake, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, casterCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.execute(action, action.lockTarget, lockTarget, ctx)
	DirectHitTimeline.playAnimation(action, ctx, animations)
	DirectHitTimeline.execute(action, action.setMask, enterMask, ctx)
end

function DirectHitTimeline103:notify(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, backswing, ctx)
end

function DirectHitTimeline103:exit(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, exitMask, ctx)
end

return DirectHitTimeline103
