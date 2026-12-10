-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\GrabEgg\\GrabEggMapMarkUtils.lua

local Utils = require("Common.Utils.Utils")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local RobEggBornData = require("Data.rob_egg_born_data")
local RobEggConst = require("Common.Const.RobEggConst")
local MapUtils = require("Guis.Utils.MapUtils")
local GrabEggMapMarkUtils = {}

function GrabEggMapMarkUtils.getFallenEggPlayerMarkIcon(entityId, fallenEggMode)
	if not pg.space or not pg.space:isGrabEgg() then
		return nil
	end

	if fallenEggMode == nil then
		local ent = pg.getEntity(entityId)

		if not ent then
			local mark = pg.game.map.tempMarkPointData[entityId]

			return mark and mark.replaceIcon
		end

		local egg = ToBool(ent.controlEggId) and pg.getEntity(ent.controlEggId)

		fallenEggMode = ent.fallenEggMode or egg and ToBool(egg.fallenPlayerId)
	end

	if fallenEggMode then
		return MapUtils.getMarkDefaultResIcon(RobEggConst.FALLEN_EGG_MAP_MARK_RESOURCE_ID)
	end
end

function GrabEggMapMarkUtils.getFallenEggPlayerMarkUid(entityId, replaceIcon)
	if not replaceIcon or replaceIcon ~= MapUtils.getMarkDefaultResIcon(RobEggConst.FALLEN_EGG_MAP_MARK_RESOURCE_ID) then
		return nil
	end

	local order = pg.me and pg.me:getTeamOrderByEntityId(entityId)

	return order and pg.me:getCurTeamInfo().sortList[order] or nil
end

function GrabEggMapMarkUtils.getEggView(eggId)
	return pg.game.grabEgg and pg.game.grabEgg:getEggSyncData(eggId) or nil
end

function GrabEggMapMarkUtils.resolveControlInfo(eggView)
	if not eggView or not ToBool(eggView.controller) then
		return {
			controlled = false
		}
	end

	local isEnemy = Utils.isEnemy(pg.me, eggView)
	local teamIndex
	local controllerUid = eggView.controllerUid

	if controllerUid and controllerUid ~= "" and pg.me then
		local teamInfo = pg.me:getCurTeamInfo()

		if teamInfo and teamInfo.sortList then
			local contain, idx = LuaUIUtils.tableContains(teamInfo.sortList, controllerUid)

			if contain then
				teamIndex = idx
			end
		end
	end

	return {
		controlled = true,
		isEnemy = isEnemy,
		teamIndex = teamIndex
	}
end

function GrabEggMapMarkUtils.applyEggMarkView(objectReference, eggView, iconImgPath)
	if not objectReference then
		return
	end

	local uComponent = objectReference:GetRefValue("UPanel")
	local playerNumComponent = objectReference:GetRefValue("playerNum")
	local iconUImage = objectReference:GetRefValue("iconUImage")

	if iconUImage and iconImgPath then
		iconUImage.url = iconImgPath
	end

	local info = eggView and GrabEggMapMarkUtils.resolveControlInfo(eggView) or {
		controlled = false
	}

	if NotNil(uComponent) then
		if info.controlled then
			local txtPlayerNum = objectReference:GetRefValue("playerIndexTxt")

			if info.teamIndex then
				uComponent:TryChangePage("Active", 2)

				if NotNil(playerNumComponent) then
					playerNumComponent:TryChangePage("Teammate", info.teamIndex - 1)
				end

				ClientTextUtils.setText(txtPlayerNum, info.teamIndex)
			elseif info.isEnemy then
				uComponent:TryChangePage("Active", 3)
			else
				uComponent:TryChangePage("Active", 1)
			end
		else
			uComponent:TryChangePage("Active", 1)
		end
	end
end

function GrabEggMapMarkUtils.getTeamIndexByBornSpawnerId(sceneId, bornSpawnerId)
	local bornData = RobEggBornData[sceneId]
	local teamBornSpawners = bornData and bornData.egglinkTeamID

	if not teamBornSpawners then
		return nil
	end

	for teamIndex, spawnerIds in pairs(teamBornSpawners) do
		for _, spawnerId in ipairs(spawnerIds) do
			if spawnerId == bornSpawnerId then
				return teamIndex
			end
		end
	end

	return nil
end

return GrabEggMapMarkUtils
