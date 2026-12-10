-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseComponent\\FocusFrameUIComponent.lua

local Class = require("Core.Framework.Class")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientConst = require("Const.ClientConst")
local CharacterStateConst = require("Common.Const.CharacterStateConst")
local InputCommand = require("GameApp.Input.InputCommand")
local FocusFrameUIComponent = Class.LightClass("FocusFrameUIComponent", HudBaseComponent)

FocusFrameUIComponent.messages = {}

function FocusFrameUIComponent:findObjects()
	return
end

function FocusFrameUIComponent:initView()
	self:onTeammateViewChange()
end

function FocusFrameUIComponent:onTeammateViewChange()
	local visible = pg.me ~= nil and pg.me.inTeammateView == true

	if not self.transform then
		if visible then
			self:tryShowComponent()
		end

		return
	end

	LuaUIUtils.setUIViewVisible(self.transform.gameObject, visible)
end

return FocusFrameUIComponent
