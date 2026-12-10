-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\UIFrameChangeStat.lua

local File = require("Core.Common.File")
local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local TimerManager = require("Core.Timer.TimerManager")
local logger = LoggerManager.getLogger("UIFrameChangeStat")
local M = {
	maxPerFrame = 0,
	hiddenChanges = 0,
	visibleChanges = 0,
	totalChanges = 0,
	sampleCount = 0,
	frameIndex = 0,
	running = false,
	startedAt = 0,
	perFrame = {},
	frameMs = {},
	ctrl = {},
	ctrlOrder = {},
	canvasStat = {},
	panelStat = {},
	rects = {},
	rectMap = {},
	snap = {}
}
local DEFAULT_FRAMES = 600
local DEFAULT_INTERVAL = 1
local DEFAULT_PROGRESS_EVERY = 300
local REBUILD_EVERY = 60
local MAX_DEPTH = 48
local PANEL_SEGMENT = 4
local RECT_TYPE

local function getRectType()
	if RECT_TYPE == nil then
		RECT_TYPE = typeof(CS.UnityEngine.RectTransform)
	end

	return RECT_TYPE
end

local function nowSeconds()
	local ok, value = pcall(function()
		return CS.UnityEngine.Time.realtimeSinceStartup
	end)

	if ok and value ~= nil then
		return value
	end

	return os.clock()
end

local function collectCanvases(canvasFilter)
	local list = {}
	local ok, arr = pcall(function()
		return CS.UnityEngine.Object.FindObjectsOfType(typeof(CS.UnityEngine.Canvas))
	end)

	if not ok or arr == nil then
		logger:error("FindObjectsOfType(Canvas) failed: %s", tostring(arr))

		return list
	end

	local length = 0

	pcall(function()
		length = arr.Length
	end)

	for i = 0, length - 1 do
		local canvas = arr[i]

		if canvas ~= nil then
			local active = false
			local name = "?"

			pcall(function()
				active = canvas.isActiveAndEnabled
				name = canvas.name
			end)

			if active and (canvasFilter == nil or string.find(name, canvasFilter, 1, true) ~= nil) then
				list[#list + 1] = canvas
			end
		end
	end

	return list
end

local function buildPath(rt, canvasId)
	local names = {}
	local node = rt
	local depth = 0

	while node ~= nil and depth < MAX_DEPTH do
		local id = 0

		pcall(function()
			id = node:GetInstanceID()
		end)

		if id == 0 or id == canvasId then
			break
		end

		names[#names + 1] = node.name

		local parent

		pcall(function()
			parent = node.parent
		end)

		node = parent
		depth = depth + 1
	end

	local parts = {}

	for i = #names, 1, -1 do
		if #parts >= 12 then
			break
		end

		parts[#parts + 1] = names[i]
	end

	return table.concat(parts, "/")
end

local function panelOf(path, fallback)
	local index = 0

	for segment in string.gmatch(path, "[^/]+") do
		index = index + 1

		if index == PANEL_SEGMENT then
			return (string.gsub(segment, "%(Clone%)[%-%d]*$", ""))
		end
	end

	return fallback or "-"
end

local function buildCache()
	local opts = M.opts or {}
	local rects = {}
	local rectMap = {}
	local rectType = getRectType()
	local canvases = collectCanvases(opts.canvasFilter)

	for _, canvas in ipairs(canvases) do
		local canvasId = 0
		local canvasName = "?"

		pcall(function()
			canvasId = canvas:GetInstanceID()
			canvasName = canvas.name
		end)

		local ok, arr = pcall(function()
			return canvas:GetComponentsInChildren(rectType, true)
		end)

		if ok and arr ~= nil then
			local length = 0

			pcall(function()
				length = arr.Length
			end)

			for i = 0, length - 1 do
				local rt = arr[i]

				if rt ~= nil then
					local id = 0

					pcall(function()
						id = rt:GetInstanceID()
					end)

					if id ~= 0 and rectMap[id] == nil then
						local item = {
							path = "?",
							name = "?",
							panel = "-",
							id = id,
							rt = rt,
							canvas = canvasName
						}

						pcall(function()
							item.go = rt.gameObject
						end)
						pcall(function()
							item.name = rt.name
							item.path = buildPath(rt, canvasId)
						end)

						if item.path == "" then
							item.path = item.name
						end

						item.panel = panelOf(item.path, item.name)
						rectMap[id] = item
						rects[#rects + 1] = item
					end
				end
			end
		end
	end

	M.rects = rects
	M.rectMap = rectMap

	local snap = {}

	for i = 1, #rects do
		local id = rects[i].id

		if M.snap[id] ~= nil then
			snap[id] = M.snap[id]
		end
	end

	M.snap = snap
	M.rectCount = #rects

	return #rects
end

local function readSig(rt, go, wantScale, wantSibling)
	local pos = rt.anchoredPosition
	local size = rt.sizeDelta
	local sig = {
		px = pos.x,
		py = pos.y,
		sx = size.x,
		sy = size.y
	}

	if go ~= nil then
		sig.active = go.activeInHierarchy
	else
		local okActive, active = pcall(function()
			return rt.gameObject.activeInHierarchy
		end)

		sig.active = okActive and active or false
	end

	if wantScale then
		local scale = rt.localScale

		sig.sc = scale.x
	end

	if wantSibling then
		local okSib, sib = pcall(function()
			return rt:GetSiblingIndex()
		end)

		sig.sib = okSib and sib or 0
	end

	return sig
end

local function markChange(item, visible, dPos, dSize, dActive, dScale, dSib)
	local key = item.path
	local entry = M.ctrl[key]

	if entry == nil then
		entry = {
			active = 0,
			size = 0,
			pos = 0,
			changes = 0,
			visible = 0,
			scale = 0,
			sibling = 0,
			hidden = 0,
			instances = 0,
			lastFrame = -1,
			frames = 0,
			key = key,
			name = item.name,
			path = item.path,
			canvas = item.canvas,
			panel = item.panel,
			seenInstance = {}
		}
		M.ctrl[key] = entry
		M.ctrlOrder[#M.ctrlOrder + 1] = key
	end

	if not entry.seenInstance[item.id] then
		entry.seenInstance[item.id] = true
		entry.instances = entry.instances + 1
	end

	if entry.lastFrame ~= M.sampleCount then
		entry.lastFrame = M.sampleCount
		entry.frames = entry.frames + 1
	end

	entry.changes = entry.changes + 1

	if visible then
		entry.visible = entry.visible + 1
		M.visibleChanges = M.visibleChanges + 1
	else
		entry.hidden = entry.hidden + 1
		M.hiddenChanges = M.hiddenChanges + 1
	end

	if dPos then
		entry.pos = entry.pos + 1
	end

	if dSize then
		entry.size = entry.size + 1
	end

	if dActive then
		entry.active = entry.active + 1
	end

	if dScale then
		entry.scale = entry.scale + 1
	end

	if dSib then
		entry.sibling = entry.sibling + 1
	end

	local canvasEntry = M.canvasStat[item.canvas]

	if canvasEntry == nil then
		canvasEntry = {
			changes = 0
		}
		M.canvasStat[item.canvas] = canvasEntry
	end

	canvasEntry.changes = canvasEntry.changes + 1

	local panelEntry = M.panelStat[item.panel]

	if panelEntry == nil then
		panelEntry = {
			changes = 0
		}
		M.panelStat[item.panel] = panelEntry
	end

	panelEntry.changes = panelEntry.changes + 1
end

local function sampleFrame()
	local opts = M.opts or {}
	local wantScale = opts.scale == true
	local wantSibling = opts.sibling == true
	local rects = M.rects
	local snap = M.snap
	local changed = 0

	for i = 1, #rects do
		local item = rects[i]
		local rt = item.rt
		local ok, sig = pcall(readSig, rt, item.go, wantScale, wantSibling)

		if ok and sig ~= nil then
			local prev = snap[item.id]

			if prev == nil then
				snap[item.id] = sig
			else
				local dPos = sig.px ~= prev.px or sig.py ~= prev.py
				local dSize = sig.sx ~= prev.sx or sig.sy ~= prev.sy
				local dActive = sig.active ~= prev.active
				local dScale = wantScale and sig.sc ~= prev.sc or false
				local dSib = wantSibling and sig.sib ~= prev.sib or false

				if dPos or dSize or dActive or dScale or dSib then
					changed = changed + 1

					markChange(item, sig.active, dPos, dSize, dActive, dScale, dSib)
				end

				snap[item.id] = sig
			end
		end
	end

	M.sampleCount = M.sampleCount + 1
	M.totalChanges = M.totalChanges + changed
	M.perFrame[#M.perFrame + 1] = changed

	if changed > M.maxPerFrame then
		M.maxPerFrame = changed
	end

	return changed
end

local function percentile(sorted, ratio)
	local n = #sorted

	if n == 0 then
		return 0
	end

	local index = math.floor(n * ratio + 0.5)

	if index < 1 then
		index = 1
	end

	if n < index then
		index = n
	end

	return sorted[index]
end

local function propertyText(entry)
	local parts = {}

	if entry.pos > 0 then
		parts[#parts + 1] = string.format("位置%d", entry.pos)
	end

	if entry.size > 0 then
		parts[#parts + 1] = string.format("尺寸%d", entry.size)
	end

	if entry.active > 0 then
		parts[#parts + 1] = string.format("显隐%d", entry.active)
	end

	if entry.scale > 0 then
		parts[#parts + 1] = string.format("缩放%d", entry.scale)
	end

	if entry.sibling > 0 then
		parts[#parts + 1] = string.format("层级%d", entry.sibling)
	end

	if #parts == 0 then
		return "-"
	end

	return table.concat(parts, " ")
end

local function sortedStat(statTable)
	local list = {}

	for name, entry in pairs(statTable) do
		list[#list + 1] = {
			name = name,
			changes = entry.changes
		}
	end

	table.sort(list, function(a, b)
		return a.changes > b.changes
	end)

	return list
end

local function buildReport(topN)
	topN = topN or 20

	local lines = {}

	local function add(fmt, ...)
		lines[#lines + 1] = select("#", ...) > 0 and string.format(fmt, ...) or fmt
	end

	local frames = M.sampleCount
	local avg = frames > 0 and M.totalChanges / frames or 0
	local sorted = {}

	for i = 1, #M.perFrame do
		sorted[i] = M.perFrame[i]
	end

	table.sort(sorted)

	local costTotal = 0

	for i = 1, #M.frameMs do
		costTotal = costTotal + M.frameMs[i]
	end

	local costAvg = #M.frameMs > 0 and costTotal / #M.frameMs or 0
	local costMax = 0

	for i = 1, #M.frameMs do
		if costMax < M.frameMs[i] then
			costMax = M.frameMs[i]
		end
	end

	add("==== UI 每帧变更统计 ====")
	add("采样帧数: %d (间隔 %d) | 控件实例: %d | 控件路径: %d | 用时 %.1fs", frames, M.opts and M.opts.interval or 1, M.rectCount or 0, #M.ctrlOrder, nowSeconds() - (M.startedAt or nowSeconds()))
	add("采样开销: 平均 %.2f ms/帧 | 最大 %.2f ms/帧（这期间的低帧率不算数）", costAvg, costMax)
	add("每帧变更控件数: 平均 %.1f | P50 %d | P95 %d | 最大 %d | 累计 %d 次", avg, percentile(sorted, 0.5), percentile(sorted, 0.95), M.maxPerFrame, M.totalChanges)
	add("其中: 可见 %d 次 / 隐藏 %d 次", M.visibleChanges, M.hiddenChanges)

	local panels = sortedStat(M.panelStat)

	if #panels > 0 then
		add("")
		add("按面板聚合:")

		for i = 1, math.min(#panels, 8) do
			local entry = panels[i]
			local pct = M.totalChanges > 0 and entry.changes * 100 / M.totalChanges or 0

			add("  %-30s %7d 次  %5.1f%%", entry.name, entry.changes, pct)
		end
	end

	local canvases = sortedStat(M.canvasStat)

	if #canvases > 0 then
		add("")
		add("按 Canvas 聚合:")

		for i = 1, math.min(#canvases, 8) do
			local entry = canvases[i]
			local pct = M.totalChanges > 0 and entry.changes * 100 / M.totalChanges or 0

			add("  %-30s %7d 次  %5.1f%%", entry.name, entry.changes, pct)
		end
	end

	local list = {}

	for _, key in ipairs(M.ctrlOrder) do
		list[#list + 1] = M.ctrl[key]
	end

	table.sort(list, function(a, b)
		if a.frames == b.frames then
			return a.changes > b.changes
		end

		return a.frames > b.frames
	end)
	add("")
	add("TOP %d 控件（按「变更帧数」排序，同一路径多实例同帧只算 1 帧）:", topN)

	for i = 1, math.min(#list, topN) do
		local entry = list[i]
		local pct = frames > 0 and entry.frames * 100 / frames or 0
		local hiddenPct = entry.changes > 0 and entry.hidden * 100 / entry.changes or 0

		add("  %2d. %-40s %4d 帧 (%5.1f%%) | 次数 %6d | 隐藏 %5.1f%% | 实例 %d | %s", i, entry.name, entry.frames, pct, entry.changes, hiddenPct, entry.instances, propertyText(entry))
		add("      [面板] %s  [Canvas] %s", entry.panel, entry.canvas)
		add("      路径: %s", entry.path)
	end

	if #list == 0 then
		add("  (没有采到任何变化，确认采样期间 UI 是否在动)")
	end

	return table.concat(lines, "\n")
end

local function tick()
	if not M.running then
		return
	end

	M.frameIndex = M.frameIndex + 1

	if M.frameIndex == 1 or M.frameIndex % REBUILD_EVERY == 0 then
		local ok, count = pcall(buildCache)

		if not ok then
			logger:error("buildCache failed: %s", tostring(count))
		end
	end

	local interval = M.opts and M.opts.interval or 1

	if interval > 1 and M.frameIndex % interval ~= 0 then
		return
	end

	local beginSec = nowSeconds()
	local ok, changed = pcall(sampleFrame)
	local costMs = (nowSeconds() - beginSec) * 1000

	M.frameMs[#M.frameMs + 1] = costMs

	if not ok then
		logger:error("sampleFrame failed: %s", tostring(changed))
	end

	local maxFrames = M.opts and M.opts.frames or DEFAULT_FRAMES
	local progressEvery = M.opts and M.opts.progressEvery or DEFAULT_PROGRESS_EVERY

	if progressEvery > 0 and M.sampleCount > 0 and M.sampleCount % progressEvery == 0 then
		local avg = M.totalChanges / M.sampleCount
		local elapsed = nowSeconds() - (M.startedAt or nowSeconds())
		local progress = string.format("[UI帧变更] 进度 %d/%d 帧 | 已用 %.1fs | 平均 %.1f 个/帧 | 可见 %d / 隐藏 %d", M.sampleCount, maxFrames, elapsed, avg, M.visibleChanges, M.hiddenChanges)

		print(progress)

		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("%s", progress)
		end
	end

	if maxFrames <= M.sampleCount then
		M.stop()

		local text = buildReport(M.opts and M.opts.topN or 20)

		print(text)

		if LoggerManager.checkLogger(LoggerConst.INFO) then
			logger:info("%s", text)
		end
	end
end

function M.stop()
	if M.frameId ~= nil then
		pcall(TimerManager.delFrameCb, M.frameId)

		M.frameId = nil
	end

	M.running = false
end

function M.start(frames, interval)
	local opts

	if type(frames) == "table" then
		opts = frames
	else
		opts = {
			frames = frames,
			interval = interval
		}
	end

	opts.frames = tonumber(opts.frames) or DEFAULT_FRAMES
	opts.interval = tonumber(opts.interval) or DEFAULT_INTERVAL

	if opts.interval < 1 then
		opts.interval = 1
	end

	opts.topN = tonumber(opts.topN) or 20

	if opts.frames < 1 then
		opts.frames = DEFAULT_FRAMES
	end

	M.stop()
	M.reset()

	M.opts = opts
	M.running = true
	M.frameIndex = 0
	M.startedAt = nowSeconds()

	local ok, count = pcall(buildCache)

	if not ok then
		M.running = false

		local msg = string.format("UI 帧变更统计启动失败（缓存 UI 树失败）: %s", tostring(count))

		logger:error("%s", msg)

		return msg
	end

	M.frameId = TimerManager.addRepeatNextFrameCb(tick)

	local msg = string.format("开始统计 UI 每帧变更：%d 帧 / 间隔 %d 帧 / 缓存 %d 个 RectTransform", opts.frames, opts.interval, count or 0)

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("%s", msg)
	end

	return msg
end

function M.report(topN)
	local text = buildReport(topN or M.opts and M.opts.topN or 20)

	print(text)

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("%s", text)
	end

	return text
end

function M.finish(topN)
	M.stop()

	return M.report(topN)
end

function M.reset()
	M.frameIndex = 0
	M.sampleCount = 0
	M.totalChanges = 0
	M.visibleChanges = 0
	M.hiddenChanges = 0
	M.maxPerFrame = 0
	M.perFrame = {}
	M.frameMs = {}
	M.ctrl = {}
	M.ctrlOrder = {}
	M.canvasStat = {}
	M.panelStat = {}
	M.snap = {}
	M.startedAt = nowSeconds()
end

function M.status()
	return string.format("running=%s, 帧 %d/%d, 已采 %d 帧, 累计变更 %d", tostring(M.running), M.frameIndex, M.opts and M.opts.frames or 0, M.sampleCount, M.totalChanges)
end

local function fileExists(path)
	local fh = io.open(path, "r")

	if fh == nil then
		return false
	end

	fh:close()

	return true
end

local function buildExportPath(tag)
	local ok, dir = pcall(function()
		return CS.UnityEngine.Application.persistentDataPath
	end)

	if not ok or dir == nil then
		return nil
	end

	local stamp = os.date("%Y%m%d_%H%M%S")
	local base = string.format("ui_frame_change_stat_%s_%df_%di", stamp, M.sampleCount, M.opts and M.opts.interval or 1)

	if tag ~= nil and tag ~= "" then
		base = string.format("ui_frame_change_stat_%s_%s_%df_%di", stamp, tostring(tag), M.sampleCount, M.opts and M.opts.interval or 1)
	end

	local path = string.format("%s/%s.csv", dir, base)
	local index = 2

	while fileExists(path) do
		path = string.format("%s/%s_%d.csv", dir, base, index)
		index = index + 1
	end

	return path
end

function M.export(tag)
	local lines = {}

	lines[#lines + 1] = "name,panel,canvas,frames,changes,instances,hidden,visible,pos,size,active,scale,sibling,path"

	local list = {}

	for _, key in ipairs(M.ctrlOrder) do
		list[#list + 1] = M.ctrl[key]
	end

	table.sort(list, function(a, b)
		return a.frames > b.frames
	end)

	for i = 1, #list do
		local e = list[i]

		lines[#lines + 1] = string.format("%s,%s,%s,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%s", e.name, e.panel, e.canvas, e.frames, e.changes, e.instances, e.hidden, e.visible, e.pos, e.size, e.active, e.scale, e.sibling, e.path)
	end

	local path = buildExportPath(tag)

	if path == nil then
		return "拿不到 persistentDataPath，导出失败"
	end

	local okWrite, err = pcall(File.writePath, path, table.concat(lines, "\n"))

	if not okWrite then
		return string.format("导出失败: %s", tostring(err))
	end

	local msg = "已导出: " .. path

	if LoggerManager.checkLogger(LoggerConst.INFO) then
		logger:info("%s", msg)
	end

	return msg
end

return M
