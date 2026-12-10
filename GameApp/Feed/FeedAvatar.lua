-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Feed\\FeedAvatar.lua

local ClientUtils = require("Utils.ClientUtils")
local ServerListHelper = require("Utils.ServerListHelper")
local FEED_REPORT_SCENE = 7001
local FeedAvatar = {}

function FeedAvatar.open()
	ServerListHelper.prefetchServerList()
	pg.global.sdkManager:reportScene(FEED_REPORT_SCENE)
	ClientUtils.openAvatarProcess(false, nil, FeedAvatar.openAvatarMain)
end

function FeedAvatar.openAvatarMain()
	pg.global.ui.createRoleTimeline:showPreparedTimeline(nil, true)
end

return FeedAvatar
