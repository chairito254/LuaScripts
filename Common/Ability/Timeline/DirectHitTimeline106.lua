-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline106.lua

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
	target = "OWNER",
	lockTarget = "CASTER",
	name = "lockTarget"
}
local enterMask = {
	name = "setMask",
	mask = {
		canRotate = 0,
		canMove = 0,
		inHit = 1,
		inCombo = 0,
		inCast = 0,
		inBackswing = 0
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
		canRotate = 0,
		canMove = 0,
		inHitBackswing = 0,
		inHit = 0,
		inCombo = 0,
		inCast = 0,
		inBackswing = 0
	}
}
local animations = {
	normal = {
		target = "OWNER",
		animId = "Hit_Stand",
		name = "playHitAnimation"
	},
	carryEgg = {
		target = "OWNER",
		animId = "BEgg_Hit_Stand",
		name = "playHitAnimation"
	},
	holdEgg = {
		target = "OWNER",
		animId = "HEgg_Hit_Stand",
		name = "playHitAnimation"
	}
}
local DirectHitTimeline106 = {
	layer = "Base",
	length = 1.5
}

DirectHitTimeline106.notifyTime = 0.8

function DirectHitTimeline106:enter(action, ctx)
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

function DirectHitTimeline106:notify(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, backswing, ctx)
end

function DirectHitTimeline106:exit(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, exitMask, ctx)
end

return DirectHitTimeline106
