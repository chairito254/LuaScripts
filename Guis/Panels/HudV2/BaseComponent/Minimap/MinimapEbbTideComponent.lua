-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\Minimap\\MinimapEbbTideComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local Const = require("Common.Const.Const")
local Time = require("Core.Common.Time")
local DiGongConfigData = require("Data.digong_config_data")
local SysConfigData = require("Data.sys_config_data")
local MessageName = require("Const.MessageName")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ADD_ANIMATION = "VX_Node_Hud_Crystal_State_Time_New_In"
local BEAD_ANIMATION = "VX_Node_Hud_Crystal_State_Item_In"
local FINISH_ANIMATION = "VX_Node_Hud_Crystal_State_Time_Finish"

local function finishAnimation(widget, clipName, forceSample)
	if IsNil(widget) or IsNil(widget.anim) then
		return
	end

	local animation = widget.anim
	local clip = animation:GetClip(clipName)

	if NotNil(clip) and (forceSample or animation:IsPlaying(clipName)) then
		animation:Stop(clipName)
		clip:SampleAnimation(animation.gameObject, clip.length)
	end
end

local MinimapEbbTideComponent = Class.LightClass("MinimapEbbTideComponent", UIComponent)

MinimapEbbTideComponent.messages = {
	[MessageName.SCENE_LOADED] = {
		"refreshInitialState",
		true
	},
	[MessageName.ROB_EGG_EBB_TIDE_CHANGED] = {
		"refresh",
		true
	},
	[MessageName.PLAYER_DESTROY] = {
		"hideTide",
		true
	}
}

function MinimapEbbTideComponent:findObjects()
	self.container = self.ctrl.crystalTimeContainer
end

function MinimapEbbTideComponent:initView()
	self:refreshInitialState()
	self:startTimer(function()
		self:refresh()
	end, 1, true)
end

function MinimapEbbTideComponent:onShow()
	self:refreshInitialState()
end

function MinimapEbbTideComponent:refreshInitialState()
	self:resetBeadAnimation()

	self.lastRemaining = nil
	self.lastTriggered = nil

	self:refresh()
end

function MinimapEbbTideComponent:onHide()
	self:resetBeadAnimation()
end

function MinimapEbbTideComponent:onVisibleChange(visible)
	self.parentVisible = visible

	if visible then
		self:refreshInitialState()
	else
		self:resetBeadAnimation()
	end
end

function MinimapEbbTideComponent:isBeadUIVisible()
	if self.parentVisible == false or not self:checkUIShow() or NotNil(self.gameObject) and not self.gameObject.activeInHierarchy then
		return false
	end

	local owner = self.ctrl

	while owner do
		if owner.layoutVisible == false then
			return false
		end

		if not owner.ctrl then
			return owner:checkUIVisible() == true
		end

		owner = owner.ctrl
	end

	return false
end

function MinimapEbbTideComponent:cancelBeadBatch()
	self.beadBatch = nil

	self:killTimer(self.beadTimer)

	self.beadTimer = nil

	finishAnimation(self.content, ADD_ANIMATION)

	if self.beadItems then
		for _, item in ipairs(self.beadItems) do
			finishAnimation(item, BEAD_ANIMATION)
		end
	end
end

function MinimapEbbTideComponent:resetBeadAnimation()
	self:cancelBeadBatch()

	self.beadSpace = nil
	self.targetBeadCount = nil
	self.lastBeadCount = nil
end

function MinimapEbbTideComponent:getTideSpace()
	local space = pg.me and pg.me.space

	if not space or space.spaceType ~= Const.SPACE_TYPE_ROBEGG_UNDERGROUND then
		return
	end

	local cfg = DiGongConfigData[space.sceneId]

	if cfg and cfg.tideOn == 1 and (space.tideBeginTime or 0) > 0 then
		return space
	end
end

function MinimapEbbTideComponent:hideTide()
	self:resetBeadAnimation()

	local loading = self.loading

	self.loading = false
	self.loadingSpace = nil

	if NotNil(self.container) then
		if loading then
			self.container:DestroyContent()
		end

		self.container:SetActive(false)
	end
end

function MinimapEbbTideComponent:refresh()
	local container = self.container

	if IsNil(container) then
		return
	end

	local space = self:getTideSpace()

	if not space then
		self:hideTide()

		return
	end

	if self.loading and self.loadingSpace ~= space then
		self:hideTide()
	end

	container:SetActive(true)

	if NotNil(self.content) and container.content == self.content then
		self:refreshContent(space)
		self.content.gameObject:SetActiveEx(true)

		return
	end

	if self.loading then
		return
	end

	local request = {}

	self.loading = request
	self.loadingSpace = space

	local view = self.view

	container:LoadDefaultUrlManually(function(content)
		if self.loading ~= request then
			return
		end

		self.loading = false
		self.loadingSpace = nil

		if self.view ~= view or not view or view._destroyed or self.container ~= container or IsNil(container) then
			return
		end

		if self:getTideSpace() ~= space then
			self:hideTide()

			return
		end

		if IsNil(content) or container.content ~= content then
			return
		end

		self:resetBeadAnimation()

		self.content = content

		local refs = content:GetComponent("ObjectReference")

		self.titleTxt = refs:GetRefValue("titleTxt")
		self.timeTxt = refs:GetRefValue("timeTxt")
		self.beadItems = {
			refs:GetRefValue("bead1UButton"),
			refs:GetRefValue("bead2UButton"),
			refs:GetRefValue("bead3UButton"),
			refs:GetRefValue("bead4UButton")
		}
		self.finishWidget = refs:GetRefValue("finishUWidget")
		self.lastRemaining = nil
		self.lastTriggered = nil

		self:refreshContent(space)
		content.gameObject:SetActiveEx(true)
	end)
end

function MinimapEbbTideComponent:refreshContent(space)
	local initializing = self.beadSpace ~= space or self.lastBeadCount == nil
	local endTime = space.tideBeginTime + SysConfigData.grabegg_tide_countdown - (space.tideBeadCurNum or 0) * SysConfigData.grabegg_tide_item_speed
	local remaining = math.max(0, math.ceil(endTime - Time.secondCache))
	local triggered = remaining == 0

	if initializing or self.lastTriggered ~= triggered then
		local silent = initializing or not self:isBeadUIVisible()

		self.content:TryChangePage("FinshResult", triggered and 1 or 0, silent, true, not silent)

		if silent then
			finishAnimation(self.finishWidget, FINISH_ANIMATION, triggered)
		end

		ClientTextUtils.setText(self.titleTxt, pg.getGameString(triggered and "GRAB_EGG_TIDE_STATE_1" or "GRAB_EGG_TIDE_STATE_0"))

		self.lastTriggered = triggered
	end

	if self.lastRemaining ~= remaining then
		self.timeTxt:SetActive(remaining > 0)
		ClientTextUtils.setText(self.timeTxt, remaining > 0 and string.format("%d:%02d", math.floor(remaining / 60), remaining % 60) or "")

		self.lastRemaining = remaining
	end

	self:refreshBeads(space, triggered)
end

function MinimapEbbTideComponent:setDisplayedBeadCount(beadCount, animateAdded)
	if self.lastBeadCount ~= beadCount then
		for i, item in ipairs(self.beadItems) do
			local playAddAnimation = animateAdded == true and self.lastBeadCount ~= nil and i > self.lastBeadCount and i <= beadCount

			item:TryChangePage("State", i <= beadCount and 1 or 0, not playAddAnimation)

			if playAddAnimation then
				item:InvokeCallback(CS.XGUI.EInvokeTime.Custom1)
			end
		end

		self.lastBeadCount = beadCount
	end
end

function MinimapEbbTideComponent:refreshBeads(space, triggered)
	local maxBeads = SysConfigData.grabegg_tide_item_amount_usemax
	local beadCount = math.min(maxBeads, math.max(0, space.tideBeadCurNum or 0))

	if self.beadSpace ~= space or self.lastBeadCount == nil or triggered or not self:isBeadUIVisible() or self.targetBeadCount and beadCount < self.targetBeadCount then
		self:cancelBeadBatch()

		self.beadSpace = space
		self.targetBeadCount = beadCount

		self:setDisplayedBeadCount(beadCount)

		return
	end

	self.targetBeadCount = beadCount

	if self.beadBatch or beadCount <= self.lastBeadCount then
		return
	end

	local batch = {
		content = self.content,
		space = space,
		count = beadCount
	}

	self.beadBatch = batch
	self.beadTimer = self:startTimer(function()
		if not self:isBeadBatchValid(batch) then
			return
		end

		self:killTimer(self.beadTimer)

		self.beadTimer = nil

		self:refreshContent(space)

		if self.beadBatch ~= batch then
			return
		end

		self:setDisplayedBeadCount(batch.count, true)

		batch.countApplied = true

		self:finishBeadBatch(batch)
	end, 0.5)

	batch.content:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.Custom1, function()
		if not self:isBeadBatchValid(batch) then
			return
		end

		batch.animationFinished = true

		self:finishBeadBatch(batch)
	end)
end

function MinimapEbbTideComponent:isBeadBatchValid(batch)
	if self.beadBatch ~= batch then
		return false
	end

	if not self.view or self.view._destroyed or IsNil(batch.content) or self.content ~= batch.content or IsNil(self.container) or self.container.content ~= batch.content or self:getTideSpace() ~= batch.space or not self:isBeadUIVisible() then
		self:resetBeadAnimation()

		return false
	end

	return true
end

function MinimapEbbTideComponent:finishBeadBatch(batch)
	if self.beadBatch ~= batch or not batch.countApplied or not batch.animationFinished then
		return
	end

	self.beadBatch = nil

	self:refreshContent(batch.space)
end

function MinimapEbbTideComponent:onDestroy()
	self:hideTide()

	self.container = nil
	self.content = nil
	self.titleTxt = nil
	self.timeTxt = nil
	self.beadItems = nil
	self.finishWidget = nil
end

return MinimapEbbTideComponent
