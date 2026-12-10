-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\PlayerComponent\\ClientKnowledgeComponent.lua

local class = require("Core.Framework.Class")
local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local UIConst = require("Const.UIConst")
local RedDotConst = require("Const.RedDotConst")
local KnowledgeManager = require("GameApp.Knowledge.KnowledgeManager")
local ItemViewerData = require("Data.item_viewer_data")
local PiecesItemSpecialData = require("Data.pieces_item_special_data")
local GlobalData = require("Core.Client.GlobalData")
local CallbackHandler = require("Core.Common.CallbackHandler")
local Utils = require("Common.Utils.Utils")
local lume = require("Core.Common.lume")
local json = require("json")
local logger = LoggerManager.getLogger("ClientKnowledgeComponent")
local MAIN_TYPE_COUNT = 6
local MAX_SHOW_CONTENT_COUNT = 32
local KNOWLEDGE_REPORT_RETRY_DELAY = 5
local KNOWLEDGE_REPORT_PREFS_KEY = "KnowledgePendingReports_%s_%s"
local ClientKnowledgeComponent = class.Component("ClientKnowledgeComponent")

function ClientKnowledgeComponent:destroy()
	if self.knowledgeReportRetryTimer then
		self:removeTimer(self.knowledgeReportRetryTimer)

		self.knowledgeReportRetryTimer = nil
	end

	KnowledgeManager.getInstance():clearAllData()
end

function ClientKnowledgeComponent:loadPendingKnowledgeReports()
	if self.pendingKnowledgeReports then
		return true
	end

	local key = string.format(KNOWLEDGE_REPORT_PREFS_KEY, tostring(GlobalData.ServerId), tostring(self.uid))
	local raw = pg.global.prefsCacheUtils:getString(key, "")
	local ok, data = true, {
		version = 1,
		contentIds = {},
		piecesIds = {}
	}

	if raw ~= "" then
		ok, data = pcall(json.decode, raw)
	end

	if not ok or not Utils.isTable(data) or data.version ~= 1 or not Utils.isTable(data.contentIds) or not Utils.isTable(data.piecesIds) then
		logger:error("@knowledge invalid pending report cache key=%s", key)

		return false
	end

	local pending = {
		version = 1,
		contentIds = {},
		piecesIds = {}
	}

	for _, field in ipairs({
		"contentIds",
		"piecesIds"
	}) do
		for index, id in pairs(data[field]) do
			if type(index) ~= "number" or index < 1 or index > #data[field] or index ~= math.floor(index) or type(id) ~= "number" or id < 1 or id > 2147483647 or id ~= math.floor(id) then
				logger:error("@knowledge invalid pending report IDs field=%s key=%s", field, key)

				return false
			end

			if not lume.findInList(pending[field], id) then
				pending[field][#pending[field] + 1] = id
			end
		end
	end

	self.knowledgeReportPrefsKey = key
	self.pendingKnowledgeReports = pending
	self.savedKnowledgeReportsJson = raw == "" and "" or nil

	return true
end

function ClientKnowledgeComponent:savePendingKnowledgeReports()
	local data = self.pendingKnowledgeReports

	table.sort(data.contentIds)
	table.sort(data.piecesIds)

	local raw = (#data.contentIds > 0 or #data.piecesIds > 0) and json.encode(data) or ""

	if raw == self.savedKnowledgeReportsJson then
		return
	end

	local prefs = pg.global.prefsCacheUtils

	if raw == "" then
		prefs:deleteKey(self.knowledgeReportPrefsKey)
	else
		prefs:setStringImmediately(self.knowledgeReportPrefsKey, raw)
	end

	prefs:save()

	self.savedKnowledgeReportsJson = raw
end

function ClientKnowledgeComponent:onKnowledgeReportsConfirmed(field, ids, success)
	if success ~= true or self.destroyed or pg.me ~= self then
		return
	end

	local pending = self.pendingKnowledgeReports[field]

	for _, id in ipairs(ids) do
		lume.removeFromArr(pending, id)
	end

	self:savePendingKnowledgeReports()
end

function ClientKnowledgeComponent:resendPendingKnowledgeReports(isRetry)
	if isRetry then
		self.knowledgeReportRetryTimer = nil
	end

	if self.destroyed or pg.me ~= self or not self:loadPendingKnowledgeReports() then
		return
	end

	for _, field in ipairs({
		"contentIds",
		"piecesIds"
	}) do
		local configs = field == "contentIds" and ItemViewerData or PiecesItemSpecialData
		local pending = self.pendingKnowledgeReports[field]

		for index = #pending, 1, -1 do
			local config = configs[pending[index]]
			local knowledgeId = config and config.knowledgeConnect and config.knowledgeConnect[1]

			if knowledgeId and self.unlockedKnowledgeMap[knowledgeId] ~= nil then
				table.remove(pending, index)
			end
		end
	end

	self:savePendingKnowledgeReports()

	local contentIds = lume.iclone(self.pendingKnowledgeReports.contentIds)
	local piecesIds = lume.iclone(self.pendingKnowledgeReports.piecesIds)

	self:sendPendingKnowledgeReports("contentIds", contentIds, isRetry)
	self:sendPendingKnowledgeReports("piecesIds", piecesIds, isRetry)
end

function ClientKnowledgeComponent:sendPendingKnowledgeReports(field, ids, isRetry)
	if #ids == 0 then
		return
	end

	if not isRetry and not self.knowledgeReportRetryTimer then
		self.knowledgeReportRetryTimer = self:addTimer(KNOWLEDGE_REPORT_RETRY_DELAY, CallbackHandler(self, "resendPendingKnowledgeReports", true))
	end

	if self:isServerLost() then
		return
	end

	local isContent = field == "contentIds"
	local batchSize = isContent and MAX_SHOW_CONTENT_COUNT or 1
	local rpcName = isContent and "RPC_CS_OnShowContent" or "RPC_CS_OnShowPieces"

	for startIndex = 1, #ids, batchSize do
		local batch = lume.slice(ids, startIndex, startIndex + batchSize - 1)

		self:serverMsg(rpcName, isContent and batch or batch[1], CallbackHandler(self, "onKnowledgeReportsConfirmed", field, batch))
	end
end

function ClientKnowledgeComponent:reportKnowledgeShown(field, ids)
	if not self:loadPendingKnowledgeReports() then
		return
	end

	local configs = field == "contentIds" and ItemViewerData or PiecesItemSpecialData
	local pending = self.pendingKnowledgeReports[field]
	local reports = {}

	for _, id in ipairs(ids) do
		local config = configs[id]
		local knowledgeId = config and config.knowledgeConnect and config.knowledgeConnect[1]

		if knowledgeId and self.unlockedKnowledgeMap[knowledgeId] == nil then
			if not lume.findInList(pending, id) then
				pending[#pending + 1] = id
			end

			reports[#reports + 1] = id
		end
	end

	if #reports > 0 then
		self:savePendingKnowledgeReports()
		self:sendPendingKnowledgeReports(field, reports)
	end
end

function ClientKnowledgeComponent:reportShowContentKnowledge(contentIdList)
	self:reportKnowledgeShown("contentIds", contentIdList)
end

function ClientKnowledgeComponent:reportShowPiecesKnowledge(piecesId)
	self:reportKnowledgeShown("piecesIds", {
		piecesId
	})
end

function ClientKnowledgeComponent:refreshKnowledgeRedDots()
	for mainTypeId = 1, MAIN_TYPE_COUNT do
		pg.global.refreshRedDotState(string.format(RedDotConst.RedDotPath.KNOWLEDGE_MAIN_TYPE, mainTypeId))
	end

	pg.global.refreshRedDotState(RedDotConst.RedDotPath.KNOWLEDGE_ENTRY)
end

function ClientKnowledgeComponent:onUnlockedKnowledgeAdded(knowledgeId)
	local knowledgeManager = KnowledgeManager.getInstance()

	if knowledgeManager:isInitialized() then
		knowledgeManager:initAllData()
		self:refreshKnowledgeRedDots()
	end
end

function ClientKnowledgeComponent:onKnowledgeReadStateChanged(oldValue, newValue, knowledgeId)
	local knowledgeManager = KnowledgeManager.getInstance()

	knowledgeManager:updateKnowledgeReadState(knowledgeId, newValue)
	self:refreshKnowledgeRedDots()
end

function ClientKnowledgeComponent:onUnlockedKnowledgeDeleted(knowledgeId)
	local knowledgeManager = KnowledgeManager.getInstance()

	if knowledgeManager:isInitialized() then
		knowledgeManager:initAllData()
		self:refreshKnowledgeRedDots()
	end
end

function ClientKnowledgeComponent:RPC_SC_OpenKnowledgeUI(knowledgeId)
	knowledgeId = tonumber(knowledgeId)

	if knowledgeId == nil then
		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("RPC_SC_OpenKnowledgeUI received invalid knowledgeId: %s", tostring(knowledgeId))
		end

		return
	end

	local knowledgeManager = KnowledgeManager.getInstance()

	knowledgeManager:initAllData()

	local location = knowledgeManager:getKnowledgeLocation(knowledgeId)

	if location == nil then
		if LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("RPC_SC_OpenKnowledgeUI cannot locate unlocked knowledge, knowledgeId: %d", knowledgeId)
		end

		return
	end

	pg.global.ui:open(UIConst.UI_ID_KNOWLEDGE_Details, {
		mainTypeId = location.mainTypeId,
		knowledgeId = knowledgeId
	})
end

return ClientKnowledgeComponent
