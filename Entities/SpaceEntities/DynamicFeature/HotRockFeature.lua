-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\DynamicFeature\\HotRockFeature.lua

local Class = require("Core.Framework.Class")
local Time = require("Core.Common.Time")
local iFeature = require("Entities.SpaceEntities.DynamicFeature.iFeature")
local HotRockFeature = Class.LiteClass("HotRockFeature", iFeature)

function HotRockFeature:init(master, data)
	HotRockFeature.super.init(self, master, data)

	self.segment = data.segment
end

function HotRockFeature:onEnterSpace()
	self.active = true

	self:refreshScale()
end

function HotRockFeature:onMasterModelLoaded()
	self:refreshScale()
end

function HotRockFeature:FM_SC_HotRockSegment(segment)
	self.segment = segment

	self:refreshScale()
end

function HotRockFeature:refreshScale()
	if not self.active or not self.master.isModelLoaded then
		return
	end

	local segment = self.segment
	local now = Time.getSecondUTC()
	local scale = segment.endScale

	if now < segment.endTime and segment.endTime > segment.startTime then
		local progress = math.max(0, (now - segment.startTime) / (segment.endTime - segment.startTime))

		scale = segment.startScale + (segment.endScale - segment.startScale) * progress

		if not self.timer then
			self.timer = self.master:addRepeatTimer(0.03333333333333333, function()
				self:refreshScale()
			end)
		end
	else
		self:stopTimer()
	end

	self.master:setEnvObjScaleRatio(scale)
end

function HotRockFeature:stopTimer()
	if self.timer then
		self.master:removeTimer(self.timer)

		self.timer = nil
	end
end

function HotRockFeature:onLeaveSpace()
	self.active = false

	self:stopTimer()
	self.master:setEnvObjScaleRatio(nil)
end

return HotRockFeature
