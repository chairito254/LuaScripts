-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline105.lua

local DirectHitTimeline = require("Common.Ability.Timeline.DirectHitTimeline")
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
local frameFreeze = {
	name = "applyHitFrameFreeze"
}
local casterCamera = {
	target = "CASTER",
	name = "applyHitCameraImpulse"
}
local animation = {
	animId = "Hit_Back",
	target = "OWNER",
	name = "playHitAnimation"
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
local exitMask = {
	name = "setMask",
	mask = {
		canMove = 0,
		inHit = 0,
		inCombo = 0,
		inCast = 0,
		inBackswing = 0,
		canRotate = 0
	}
}
local DirectHitTimeline105 = {
	layer = "Base",
	length = 1.5
}

function DirectHitTimeline105:enter(action, ctx)
	DirectHitTimeline.execute(action, action.playHitEffect, effect, ctx)
	DirectHitTimeline.execute(action, action.playHitSound, sound, ctx)
	DirectHitTimeline.execute(action, action.applyHitModelShake, modelShake, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, casterCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.execute(action, action.playHitAnimation, animation, ctx)
	DirectHitTimeline.execute(action, action.setMask, enterMask, ctx)
end

function DirectHitTimeline105:exit(action, ctx)
	DirectHitTimeline.execute(action, action.setMask, exitMask, ctx)
end

return DirectHitTimeline105
