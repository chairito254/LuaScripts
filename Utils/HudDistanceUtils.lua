-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\HudDistanceUtils.lua

local HudDistanceConst = require("Const.HudDistanceConst")
local MessageName = require("Const.MessageName")
local HudDistanceUtils = {}

function HudDistanceUtils.clampOffset(value)
	return math.max(HudDistanceConst.MIN_OFFSET, math.min(HudDistanceConst.MAX_OFFSET, value))
end

function HudDistanceUtils.getOffset(group)
	local key = pg.game.setting:getSettingFinalKey(group.prefKey)

	return HudDistanceUtils.clampOffset(pg.global.prefsCacheUtils:getInt(key, 0))
end

function HudDistanceUtils.saveOffsets(values)
	for _, group in ipairs(HudDistanceConst.GROUPS) do
		local key = pg.game.setting:getSettingFinalKey(group.prefKey)

		pg.global.prefsCacheUtils:setInt(key, HudDistanceUtils.clampOffset(values[group.key]))
	end

	pg.global.prefsCacheUtils:save()
	facade:SendMessageCommand(MessageName.HUD_DISTANCE_SETTING_CHANGED)
end

function HudDistanceUtils.createBinding(widget, group)
	local transform = widget.transform

	return {
		transform = transform,
		baseX = transform.anchoredPosition.x,
		group = group
	}
end

function HudDistanceUtils.applyOffset(binding, value)
	local transform = binding.transform
	local scaler = CS.XGUI.UWidget.canvasScaler
	local parentScale = transform.parent.lossyScale.x
	local units = scaler.referenceResolution.y / HudDistanceConst.REFERENCE_HEIGHT * scaler.transform.lossyScale.x / parentScale
	local position = transform.anchoredPosition

	position.x = binding.baseX + binding.group.direction * value * units
	transform.anchoredPosition = position
end

return HudDistanceUtils
