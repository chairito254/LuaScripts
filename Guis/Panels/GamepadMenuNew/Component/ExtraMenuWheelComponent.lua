-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\GamepadMenuNew\\Component\\ExtraMenuWheelComponent.lua

local Class = require("Core.Framework.Class")
local MenuWheelComponent = require("Guis.Panels.GamepadMenuNew.Component.MenuWheelComponent")
local GamepadMenuItemData = require("Data.gamepad_menu_item_fun_data")
local GamepadMenuItemOrderData = require("Data.gamepad_menu_item_order_data")
local FuncMenuData = require("Data.func_menu_data")
local LuaUIUtils = require("Utils.LuaUIUtils")
local UIConst = require("Const.UIConst")
local ExtraMenuWheelComponent = Class.LightClass("ExtraMenuWheelComponent", MenuWheelComponent)

function ExtraMenuWheelComponent:initView()
	MenuWheelComponent.initView(self)

	self.wheelId = 3
	self.titleKey = "EXTRA_FUNCTION_WHEEL"
end

function ExtraMenuWheelComponent:prepareMenu()
	self.listData = self:getFunctionButtonByScene()
	self.areaNum = #self.listData <= 4 and 4 or 8
end

function ExtraMenuWheelComponent:getFunctionButtonByScene()
	if pg.global.ui:checkUIOpen(UIConst.UI_ID_PHOTO) then
		return {}
	end

	local sceneId = pg.me.space.sceneId
	local orderData = GamepadMenuItemOrderData[sceneId]

	if not orderData then
		local config = FuncMenuData[self:getCurConfigId()]

		if config.mode == 1 or config.mode == 3 then
			orderData = GamepadMenuItemOrderData[0]
		end
	end

	local listData = {}

	if orderData then
		for funIndex = 1, 10 do
			local key = orderData["secondWheelFunction" .. funIndex]

			if key and self:_checkExtraCondition(key) then
				listData[#listData + 1] = {
					funcKey = key,
					name = pg.getLocalizationText(GamepadMenuItemData[key].name),
					icon = LuaUIUtils.getFuncHudIcon(key, GamepadMenuItemData[key].icon),
					btnClickFunc = function()
						self:handleSelect(key)
					end
				}
			end
		end
	end

	return listData
end

return ExtraMenuWheelComponent
