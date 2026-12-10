-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\HudRecommendGesture.lua

local Class = require("Core.Framework.Class")
local logger = require("Core.Log.LoggerManager").getLogger("HudRecommendGesture")
local HudRecommendGesture = Class.LightClass("HudRecommendGesture")

function HudRecommendGesture:ctor(container)
	if IsNil(container) then
		error("HUD Emoticon ObjectReference is missing emoRecommendUContainer")
	end

	self.container = container
	self.version = 0
	self.data = nil
	self.loading = nil
	self.content = nil
	self.icon = nil
	self.button = nil
	self.hiding = false
end

function HudRecommendGesture:show(data)
	if IsNil(self.container) then
		return
	end

	self.version = self.version + 1
	self.data = data

	if self.container:CheckURLLoaded() then
		self:showContent(self.container.content)

		return
	end

	if self.loading then
		return
	end

	local version = self.version

	self.loading = version

	self.container:LoadDefaultUrlManually(function(content)
		if self.loading ~= version or IsNil(self.container) then
			return
		end

		self.loading = nil

		if IsNil(content) then
			return
		end

		self:showContent(content)
	end)
end

function HudRecommendGesture:showContent(content)
	if self.content ~= content then
		local objectReference = content:GetComponent("ObjectReference")
		local icon = objectReference and objectReference:GetRefValue("iconUImage")
		local button = objectReference and objectReference:GetRefValue("btnPoseUButton")

		if IsNil(icon) or IsNil(button) then
			logger:error("HUD recommended gesture is missing iconUImage or btnPoseUButton, url: ", self.container.defaultUrl)

			return
		end

		self.content = content
		self.icon = icon
		self.button = button

		function button.luaClick()
			self:onClick()
		end
	end

	self.icon.url = self.data.icon

	self.button.gameObject:SetActiveEx(true)

	local replay = self.hiding

	self.hiding = false

	self.container:SetActive(true)

	if replay then
		content:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	end
end

function HudRecommendGesture:onClick()
	local data = self.data

	if not data then
		return
	end

	if data.func then
		data.func()
	end

	self:hide()
end

function HudRecommendGesture:hide(instant)
	self.data = nil

	if self.hiding and not instant then
		return
	end

	self.version = self.version + 1

	local container = self.container

	if IsNil(container) then
		return
	end

	if self.loading then
		self.loading = nil

		container:DestroyContent()
	end

	if not IsNil(self.button) then
		self.button.gameObject:SetActiveEx(false)
	end

	if instant or IsNil(self.content) or not container.gameObject.activeInHierarchy then
		self.hiding = false

		container:SetActive(false)

		return
	end

	self.hiding = true

	local version = self.version

	self.content:InvokeCallbackWithCallback(CS.XGUI.EInvokeTime.User1, function()
		if self.version ~= version or IsNil(self.container) then
			return
		end

		self.hiding = false

		container:SetActive(false)
	end)
end

function HudRecommendGesture:destroy()
	self:hide(true)

	if not IsNil(self.button) then
		self.button.luaClick = nil
	end

	self.container = nil
	self.content = nil
	self.icon = nil
	self.button = nil
end

return HudRecommendGesture
