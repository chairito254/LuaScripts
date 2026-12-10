-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Login\\Component\\LoginMarqueeComponent.lua

local Class = require("Core.Framework.Class")
local TimerManager = require("Core.Timer.TimerManager")
local Time = require("Core.Common.Time")
local json = require("json")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Utils = require("Common.Utils.Utils")
local ClientUtils = require("Utils.ClientUtils")
local HttpClientProxy = require("Core.Net.Http.HttpClientProxy")
local HttpRequest = require("Core.Net.Http.HttpRequest")
local LoginMarqueeComponent = Class.LightClass("LoginMarqueeComponent")
local logger = LoggerManager.getLogger("LoginMarqueeComponent")
local LOGIN_MARQUEE_ANNOUNCEMENT_TYPE = 1
local LOGIN_MARQUEE_POLL_INTERVAL = 60
local LOGIN_MARQUEE_TICK_INTERVAL = 1
local LOGIN_MARQUEE_DEFAULT_SPEED = 3
local LOGIN_MARQUEE_DEFAULT_INTERVAL = 10
local LOGIN_MARQUEE_ID_PREFIX = "login_marquee_"

local function requestMarquee(path, body, callback)
	local host = ClientUtils.isPublicClient() and "announcement-web" or "announcement-web-stage"

	host = host .. (ClientConfigAppCountry == "cn" and ".funplus.com.cn" or ".funplus.com")

	local request = HttpRequest(host, nil, "POST", path, {
		["Content-Type"] = "application/json"
	}, json.encode(body), true)

	HttpClientProxy():httpRequest(request, 5000, function(reply)
		if reply.err == 0 then
			local ok, result = pcall(json.decode, reply.body)

			if ok and Utils.isTable(result) and Utils.isTable(result.data) then
				callback(true, result.data)

				return
			end
		end

		callback(false)
	end, false)
end

local function safeJsonEncode(value)
	local success, result = pcall(json.encode, value)

	return success and result or tostring(value)
end

local function normalizePositiveNumber(value, defaultValue)
	local numberValue = tonumber(value)

	if not numberValue or numberValue <= 0 then
		return defaultValue
	end

	return numberValue
end

function LoginMarqueeComponent:ctor(ctrl)
	self.ctrl = ctrl
	self.marqueeInfo = {}
	self.requestGeneration = 0
	self.isDestroyed = false
end

function LoginMarqueeComponent:refreshForServer(selectedServerName)
	if self.isDestroyed then
		return
	end

	if string.isNilOrEmpty(selectedServerName) then
		return
	end

	local normalizedServerName = string.lower(selectedServerName)

	if self.serverName == normalizedServerName then
		return
	end

	self.requestGeneration = self.requestGeneration + 1
	self.serverName = normalizedServerName
	self.selectedServerName = selectedServerName
	self.isRequesting = false

	self:_clearAllMarquee()
	self:_startTimers()
	self:_requestList()
end

function LoginMarqueeComponent:_startTimers()
	if not self.pollTimer then
		self.pollTimer = TimerManager.addRepeatTimer(LOGIN_MARQUEE_POLL_INTERVAL, function()
			self:_requestList()
		end)
	end

	if not self.tickTimer then
		self.tickTimer = TimerManager.addRepeatTimer(LOGIN_MARQUEE_TICK_INTERVAL, function()
			self:_tick()
		end)
	end
end

function LoginMarqueeComponent:_requestList()
	if self.isDestroyed or self.isRequesting then
		return
	end

	local announcement = pg.global.ui and pg.global.ui.announcement
	local model = announcement and announcement.model

	if not model then
		return
	end

	local generation = self.requestGeneration
	local body = model:getRequestBody(self.selectedServerName)

	body.type = LOGIN_MARQUEE_ANNOUNCEMENT_TYPE
	self.isRequesting = true

	local sent = ClientUtils.tryWithLogErrorEx(requestMarquee, "/api/announce/list", body, function(success, data)
		if self.isDestroyed or generation ~= self.requestGeneration then
			return
		end

		self.isRequesting = false

		if not success or not Utils.isTable(data) or not Utils.isTable(data.list) then
			return
		end

		ClientUtils.tryWithLogErrorEx(self._updateMarqueeList, self, data.list, generation)
	end)

	if not sent then
		self.isRequesting = false
	end
end

function LoginMarqueeComponent:_getDisplayId(id)
	return LOGIN_MARQUEE_ID_PREFIX .. tostring(id)
end

function LoginMarqueeComponent:_clearDisplayId(id)
	local tips = pg.global.ui and pg.global.ui.tips

	if tips then
		tips:clearMarqueeById(self:_getDisplayId(id))
	end
end

function LoginMarqueeComponent:_clearAllMarquee()
	for id in pairs(self.marqueeInfo) do
		self:_clearDisplayId(id)
	end

	self.marqueeInfo = {}
end

function LoginMarqueeComponent:_makeSignature(item)
	return table.concat({
		tostring(item.announcement_id),
		tostring(item.tag or ""),
		tostring(item.lang or "")
	}, "|")
end

function LoginMarqueeComponent:_updateMarqueeList(list, generation)
	local activeIds = {}
	local model = pg.global.ui.announcement.model

	for _, item in ipairs(list) do
		local id = Utils.isTable(item) and item.announcement_id

		if type(id) == "number" or type(id) == "string" and id ~= "" then
			activeIds[id] = true

			local signature = self:_makeSignature(item)
			local current = self.marqueeInfo[id]

			if not current or current.signature ~= signature then
				if current then
					self:_clearDisplayId(id)
				end

				self.marqueeInfo[id] = {
					pending = true,
					signature = signature
				}

				local function onDetail(success, detail)
					if self.isDestroyed or generation ~= self.requestGeneration then
						return
					end

					local pending = self.marqueeInfo[id]

					if not pending or pending.signature ~= signature then
						return
					end

					if not success or not Utils.isTable(detail) then
						self.marqueeInfo[id] = nil

						return
					end

					if LoggerManager.checkLogger(LoggerConst.INFO) then
						logger:info("login marquee payload item=%s detail=%s", safeJsonEncode(item), safeJsonEncode(detail))
					end

					local text = self:_getDetailText(detail)

					if text == "" then
						self.marqueeInfo[id] = nil

						return
					end

					local customParams = self:_getCustomParams(item, detail)

					self.marqueeInfo[id] = {
						signature = signature,
						text = text,
						speed = normalizePositiveNumber(customParams.speed, LOGIN_MARQUEE_DEFAULT_SPEED),
						intervalSeconds = normalizePositiveNumber(customParams.intervalSeconds, LOGIN_MARQUEE_DEFAULT_INTERVAL),
						nextTriggerTime = Time.realSecondCache
					}

					self:_tick()
				end

				local entry = self.marqueeInfo[id]
				local body = {
					announcement_id = id,
					lang = model:getAnnouncementLang()
				}
				local sent = ClientUtils.tryWithLogErrorEx(requestMarquee, "/api/announce/detail", body, function(success, detail)
					if self.marqueeInfo[id] == entry and not ClientUtils.tryWithLogErrorEx(onDetail, success, detail) then
						self.marqueeInfo[id] = nil
					end
				end)

				if not sent then
					self.marqueeInfo[id] = nil
				end
			end
		end
	end

	for id in pairs(self.marqueeInfo) do
		if not activeIds[id] then
			self:_clearDisplayId(id)

			self.marqueeInfo[id] = nil
		end
	end
end

function LoginMarqueeComponent:_getDetailText(detail)
	local content = detail.content

	if type(content) == "string" then
		local success, decoded = pcall(json.decode, content)

		content = success and decoded or nil
	end

	if not Utils.isTable(content) then
		return ""
	end

	local texts = {}

	for _, item in ipairs(content) do
		if Utils.isTable(item) and item.text ~= nil and tostring(item.text) ~= "" then
			texts[#texts + 1] = tostring(item.text)
		end
	end

	return table.concat(texts, " ")
end

function LoginMarqueeComponent:_getCustomParams(item, detail)
	local customParams = item.custom_data

	if type(customParams) == "string" and customParams ~= "" then
		local success, decoded = pcall(json.decode, customParams)

		customParams = success and decoded or nil
	end

	return Utils.isTable(customParams) and customParams or {}
end

function LoginMarqueeComponent:_tick()
	if self.isDestroyed then
		return
	end

	local tips = pg.global.ui and pg.global.ui.tips

	if not tips or not tips.marquee then
		return
	end

	local currentTime = Time.realSecondCache

	for id, data in pairs(self.marqueeInfo) do
		if not data.pending and data.nextTriggerTime and currentTime >= data.nextTriggerTime then
			data.nextTriggerTime = currentTime + data.intervalSeconds

			tips:tryAddUniqueMarqueeText(data.text, self:_getDisplayId(id), data.speed)
		end
	end
end

function LoginMarqueeComponent:destroy()
	if self.isDestroyed then
		return
	end

	self.isDestroyed = true
	self.requestGeneration = self.requestGeneration + 1

	if self.pollTimer then
		TimerManager.removeTimer(self.pollTimer)

		self.pollTimer = nil
	end

	if self.tickTimer then
		TimerManager.removeTimer(self.tickTimer)

		self.tickTimer = nil
	end

	self:_clearAllMarquee()

	self.ctrl = nil
end

return LoginMarqueeComponent
