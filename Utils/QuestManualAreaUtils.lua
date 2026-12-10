-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\QuestManualAreaUtils.lua

local Const = require("Common.Const.Const")
local QuestManualAreaUtils = {}
local SPECIAL_AREAS = {
	{
		gameString = "QUEST_MANUAL_ARK_NAME",
		id = Const.SCENE_ID.ARK
	},
	{
		gameString = "QUEST_MANUAL_HOME_NAME",
		id = Const.SCENE_ID.HOME
	}
}

function QuestManualAreaUtils.getSpecialArea(areaId)
	for _, area in ipairs(SPECIAL_AREAS) do
		if area.id == areaId then
			return area
		end
	end
end

function QuestManualAreaUtils.recordSceneVisit(player)
	local sceneId = player.space and player.space.sceneId

	if not QuestManualAreaUtils.getSpecialArea(sceneId) then
		return
	end

	local visited = player:getClientInfo(Const.CLIENT_KEY.MAP, "questManualVisitedScenes") or {}

	if not visited[sceneId] then
		visited[sceneId] = true

		player:setClientInfo(Const.CLIENT_KEY.MAP, "questManualVisitedScenes", visited)
	end
end

function QuestManualAreaUtils.appendUnlockedAreas(list, player)
	local visited = player:getClientInfo(Const.CLIENT_KEY.MAP, "questManualVisitedScenes") or {}

	for _, area in ipairs(SPECIAL_AREAS) do
		if visited[area.id] then
			list[#list + 1] = {
				countryId = area.id,
				gameString = area.gameString,
				mapAreaIdList = {}
			}
		end
	end
end

return QuestManualAreaUtils
