-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\GrabEggReportUtils.lua

local UIConst = require("Const.UIConst")
local NoticeDef = require("Common.NoticeDef")
local Const = require("Common.Const.Const")
local GrabEggReportUtils = {}

GrabEggReportUtils.REPORT_SOURCE = "grabEgg"

function GrabEggReportUtils.getCurrentContext()
	local player = pg.me
	local space = player and player.space

	if not space or space.destroyed or not space.isGrabEgg or not space:isGrabEgg() then
		return nil
	end

	local isPvp = space.isPvp

	if space.spaceType == Const.SPACE_TYPE_ROBEGG_UNDERGROUND then
		local masterSceneId = space.masterDungeonSceneId

		if masterSceneId ~= Const.ROB_EGG_SCENE_ID and masterSceneId ~= Const.ROB_EGG_SCENE_CLIP_ID then
			return nil
		end

		isPvp = masterSceneId == Const.ROB_EGG_SCENE_ID
	end

	if isPvp == nil then
		return nil
	end

	return {
		isSubmitting = false,
		space = space,
		spaceId = tostring(space.id or ""),
		isPvp = isPvp == true
	}
end

function GrabEggReportUtils.isAvailable()
	return GrabEggReportUtils.getCurrentContext() ~= nil
end

function GrabEggReportUtils.getOwnMatchTeam(context)
	local teamInfo = context.space.teamInfo

	if not teamInfo or not teamInfo.teams or not teamInfo.id_to_team then
		return nil
	end

	local teamId = teamInfo.id_to_team[tostring(pg.me.uid)]

	return teamId and teamInfo.teams[teamId] or nil
end

function GrabEggReportUtils.isPlayerListReady()
	local context = GrabEggReportUtils.getCurrentContext()

	if not context then
		return false
	end

	if context.isPvp then
		return context.space.teamInfo ~= nil and context.space.teamInfo.teams ~= nil
	end

	local team = GrabEggReportUtils.getOwnMatchTeam(context)

	return team ~= nil and team.members ~= nil
end

function GrabEggReportUtils.getReportablePlayerUids()
	local context = GrabEggReportUtils.getCurrentContext()

	if not context then
		return {}
	end

	local player = pg.me
	local selfUid = tostring(player.uid or "")
	local uids = {}
	local seen = {}

	local function addUid(rawUid)
		local uid = tostring(rawUid or "")

		if uid ~= "" and uid ~= selfUid and not seen[uid] then
			seen[uid] = true
			uids[#uids + 1] = uid
		end
	end

	if context.isPvp then
		local teams = context.space.teamInfo and context.space.teamInfo.teams

		for _, team in pairs(teams or {}) do
			for _, uid in ipairs(team.members or {}) do
				addUid(uid)
			end
		end

		table.sort(uids)
	else
		local team = GrabEggReportUtils.getOwnMatchTeam(context)

		for _, uid in ipairs(team and team.members or {}) do
			addUid(uid)
		end
	end

	return uids
end

function GrabEggReportUtils.isReportContextValid(context, reportInfos)
	local current = GrabEggReportUtils.getCurrentContext()

	if not context or not current or context.space ~= current.space or context.spaceId ~= current.spaceId or context.isPvp ~= current.isPvp then
		return false
	end

	if reportInfos == nil then
		return true
	end

	if #reportInfos == 0 then
		return false
	end

	local available = {}

	for _, uid in ipairs(GrabEggReportUtils.getReportablePlayerUids()) do
		available[uid] = true
	end

	local seen = {}

	for _, info in ipairs(reportInfos) do
		local uid = tostring(info.uid or "")

		if not available[uid] or seen[uid] then
			return false
		end

		seen[uid] = true
	end

	return true
end

local function showSubmitFailure()
	pg.global.ui.tips:showTextTip(pg.getGameString("ACCUSATION_CHAT_FAIL"))
end

function GrabEggReportUtils.showNoReportablePlayerNotice()
	pg.global.showBubbleMessage(NoticeDef.GRAB_EGG_REPORT_NO_PLAYER)
end

function GrabEggReportUtils.submitReports(reportInfos, context, ctrl)
	if context and context.isSubmitting then
		return false
	end

	if not GrabEggReportUtils.isReportContextValid(context) then
		showSubmitFailure()

		return false
	end

	if not GrabEggReportUtils.isPlayerListReady() then
		showSubmitFailure()

		return false
	end

	if not GrabEggReportUtils.isReportContextValid(context, reportInfos) then
		showSubmitFailure()

		return false
	end

	context.isSubmitting = true

	for _, info in ipairs(reportInfos) do
		info.detailType = GrabEggReportUtils.REPORT_SOURCE

		pg.me:reportChat(info)
	end

	if ctrl then
		ctrl:dismiss()
	end

	pg.global.ui.tips:showTextTip(pg.getGameString("ACCUSATION_CHAT_SUCCESS"))

	return true
end

function GrabEggReportUtils.open()
	local ui = pg.global.ui

	if GrabEggReportUtils._isOpeningPanel or ui:checkUIOpen(UIConst.UI_ID_GRAB_EGG_REPORT) then
		return false
	end

	local context = GrabEggReportUtils.getCurrentContext()

	if not context then
		return false
	end

	if not GrabEggReportUtils.isPlayerListReady() then
		showSubmitFailure()

		return false
	end

	if #GrabEggReportUtils.getReportablePlayerUids() == 0 then
		GrabEggReportUtils.showNoReportablePlayerNotice()

		return false
	end

	GrabEggReportUtils._isOpeningPanel = true

	local function onOpenFinished()
		GrabEggReportUtils._isOpeningPanel = false
	end

	ui:open(UIConst.UI_ID_GRAB_EGG_REPORT, {
		reportImageContext = context,
		reportSubmitHandler = GrabEggReportUtils.submitReports
	}, onOpenFinished, onOpenFinished)

	return true
end

return GrabEggReportUtils
