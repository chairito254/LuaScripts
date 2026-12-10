-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GrabEggsPastSeasons\\GrabEggsPastSeasonsView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local GrabEggsPastSeasonsView = Class.LightClass("GrabEggsPastSeasonsView", UIView)

function GrabEggsPastSeasonsView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.seasonUList = objectReference:GetRefValue("seasonUList")
	self.progressUProgress = objectReference:GetRefValue("progressUProgress")
	self.pointUList = objectReference:GetRefValue("pointUList")
	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.titleUSDFText = objectReference:GetRefValue("titleUSDFText")
end

function GrabEggsPastSeasonsView:registerObjects()
	return
end

function GrabEggsPastSeasonsView:initView()
	return
end

function GrabEggsPastSeasonsView:refreshTimeline(cards)
	local points = self.pointUList
	local list = self.seasonUList

	if points then
		local hasFirst, first = list:TryGetChildAt(0)
		local hasSecond, second = list:TryGetChildAt(1)

		if hasFirst and hasSecond then
			local parent = points.rectTransform.parent
			local firstX = parent:InverseTransformPoint(first.rectTransform.position).x
			local secondX = parent:InverseTransformPoint(second.rectTransform.position).x
			local pointWidth = points:GetTemplateItem(0):GetTargetWidth()

			points.colSpacing = math.max(0, math.floor(secondX - firstX - pointWidth + 0.5))
		end

		points:SetList(cards)
	end

	self.timelineEndIndex = nil

	for index = #cards, 1, -1 do
		if cards[index].isOpened then
			self.timelineEndIndex = index - 1

			break
		end
	end

	self:syncTimelineScroll()
end

function GrabEggsPastSeasonsView:syncTimelineScroll()
	local points = self.pointUList
	local progress = self.progressUProgress

	if not points or not progress then
		return
	end

	local hasCard, card = self.seasonUList:TryGetChildAt(0)
	local hasPoint, point = points:TryGetChildAt(0)

	if hasCard and hasPoint then
		local rect = points.rectTransform
		local parent = rect.parent
		local cardX = parent:InverseTransformPoint(card.rectTransform.position).x
		local pointX = parent:InverseTransformPoint(point.rectTransform.position).x
		local delta = cardX - pointX

		if math.abs(delta) > 0.001 then
			local position = rect.anchoredPosition

			rect.anchoredPosition = CS.UnityEngine.Vector2(position.x + delta, position.y)
		end
	end

	local bar = progress.rectTransform
	local rect = bar.rect
	local value = 0

	if self.timelineEndIndex ~= nil and rect.width > 0 then
		local found, endPoint = points:TryGetChildAt(self.timelineEndIndex)

		if found then
			local x = bar:InverseTransformPoint(endPoint.rectTransform.position).x

			value = math.max(0, math.min(1, (x - rect.xMin) / rect.width))
		end
	end

	progress.normalizedValue = value
end

return GrabEggsPastSeasonsView
