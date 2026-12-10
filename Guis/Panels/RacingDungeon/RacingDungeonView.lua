-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\RacingDungeon\\RacingDungeonView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local Time = require("Core.Common.Time")
local UIUtils = CS.FunPlus.WorldX.Utils.UIUtils
local RacingDungeonView = Class.LightClass("RacingDungeonView", UIView)

function RacingDungeonView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.countDownSingleUContainer = self.objectReference:GetRefValue("countDownSingleUContainer")
	self.countDownDungeonUContainer = self.objectReference:GetRefValue("countDownDungeonUContainer")
	self.beginContainerUContainer = self.objectReference:GetRefValue("beginContainerUContainer")
	self.finishContainerUContainer = self.objectReference:GetRefValue("finishContainerUContainer")
	self.container = self.objectReference:GetRefValue("container")
end

function RacingDungeonView:registerObjects()
	return
end

function RacingDungeonView:initView()
	self.loadingContainers = {}

	self.countDownSingleUContainer:SetActive(false)
	self.countDownDungeonUContainer:SetActive(false)
	self.beginContainerUContainer:SetActive(false)
	self.finishContainerUContainer:SetActive(false)
end

function RacingDungeonView:selectContent(container)
	if self.activeContainer == container then
		return false
	end

	self.activeContainer = container

	self.countDownSingleUContainer:SetActive(container == self.countDownDungeonUContainer)
	self.countDownDungeonUContainer:SetActive(false)
	self.beginContainerUContainer:SetActive(false)
	self.finishContainerUContainer:SetActive(false)

	return true
end

function RacingDungeonView:loadContent(ctrl, container, onLoaded)
	if self.loadingContainers[container] then
		return
	end

	self.loadingContainers[container] = true

	container:LoadDefaultUrlManually(function(content)
		self.loadingContainers[container] = nil

		if self._destroyed or not ctrl._isOpen or ctrl.view ~= self or IsNil(content) then
			return
		end

		onLoaded(ctrl, content)
	end)
end

function RacingDungeonView:showCountDown(ctrl, duration)
	local container = self.countDownDungeonUContainer
	local changed = self:selectContent(container)

	if not changed and NotNil(container.content) then
		return
	end

	if changed then
		self.countDownStartTime = Time.realSecondCache
		self.countDownDuration = duration
	end

	self:loadContent(ctrl, container, RacingDungeonView.onCountDownContentLoaded)
end

function RacingDungeonView.onCountDownContentLoaded(ctrl, content)
	local view = ctrl.view
	local container = view.countDownDungeonUContainer

	if view.activeContainer ~= container then
		return
	end

	local elapsed = math.max(0, Time.realSecondCache - view.countDownStartTime)

	if elapsed >= view.countDownDuration then
		return
	end

	local objectReference = content:GetComponent("ObjectReference")
	local animation = objectReference:GetRefValue("countTimeAnimation")

	if elapsed >= animation.clip.length then
		return
	end

	container:SetActive(true)
	animation:Stop()

	local clipName = animation.clip.name

	if UIUtils.PlayAnimation(animation, clipName) then
		animation:get_Item(clipName).time = elapsed

		animation:Sample()
	end
end

function RacingDungeonView:bindBeginContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.countDownText = objectReference:GetRefValue("countDownText")
	self.evaluateWidget = objectReference:GetRefValue("evaluateWidget")
	self.beginAnimation = objectReference:GetRefValue("beginAnimation")
	self.evaluateAnimation = objectReference:GetRefValue("evaluateAnimation")
end

function RacingDungeonView:showBeginContent()
	self.beginContainerUContainer:SetActive(true)
	self.beginAnimation:Stop()
	UIUtils.PlayAnimation(self.beginAnimation, self.beginAnimation.clip.name)
	self.evaluateAnimation:Stop()
	UIUtils.PlayAnimation(self.evaluateAnimation, "VX_Pb_RacingDungeon_Evaluate_B_In")
end

function RacingDungeonView:bindFinishContent(content)
	local objectReference = content:GetComponent("ObjectReference")

	self.finishWidget = content
	self.resultText1 = objectReference:GetRefValue("resultText1")
	self.resultText2 = objectReference:GetRefValue("resultText2")
	self.resultText3 = objectReference:GetRefValue("resultText3")
	self.finishAnimation = objectReference:GetRefValue("finishAnimation")
end

function RacingDungeonView:showFinishContent()
	if self.finishContainerUContainer.gameObject.activeSelf then
		return
	end

	self.finishContainerUContainer:SetActive(true)
	self.finishAnimation:Stop()
	UIUtils.PlayAnimation(self.finishAnimation, self.finishAnimation.clip.name)
end

return RacingDungeonView
