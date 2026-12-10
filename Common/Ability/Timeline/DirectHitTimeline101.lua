-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Timeline\\DirectHitTimeline101.lua

local DirectHitTimeline = require("Common.Ability.Timeline.DirectHitTimeline")
local effect = {
	name = "playHitEffect",
	target = "OWNER"
}
local sound = {
	name = "playHitSound",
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
local partAnimation = {
	name = "playHitPartAnimation",
	target = "OWNER"
}
local animations = {
	normal = {
		animId = "Hit_Shake",
		name = "playHitAnimation",
		target = "OWNER"
	},
	carryEgg = {
		animId = "BEgg_Hit_Shake",
		name = "playHitAnimation",
		target = "OWNER"
	},
	holdEgg = {
		animId = "HEgg_Hit_Shake",
		name = "playHitAnimation",
		target = "OWNER"
	}
}
local DirectHitTimeline101 = {
	length = 1,
	layer = "Additive"
}

function DirectHitTimeline101:enter(action, ctx)
	DirectHitTimeline.execute(action, action.playHitEffect, effect, ctx)
	DirectHitTimeline.execute(action, action.playHitSound, sound, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, ownerCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitCameraImpulse, casterCamera, ctx)
	DirectHitTimeline.execute(action, action.applyHitFrameFreeze, frameFreeze, ctx)
	DirectHitTimeline.playAnimation(action, ctx, animations)
	DirectHitTimeline.execute(action, action.playHitPartAnimation, partAnimation, ctx)
end

return DirectHitTimeline101
