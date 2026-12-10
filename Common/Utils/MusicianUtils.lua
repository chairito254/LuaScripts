-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Utils\\MusicianUtils.lua

local MusicianConst = require("Common.Const.MusicianConst")
local MusicianUtils = {}
local DEFAULT_PLACE_DISTANCE = 1.5

function MusicianUtils.getPlacementDistance(config)
	local centrePoint = config.centrePoint

	if centrePoint and centrePoint[1] == 2 then
		return centrePoint[2] or DEFAULT_PLACE_DISTANCE
	end

	if centrePoint then
		return 0
	end

	return DEFAULT_PLACE_DISTANCE
end

function MusicianUtils.isFiniteNumber(value)
	return value == value and value ~= math.huge and value ~= -math.huge
end

function MusicianUtils.isValidPos3(pos3)
	if #pos3 < 3 then
		return false
	end

	return MusicianUtils.isFiniteNumber(pos3[1]) and MusicianUtils.isFiniteNumber(pos3[2]) and MusicianUtils.isFiniteNumber(pos3[3])
end

function MusicianUtils.getRotationValue(rotation, key, index)
	if rotation[key] ~= nil then
		return tonumber(rotation[key]) or 0
	end

	return tonumber(rotation[index]) or 0
end

function MusicianUtils.isValidRealtimeNote(noteInfo)
	local note = noteInfo.note or noteInfo.pitch or noteInfo.noteName or noteInfo.code

	if not note then
		return false
	end

	if noteInfo.velocity ~= nil and not MusicianUtils.isFiniteNumber(noteInfo.velocity) then
		return false
	end

	if noteInfo.timestamp ~= nil and not MusicianUtils.isFiniteNumber(noteInfo.timestamp) then
		return false
	end

	if noteInfo.time ~= nil and not MusicianUtils.isFiniteNumber(noteInfo.time) then
		return false
	end

	return true
end

function MusicianUtils.isValidRealtimeBatch(noteList)
	if #noteList == 0 or #noteList > MusicianConst.MAX_REALTIME_NOTE_BATCH then
		return false
	end

	for _, noteInfo in ipairs(noteList) do
		if not MusicianUtils.isValidRealtimeNote(noteInfo) then
			return false
		end
	end

	return true
end

function MusicianUtils.isValidMusicId(musicId)
	local numericId = tonumber(musicId)

	if numericId then
		return numericId > 0
	end

	return musicId ~= "" and #musicId <= MusicianConst.MAX_MUSIC_ID_LENGTH
end

function MusicianUtils.isValidMusicPath(musicPath)
	return musicPath ~= "" and #musicPath <= MusicianConst.MAX_MUSIC_PATH_LENGTH
end

return MusicianUtils
