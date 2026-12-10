-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\RobEggSeasonHistoryData.lua

local HistoryUtils = require("Common.Utils.RobEggSeasonHistoryUtils")
local GlobalData = require("Core.Client.GlobalData")
local RobEggSeasonHistoryData = {}
local RETRY_COOLDOWN = 30
local CACHE_DIRECTORY = "rob_egg_season_history/v1"
local initialized, ownerUid, ownerArea, ownerPlayer, ownerCacheScope, liveSnapshot, unavailableSnapshot = false
local requestGeneration = 0
local seasonRequests, requestQueue = {}, {}
local activeRequest, pumping, pumpRequests

local function problem(code, field)
	return {
		code = code,
		field = field
	}
end

local function currentOwner()
	local player = pg and pg.me

	return player and player.uid, player and player.serverArea, player
end

local function escapePathPart(value)
	return (value:gsub("[^%w_-]", function(byte)
		return string.format("~%02X", byte:byte())
	end))
end

local function getCacheScope(uid, area)
	local environment = rawget(_G, "ClientConfigEnvType")
	local clusterId = tonumber(GlobalData.ServerId)

	if environment ~= 0 and environment ~= 1 and environment ~= 2 or not clusterId or clusterId <= 0 or clusterId % 1 ~= 0 or type(uid) ~= "string" or not uid:match("^[%w_-]+$") or not tostring(area or ""):match("^%d+$") then
		return
	end

	local scope = string.format("%s/%d/%d", CACHE_DIRECTORY, environment, clusterId)
	local group = rawget(_G, "ClientConfigServerGroup")
	local reviewGroup = rawget(_G, "ClientConfigReviewServerGroup")

	if rawget(_G, "ClientConfigLuaReview") == true and type(reviewGroup) == "string" and reviewGroup ~= "" then
		group = reviewGroup
	end

	if type(group) == "string" and group ~= "" then
		scope = scope .. "/group_" .. escapePathPart(group)
	end

	local forcedGate = rawget(_G, "ClientConfigMsGate")

	if type(forcedGate) == "string" and forcedGate ~= "" then
		scope = scope .. "/gate_" .. escapePathPart(forcedGate)
	end

	return string.format("%s/%s/%s", scope, tostring(area), uid)
end

local function cancelPendingRequests()
	requestGeneration = requestGeneration + 1
	requestQueue, activeRequest = {}

	for season, request in pairs(seasonRequests) do
		if request.state == "queued" or request.state == "pending" then
			seasonRequests[season] = nil
		end
	end
end

local function snapshot(state, bySeasonId)
	return {
		state = state,
		ownerUid = ownerUid,
		ownerArea = ownerArea,
		bySeasonId = bySeasonId or {}
	}
end

local function syncOwner()
	local uid, area, player = currentOwner()
	local cacheScope = getCacheScope(uid, area)

	if not initialized or uid ~= ownerUid or area ~= ownerArea or player ~= ownerPlayer or cacheScope ~= ownerCacheScope then
		initialized, ownerUid, ownerArea, ownerPlayer = true, uid, area, player
		ownerCacheScope = cacheScope

		cancelPendingRequests()

		seasonRequests = {}
		liveSnapshot = nil
		unavailableSnapshot = snapshot("unavailable")
	end

	return type(uid) == "string" and uid ~= ""
end

local function notifyChanged()
	local currentFacade = rawget(_G, "facade")

	if currentFacade and currentFacade.SendMessageCommand then
		local MessageName = require("Const.MessageName")

		if MessageName.GRAB_EGG_SEASON_HISTORY_CHANGED then
			currentFacade:SendMessageCommand(MessageName.GRAB_EGG_SEASON_HISTORY_CHANGED)
		end
	end
end

local function publishRecords(newRecords)
	local records = {}

	for season, record in pairs(liveSnapshot and liveSnapshot.bySeasonId or {}) do
		records[season] = record
	end

	for season, record in pairs(newRecords) do
		records[season] = record
	end

	liveSnapshot = snapshot("ready", records)

	notifyChanged()
end

local function denseLength(rows)
	local count, maximum = 0, 0

	for key in pairs(rows) do
		if type(key) ~= "number" or key < 1 or key >= math.huge or key ~= math.floor(key) then
			return
		end

		count, maximum = count + 1, math.max(maximum, key)
	end

	if count == maximum then
		return count
	end
end

function RobEggSeasonHistoryData.getSnapshot()
	if not syncOwner() then
		return unavailableSnapshot
	end

	if liveSnapshot then
		return liveSnapshot
	end

	return unavailableSnapshot
end

local logger

local function logPullFailure(season, reason, httpStatus, code)
	if logger == nil then
		local ok, value = pcall(function()
			return require("Core.Log.LoggerManager").getLogger("RobEggSeasonHistoryData")
		end)

		logger = ok and value or false
	end

	if logger and logger.warn then
		pcall(logger.warn, logger, "season archive pull failed season=%s reason=%s http_status=%s code=%s", tostring(season), reason, tostring(httpStatus or ""), code or "")
	end
end

local function requestIsCurrent(request)
	return syncOwner() and request.generation == requestGeneration and request == activeRequest
end

local function finishRequest(request, state, record, reason, httpStatus, code)
	if not requestIsCurrent(request) then
		return
	end

	request.state = state
	activeRequest = nil

	if state == "failed" or state == "missing" then
		request.retryAt = require("Core.Common.Time").getSecond() + RETRY_COOLDOWN
	end

	if state == "failed" then
		logPullFailure(request.season, reason, httpStatus, code)
	else
		publishRecords({
			[request.season] = record
		})
	end

	pumpRequests()
end

local function runRequestCallback(request, callback)
	local ok = pcall(callback)

	if not ok then
		if requestIsCurrent(request) then
			finishRequest(request, "failed", nil, "callback_error")
		else
			logPullFailure(request.season, "callback_error")
			pumpRequests()
		end
	end
end

local function normalizeArchive(rawRows, request, body)
	if type(rawRows) ~= "table" then
		return nil, problem("invalid_records", "records")
	end

	local rows, length = rawRows

	if rawRows.stage ~= nil then
		rows, length = {
			rawRows
		}, 1
	else
		if not string.match(body, "^%s*%[") or HistoryUtils.hasLossyArraySyntax(body) then
			return nil, problem("invalid_records", "records")
		end

		length = denseLength(rows)

		if length == nil then
			return nil, problem("invalid_records", "records")
		end

		if length == 0 and not string.match(body, "^%s*%[%s*%]%s*$") then
			return nil, problem("invalid_records", "records")
		end
	end

	local result

	for index = 1, length do
		local record, err = HistoryUtils.normalizeSeasonRecord(rows[index], request.uid)

		if not record then
			return nil, err
		end

		if record.seasonId ~= request.season then
			return nil, problem("season_mismatch", "stage")
		end

		if result then
			return nil, problem("duplicate_season", "stage")
		end

		result = record
	end

	return result
end

local function decodeArchive(request, body)
	if type(body) ~= "string" then
		return nil, "invalid_body"
	end

	if string.sub(body, 1, 3) == "﻿" then
		body = string.sub(body, 4)
	end

	local decoded, data = pcall(require("json").decode, body)

	if not decoded then
		return nil, "invalid_json"
	end

	local record, err = normalizeArchive(data, request, body)

	if err then
		return nil, "invalid_record", err.code
	end

	return record
end

local function readLocalArchive(request)
	if not request.cachePath then
		return
	end

	local ok, record = pcall(function()
		local raw = CS.FunPlus.WorldX.Utils.LuaAsyncFileWriter.ReadSync(request.cachePath)

		return decodeArchive(request, raw)
	end)

	if ok then
		return record
	end
end

local function saveLocalArchive(path, raw)
	pcall(function()
		CS.FunPlus.WorldX.Utils.LuaAsyncFileWriter.WriteAsync(path, raw)
	end)
end

local function downloadArchive(request, url)
	local authority, path

	if type(url) == "string" then
		authority, path = string.match(url, "^https://([^/]+)/(.+)$")
	end

	if not authority or string.find(authority, "[@%s]") or string.find(url, "#", 1, true) then
		finishRequest(request, "failed", nil, "invalid_url")

		return
	end

	local host, port = string.match(authority, "^([^:]+):(%d+)$")

	if host then
		port = tonumber(port)

		if port < 1 or port > 65535 then
			finishRequest(request, "failed", nil, "invalid_url")

			return
		end
	else
		host = authority
	end

	local ok = pcall(function()
		local HttpRequest = require("Core.Net.Http.HttpRequest")
		local HttpClientProxy = require("Core.Net.Http.HttpClientProxy")
		local httpRequest = HttpRequest(host, port, HttpRequest.Method.GET, "/" .. path, nil, nil, true)

		HttpClientProxy():httpRequest(httpRequest, 5000, function(reply)
			runRequestCallback(request, function()
				if not requestIsCurrent(request) then
					return
				end

				local status = reply and tonumber(reply.header and reply.header.HTTP_STATUS)

				if reply and reply.err == 0 and status == 404 then
					local ossCode = type(reply.body) == "string" and string.match(reply.body, "<Code>([^<]+)</Code>") or nil

					if ossCode == nil or ossCode == "NoSuchKey" then
						finishRequest(request, "missing")
					else
						finishRequest(request, "failed", nil, "oss_error", status)
					end

					return
				end

				if not reply or reply.err ~= 0 or not status or not (status >= 200) or not (status < 300) then
					finishRequest(request, "failed", nil, "http_error", status)

					return
				end

				local body = reply.body
				local record, reason, code = decodeArchive(request, body)

				if reason then
					finishRequest(request, "failed", nil, reason, status, code)

					return
				end

				if record and request.cachePath and requestIsCurrent(request) then
					saveLocalArchive(request.cachePath, body)
				end

				finishRequest(request, record and "ready" or "missing", record)
			end)
		end, false, nil, 0)
	end)

	if not ok then
		finishRequest(request, "failed", nil, "http_request_error")
	end
end

local function startRequest(request)
	local ok = pcall(function()
		require("Utils.ClientUtils").getSeasonDataUrl(request.season, function(season, url, expireAt, errorType)
			runRequestCallback(request, function()
				if not requestIsCurrent(request) then
					return
				end

				if errorType then
					local reason = errorType == "not_bound" and "not_bound" or errorType == "request timeout" and "url_timeout" or errorType == "client ms call rate limited" and "rate_limited" or "url_error"
					local code = type(errorType) == "string" and #errorType <= 96 and (string.match(errorType, "^TID_[A-Z0-9_]+$") or string.match(errorType, "^ERR_[A-Z0-9_]+$"))

					finishRequest(request, "failed", nil, reason, nil, code or nil)
				elseif season ~= request.season then
					finishRequest(request, "failed", nil, "url_season_mismatch")
				elseif type(expireAt) ~= "number" or expireAt ~= expireAt or expireAt >= math.huge or expireAt % 1 ~= 0 then
					finishRequest(request, "failed", nil, "invalid_expiration")
				elseif expireAt <= require("Core.Common.Time").getSecond() then
					finishRequest(request, "failed", nil, "expired_url")
				else
					downloadArchive(request, url)
				end
			end)
		end)
	end)

	if not ok then
		finishRequest(request, "failed", nil, "url_request_error")
	end
end

function pumpRequests()
	if pumping then
		return
	end

	pumping = true

	while not activeRequest and #requestQueue > 0 do
		local request = table.remove(requestQueue, 1)

		if request.generation == requestGeneration then
			activeRequest, request.state = request, "pending"

			startRequest(request)
		end
	end

	pumping = false
end

function RobEggSeasonHistoryData.requestPastSeasons()
	if not syncOwner() then
		return nil, problem("unavailable_owner", "uid")
	end

	local player = ownerPlayer
	local currentSeason = player.curRobEggSeasonId

	if type(currentSeason) ~= "number" or currentSeason < 1 or currentSeason >= math.huge or currentSeason ~= math.floor(currentSeason) or player.curRobEggSeasonStage ~= 1 and player.curRobEggSeasonStage ~= 2 then
		return nil, problem("invalid_current_season", "curRobEggSeasonId")
	end

	local seasons = {}

	for season in pairs(require("Data.season_stage_data")) do
		if type(season) == "number" and season >= 1 and season < currentSeason and season == math.floor(season) then
			seasons[#seasons + 1] = season
		end
	end

	table.sort(seasons, function(left, right)
		return right < left
	end)

	local now = require("Core.Common.Time").getSecond()
	local localRecords

	for _, season in ipairs(seasons) do
		local previous = seasonRequests[season]

		if (not liveSnapshot or not liveSnapshot.bySeasonId[season]) and (not previous or (previous.state == "failed" or previous.state == "missing") and now >= previous.retryAt) then
			local request = {
				state = "queued",
				season = season,
				uid = ownerUid,
				generation = requestGeneration,
				cachePath = ownerCacheScope and string.format("%s/%d.json", ownerCacheScope, season)
			}
			local record = readLocalArchive(request)

			if record then
				localRecords = localRecords or {}
				localRecords[season] = record
				seasonRequests[season] = nil
			else
				seasonRequests[season] = request
				requestQueue[#requestQueue + 1] = request
			end
		end
	end

	if (localRecords or #seasons == 0 and not liveSnapshot) and not pcall(publishRecords, localRecords or {}) then
		logPullFailure(currentSeason, "history_refresh_error")
	end

	pumpRequests()

	return true
end

return RobEggSeasonHistoryData
