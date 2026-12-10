-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Douyin\\DouyinSystem.lua

local Class = require("Core.Framework.Class")
local SystemBase = require("GameApp.Core.SystemBase")
local UIConst = require("Const.UIConst")
local LoggerConst = require("Core.Log.LoggerConst")
local LoggerManager = require("Core.Log.LoggerManager")
local NoticeDef = require("Common.NoticeDef")
local logger = LoggerManager.getLogger("DouyinSystem")
local DouyinSystem = Class.LightClass("DouyinSystem", SystemBase)

local function hasClaimedReward(player)
	local flags = player and player.officialStringKeyValue

	return flags ~= nil and flags.douyinRevisitRewardClaimed == "1"
end

function DouyinSystem:onPlayerEnterScene()
	local sdkManager = pg.global.sdkManager
	local channelName = rawget(_G, "ClientConfigSDKChannelName")

	if FREE_WALK or not sdkManager.isLogin or channelName ~= "douyin_cloud" then
		return
	end

	if hasClaimedReward(pg.me) then
		if pg.global.ui:checkUIOpen(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY) then
			pg.global.ui:close(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY)
		end

		return
	end

	pg.global.ui:open(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY)
end

function DouyinSystem:onSidebarEntryClick()
	local player = pg.me

	if not player or not player.server or self.rewardRequest then
		return
	end

	if hasClaimedReward(player) then
		pg.global.ui:close(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY)

		return
	end

	local request = {}

	self.rewardRequest = request

	player:serverMsg("RPC_CS_ReqDouyinRevisitReward", function(code)
		if self.rewardRequest ~= request then
			return
		end

		self.rewardRequest = nil

		if pg.me ~= player then
			return
		end

		if code ~= NoticeDef.SUCCESS and code ~= NoticeDef.ERROR_ALREADY_REWARDED and LoggerManager.checkLogger(LoggerConst.WARN) then
			logger:warn("[DouyinSidebar] claimReward failed code=%s", tostring(code))
		end

		if code == NoticeDef.SUCCESS or code == NoticeDef.ERROR_ALREADY_REWARDED or code == NoticeDef.FAIL or hasClaimedReward(player) then
			pg.global.ui:close(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY)
		end
	end)
	pg.global.sdkManager:navigateToSidebar()
end

function DouyinSystem:onDisconnected()
	self.rewardRequest = nil
end

function DouyinSystem:onBackToLogin()
	self.rewardRequest = nil

	pg.global.ui:close(UIConst.UI_ID_DOUYIN_SIDEBAR_ENTRY)
end

return DouyinSystem
