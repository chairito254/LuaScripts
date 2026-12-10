-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientRankComponent.lua

local CallbackHandler = require("Core.Common.CallbackHandler")
local Class = require("Core.Framework.Class")
local RankUtils = require("Utils.RankUtils")
local PropertyTypes = require("Core.PropertySync.PropertyTypes")
local json = require("json")
local ClientRankComponent = Class.Component("ClientRankComponent")

function ClientRankComponent:postInit()
	local callbacks = self:getClass().__PropertyCallbacks__

	callbacks[PropertyTypes.OP_CHANGE] = callbacks[PropertyTypes.OP_CHANGE] or {}

	local changed = callbacks[PropertyTypes.OP_CHANGE]

	changed.rankInfoMap = {
		"customDict",
		"onLocalRankNameMapChanged"
	}
	changed.rankExtraInfoMap = {
		"customDict",
		"onLocalRankNameMapChanged"
	}

	self:onLocalRankNameMapChanged(nil, self.rankInfoMap)
	self:onLocalRankNameMapChanged(nil, self.rankExtraInfoMap)
end

function ClientRankComponent:onLocalRankNameMapChanged(oldValue, nameMap)
	if not nameMap then
		return
	end

	local cacheKey = nameMap == self.rankInfoMap and "_checkedRankInfoJson" or "_checkedRankExtraInfoJson"
	local previous = self[cacheKey]
	local current = {}

	for periodId, rawInfo in pairs(nameMap) do
		if not previous or previous[periodId] ~= rawInfo then
			local success, info = pcall(json.decode, rawInfo)

			if not success then
				self.logger:warn("invalid local rank snapshot periodId=%s error=%s", periodId, tostring(info))
			elseif RankUtils.normalizePetSnapshotNames(info) then
				rawInfo = json.encode(info)
				nameMap._properties[periodId] = rawInfo
			end
		end

		current[periodId] = rawInfo
	end

	self[cacheKey] = current
end

function ClientRankComponent:getRankSetTimeMetaBatch(rankIds, callback)
	if rankIds == nil or #rankIds > 10 then
		self:_rankSetTimeMetaBatchCallback(callback, {
			errmsg = "rankIds must be a list of at most 10 rank ids",
			status = false
		}, nil)

		return
	end

	self:callService("RankService", "getRankSetTimeMetaBatch", {
		rankIds
	}, CallbackHandler(self, "_rankSetTimeMetaBatchCallback", callback), {
		hint = "rank_set_time_meta_batch"
	})
end

function ClientRankComponent:_rankSetTimeMetaBatchCallback(callback, retStatus, response)
	if callback ~= nil then
		callback(retStatus, response)
	end
end

function ClientRankComponent:getRankTabMapping(rankId, tab1, tab2, callback)
	self:callService("RankService", "getRankTabMapping", {
		rankId,
		tab1,
		tab2,
		RankUtils.getRankClusterId()
	}, CallbackHandler(self, "_rankTabMappingCallback", callback), {
		hint = rankId
	})
end

function ClientRankComponent:getRankTabMappingList(callback)
	self:callService("RankService", "getRankTabMappingList", {
		RankUtils.getRankClusterId()
	}, CallbackHandler(self, "_rankTabMappingCallback", callback), {
		hint = "rank_tab_mapping_list"
	})
end

function ClientRankComponent:_rankTabMappingCallback(callback, retStatus, response)
	if callback then
		callback(retStatus, response)
	end
end

function ClientRankComponent:queryRankMembers(rankId, memberIds, callback)
	self:callService("RankService", "queryRankMembers", {
		rankId,
		memberIds
	}, CallbackHandler(self, "_rankMembersCallback", callback), {
		hint = rankId
	})
end

function ClientRankComponent:queryRankPercentileScores(rankIds, callback)
	if rankIds == nil or #rankIds > 10 then
		if callback ~= nil then
			callback({
				errmsg = "rankIds must be a list of at most 10 rank ids",
				status = false
			}, nil)
		end

		return
	end

	self:callService("RankService", "queryRankPercentileScores", {
		rankIds
	}, CallbackHandler(self, "_rankPercentileScoresCallback", callback), {
		hint = rankIds[1]
	})
end

function ClientRankComponent:_rankPercentileScoresCallback(callback, retStatus, response)
	if callback ~= nil then
		callback(retStatus, response)
	end
end

function ClientRankComponent:queryRankMemberExtraInfo(rankId, memberIds, callback)
	if memberIds == nil or #memberIds ~= 1 then
		if callback then
			callback({
				errmsg = "memberIds must contain exactly one member id",
				status = false
			}, nil)
		end

		return
	end

	self:callService("RankService", "queryRankMemberExtraInfo", {
		rankId,
		memberIds
	}, CallbackHandler(self, "_rankMemberExtraInfoCallback", callback), {
		hint = rankId
	})
end

function ClientRankComponent:_rankMemberExtraInfoCallback(callback, retStatus, response)
	if callback then
		callback(retStatus, response)
	end
end

function ClientRankComponent:_rankMembersCallback(callback, retStatus, response)
	if callback then
		callback(retStatus, response)
	end
end

function ClientRankComponent:rangeRankMembers(rankId, low, high, callback)
	self:callService("RankService", "rangeRankMembers", {
		rankId,
		low,
		high
	}, CallbackHandler(self, "_rankMembersCallback", callback), {
		hint = rankId
	})
end

return ClientRankComponent
