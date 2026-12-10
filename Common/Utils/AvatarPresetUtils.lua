-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\AvatarPresetUtils.lua

local AvatarPresetData = require("Data.avatar_preset_data")
local AvatarPresetUtils = {}
local TEMPLATE_BY_BODY = {
	[21] = 4,
	[11] = 3
}

function AvatarPresetUtils.getIdentity(presetKey)
	if type(presetKey) ~= "number" or presetKey ~= math.floor(presetKey) or presetKey <= 0 or presetKey > 2147483647 then
		return nil
	end

	local preset = AvatarPresetData[presetKey]

	if preset then
		return preset.templateId or TEMPLATE_BY_BODY[preset.body], preset.body
	end

	local body = math.floor(presetKey / 10000)
	local templateId = TEMPLATE_BY_BODY[body]

	if templateId then
		return templateId, body
	end
end

function AvatarPresetUtils.isIdentityValid(presetKey, templateId, body)
	local presetTemplateId, presetBody = AvatarPresetUtils.getIdentity(presetKey)

	return presetTemplateId ~= nil and presetTemplateId == templateId and presetBody == body
end

function AvatarPresetUtils.getDefaultAppearanceIds(presetKey, body)
	local preset = AvatarPresetData[presetKey]

	if preset and preset.body == body and preset.createIds then
		return preset.createIds
	end

	local selectedKey, selected

	for key, data in pairs(AvatarPresetData) do
		if type(key) == "number" and data.body == body and data.createIds and (not selectedKey or key < selectedKey) then
			selectedKey, selected = key, data.createIds
		end
	end

	return selected or {}
end

return AvatarPresetUtils
