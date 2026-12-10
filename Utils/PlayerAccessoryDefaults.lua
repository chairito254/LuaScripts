-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PlayerAccessoryDefaults.lua

local json = require("json")
local AvatarPresetData = require("Data.avatar_preset_data")
local AvatarPresetDetailData = require("Data.Avatar.avatar_preset_detail_data")
local AvatarPresetUtils = require("Common.Utils.AvatarPresetUtils")
local Utils = require("Common.Utils.Utils")
local Bridge = CS.FunPlus.WorldX.Avatar.PlayerAccessoryDefaults
local PlayerAccessoryDefaults = {}
local initialized = false
local presets = {}
local seen = {}

local function addPreset(presetKey, bodyType)
	if type(presetKey) ~= "number" or seen[presetKey] then
		return false
	end

	if type(bodyType) ~= "number" or bodyType <= 0 then
		return false
	end

	seen[presetKey] = true
	presets[#presets + 1] = {
		presetKey = presetKey,
		bodyType = bodyType
	}

	return true
end

local function publish()
	Bridge.Initialize(json.encode({
		presets = presets
	}))
end

local function resolveBodyType(presetKey)
	local preset = AvatarPresetData[presetKey]

	if Utils.isTable(preset) and type(preset.body) == "number" then
		return preset.body
	end

	local avatar = pg.game and pg.game.avatar
	local presetData = avatar and avatar.getAvatarPresetData and avatar:getAvatarPresetData(presetKey)
	local bodyType = presetData and presetData.body

	if type(bodyType) == "number" and bodyType > 0 then
		return bodyType
	end
end

local function getModelPresetKey(modelInfo)
	local presetKey = modelInfo:GetPresetKey()

	if type(presetKey) ~= "number" or presetKey <= 0 then
		presetKey = modelInfo.presetKey
	end

	return presetKey
end

local function ensureModelPreset(modelInfo)
	local presetKey = getModelPresetKey(modelInfo)

	if seen[presetKey] then
		return
	end

	if addPreset(presetKey, resolveBodyType(presetKey)) then
		publish()
	end
end

local function initialize()
	if initialized then
		return
	end

	for presetKey, preset in pairs(AvatarPresetData) do
		if Utils.isTable(preset) then
			addPreset(presetKey, preset.body)
		end
	end

	for presetKey in pairs(AvatarPresetDetailData) do
		if not AvatarPresetData[presetKey] then
			local _, body = AvatarPresetUtils.getIdentity(presetKey)

			addPreset(presetKey, body)
		end
	end

	publish()

	initialized = true
end

function PlayerAccessoryDefaults.bind(modelInfo, reactionKey, accessoryId)
	if not modelInfo or not reactionKey or not accessoryId or accessoryId <= 0 then
		return
	end

	initialize()
	ensureModelPreset(modelInfo)
	Bridge.Bind(modelInfo, reactionKey, accessoryId)
end

function PlayerAccessoryDefaults.export(modelInfo, reactionKey, accessoryId)
	if not modelInfo or not reactionKey or not accessoryId or accessoryId <= 0 then
		return "请先选中正在调节的饰品"
	end

	PlayerAccessoryDefaults.bind(modelInfo, reactionKey, accessoryId)

	return Bridge.Export(modelInfo, reactionKey, accessoryId)
end

return PlayerAccessoryDefaults
