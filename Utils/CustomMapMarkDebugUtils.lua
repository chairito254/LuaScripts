-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\CustomMapMarkDebugUtils.lua

local MapHelper = require("GameApp.Map.MapHelper")
local CustomMapMarkHelper = require("GameApp.Map.CustomMapMarkHelper")
local SceneUtils = require("Common.Utils.SceneUtils")
local SceneData = require("Data.scene_data")
local CustomMapMarkDebugUtils = {}
local PREFIX = "[CustomMapMarkCheck] "

function CustomMapMarkDebugUtils.formatCoordinate(value)
	if value < 0 then
		return string.format("-%04d", math.abs(math.ceil(value - 0.5)))
	end

	return string.format("%04d", math.floor(value + 0.5))
end

function CustomMapMarkDebugUtils.singleLine(value)
	return tostring(value):gsub("[%c]", " ")
end

function CustomMapMarkDebugUtils.checkMark(row, mark)
	local pos = mark and mark.pos

	row.name = mark and mark.name or ""
	row.icon = mark and mark.markIconIndex

	local x, y, z = pos and pos[1], pos and pos[2], pos and pos[3]

	row.rawPosition = string.format("(%s,%s,%s)", tostring(x), tostring(y), tostring(z))

	if not CustomMapMarkHelper.isFiniteCoordinate(x) or not CustomMapMarkHelper.isFiniteCoordinate(y) or not CustomMapMarkHelper.isFiniteCoordinate(z) then
		row.reasons[#row.reasons + 1] = "坐标缺失或包含非有限数值"
	end

	if CustomMapMarkHelper.isFiniteCoordinate(y) and math.abs(y) < 1e-06 then
		row.reasons[#row.reasons + 1] = "Y=0（可能是旧逻辑的失败兜底，也可能是合法高度）"
	end

	if not SceneData[row.sceneId] then
		row.reasons[#row.reasons + 1] = "存档场景不存在于当前配置"

		return
	end

	if not CustomMapMarkHelper.isFiniteCoordinate(x) or not CustomMapMarkHelper.isFiniteCoordinate(z) then
		return
	end

	local mainSceneId = SceneUtils.getMainSceneId(row.sceneId)

	row.mapSceneId = MapHelper.getRootScene(mainSceneId)

	local offsetX, offsetZ = MapHelper.GetSceneOffset(mainSceneId)

	row.mapCoordinate = string.format("(%s,%s)", CustomMapMarkDebugUtils.formatCoordinate(x + offsetX), CustomMapMarkDebugUtils.formatCoordinate(z + offsetZ))

	if #MapHelper.GetMainSceneBlockList(mainSceneId) == 0 then
		row.note = "无板块边界数据，场景归属未判定"

		return
	end

	local mapX, mapY = MapHelper.convertPos(x, z, mainSceneId, true)

	row.candidates = CustomMapMarkHelper.getCandidateScenes(mainSceneId, mapX, mapY)
	row.areaChecked = true

	local containsSavedScene = false

	for _, sceneId in ipairs(row.candidates) do
		if sceneId == mainSceneId then
			containsSavedScene = true
		end
	end

	if #row.candidates == 0 then
		row.reasons[#row.reasons + 1] = "未命中共享地图的任何板块，需人工核对"
	elseif not containsSavedScene then
		row.reasons[#row.reasons + 1] = "存档场景与地图位置的板块归属不匹配"
	elseif #row.candidates > 1 then
		row.note = "位于边界或重叠区，存档场景是有效候选，不判为归属错误"
	end
end

function CustomMapMarkDebugUtils.scan(markMap)
	local rows = {}
	local stats = {
		unchecked = 0,
		suspect = 0,
		total = 0
	}

	for sceneId, marks in pairs(markMap) do
		for genId, mark in pairs(marks) do
			local row = {
				sceneId = sceneId,
				genId = genId,
				reasons = {},
				candidates = {}
			}
			local ok, err = pcall(CustomMapMarkDebugUtils.checkMark, row, mark)

			if not ok then
				row.areaChecked = false
				row.reasons[#row.reasons + 1] = "检查未完成：" .. CustomMapMarkDebugUtils.singleLine(err)
			end

			row.suspect = #row.reasons > 0
			stats.total = stats.total + 1

			if row.suspect then
				stats.suspect = stats.suspect + 1
			end

			if not row.areaChecked then
				stats.unchecked = stats.unchecked + 1
			end

			if row.suspect then
				rows[#rows + 1] = row
			end
		end
	end

	table.sort(rows, function(a, b)
		if a.sceneId ~= b.sceneId then
			return a.sceneId < b.sceneId
		end

		return a.genId < b.genId
	end)

	return rows, stats
end

function CustomMapMarkDebugUtils.formatRow(row)
	local candidates = {}

	for _, sceneId in ipairs(row.candidates) do
		candidates[#candidates + 1] = tostring(sceneId)
	end

	return PREFIX .. string.format("[疑似异常] 地图坐标=%s 大地图=%s 存档场景=%s genId=%s 名称=%q 图标=%s 原始坐标=%s 候选场景=%s 原因=%s 备注=%s", row.mapCoordinate or "无法还原", tostring(row.mapSceneId or "未知"), tostring(row.sceneId), tostring(row.genId), CustomMapMarkDebugUtils.singleLine(row.name or ""), tostring(row.icon), row.rawPosition or "无法读取", #candidates > 0 and table.concat(candidates, ",") or "无", #row.reasons > 0 and table.concat(row.reasons, "；") or "无", row.note or "无")
end

function CustomMapMarkDebugUtils.buildReport(player)
	if not player or not player.customMapMarkMap then
		return nil, "当前没有登录角色，或个人标记数据尚未同步。"
	end

	local rows, stats = CustomMapMarkDebugUtils.scan(player.customMapMarkMap)
	local lines = {
		PREFIX .. string.format("uid=%s 检查=%d 疑似异常=%d 归属未判定=%d", tostring(player.uid), stats.total, stats.suspect, stats.unchecked),
		PREFIX .. "仅列出可疑标记，地图坐标与大地图坐标栏一致；Y=0不等于错误；未校验实际地形高度，不会修复或删除。"
	}

	for _, row in ipairs(rows) do
		lines[#lines + 1] = CustomMapMarkDebugUtils.formatRow(row)
	end

	if stats.unchecked > 0 then
		lines[#lines + 1] = PREFIX .. "部分记录缺少可用板块边界数据，未判定其归属；未列出不代表已确认正常。"
	end

	return table.concat(lines, "\r\n") .. "\r\n", stats
end

function CustomMapMarkDebugUtils.writeReportToDesktop(uid, content)
	local system = CS.System
	local desktop = system.Environment.GetFolderPath(system.Environment.SpecialFolder.DesktopDirectory)

	if desktop == nil or desktop == "" then
		error("无法获取当前用户的桌面目录")
	end

	local fileUid = tostring(uid):gsub("[^%w_-]", "_")
	local baseName = string.format("CustomMapMarkCheck_%s_%s", fileUid, system.DateTime.Now:ToString("yyyyMMdd_HHmmss_fff"))
	local path = system.IO.Path.Combine(desktop, baseName .. ".txt")
	local suffix = 0

	while system.IO.File.Exists(path) do
		suffix = suffix + 1
		path = system.IO.Path.Combine(desktop, string.format("%s_%d.txt", baseName, suffix))
	end

	system.IO.File.WriteAllText(path, content, system.Text.UTF8Encoding(true))

	return path
end

function CustomMapMarkDebugUtils.exportToDesktop(player)
	local content, stats = CustomMapMarkDebugUtils.buildReport(player)

	if not content then
		return nil, stats
	end

	local ok, path = pcall(CustomMapMarkDebugUtils.writeReportToDesktop, player.uid, content)

	if not ok then
		return nil, "导出可疑标记失败：" .. CustomMapMarkDebugUtils.singleLine(path)
	end

	return path, stats
end

return CustomMapMarkDebugUtils
