-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\HudV2\\BaseLayoutComponent\\BaseMUComponent.lua

local Class = require("Core.Framework.Class")
local HudSplicingCfg = require("Guis.Panels.HudV2.HudSplicingCfg")
local HudBaseComponent = require("Guis.Panels.HudV2.HudBaseComponent")
local MessageName = require("Const.MessageName")
local BaseMUComponent = Class.LightClass("BaseMUComponent", HudBaseComponent)

BaseMUComponent.messages = {
	[MessageName.ADD_NEW_CHAT_MESSAGE] = {
		"onNewChatMessage",
		true
	}
}

function BaseMUComponent:bindComponent()
	self.chatBullet = self:getBaseComponentCls(HudSplicingCfg.componentName.chatBullet).new(self, nil, {
		compName = HudSplicingCfg.componentName.chatBullet
	})
end

function BaseMUComponent:onNewChatMessage(info)
	self.chatBullet:addNewChatMessage(info)
end

function BaseMUComponent:onDestroy()
	HudBaseComponent.onDestroy(self)
end

return BaseMUComponent
