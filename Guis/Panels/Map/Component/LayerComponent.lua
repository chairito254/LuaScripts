-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Map\\Component\\LayerComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local ClientTextUtils = require("Utils.ClientTextUtils")
local LayerComponent = Class.LightClass("LayerComponent", UIComponent)

function LayerComponent:findObjects()
	self.listMapLayerUList = self.view.listMapLayerUList
	self.contentUWidget = self.view.contentUWidget
end

function LayerComponent:initView()
	function self.listMapLayerUList.luaRenderItem(button, index, data)
		self:renderLayerListITem(button, index, data)
	end
end

function LayerComponent:restore(sceneId)
	local layer = pg.game.map:getMapLayerData(sceneId)

	self:showLayers(self.model:getLayerData(layer[1], layer[2]), layer)
end

function LayerComponent:previewMark(mark)
	local rows, layer = self.model:getMarkLayerList(mark)

	self:showLayers(rows, layer)
end

function LayerComponent:showLayers(rows, layer)
	self.listData = rows

	self.ctrl:changeMapLayerTemporary(layer)

	for _, row in ipairs(rows) do
		if row.layerData[2] == layer[2] and row.levelIndex == layer[3] then
			row.layerData = layer
		end
	end

	function self.listMapLayerUList.luaFinishRender(list)
		local current = self.ctrl.mapLayerData
		local buttons = list:GetAllButtons()

		for i = 0, buttons.Length - 1 do
			local button = buttons[i]
			local data = button.dataFromUList.layerData

			button.isSelected = data[2] == current[2] and data[3] == current[3]

			if button.isSelected then
				list:SetUListSwitchCurrentIndex(i)
			end
		end
	end

	self.contentUWidget:InvokeCallback(#rows > 0 and CS.XGUI.EInvokeTime.User1 or CS.XGUI.EInvokeTime.User2)
	self.listMapLayerUList:SetList(rows)
end

function LayerComponent:renderLayerListITem(button, index, data)
	button.name = string.format("%s%s", data.layerData[2], data.levelIndex)

	local objectReference = button:GetComponent("ObjectReference")
	local txtNameUSDFText = objectReference:GetRefValue("txtNameUSDFText")
	local lineUImage = objectReference:GetRefValue("lineUImage")
	local iconSelUImage = objectReference:GetRefValue("iconSelUImage")
	local iconUnselUImage = objectReference:GetRefValue("iconUnselUImage")

	ClientTextUtils.setText(txtNameUSDFText, data.totalDesc)

	iconSelUImage.url = data.icon
	iconUnselUImage.url = data.deIcon

	lineUImage.gameObject:SetActiveEx(true)

	if #self.listData == index + 1 then
		lineUImage.gameObject:SetActiveEx(false)
	end

	function button.luaClick()
		self:selectBtn(button)
		self.ctrl:changeMapLayerTemporary(data.layerData)
	end
end

function LayerComponent:selectBtn(btn)
	local btns = self.listMapLayerUList:GetAllButtons()

	for i = 0, btns.Length - 1 do
		btns[i].isSelected = false

		if btns[i] == btn then
			btns[i].isSelected = true
		end
	end
end

function LayerComponent:destroy()
	return
end

function LayerComponent:onDestroy()
	self:destroy()
	UIComponent.onDestroy(self)
end

return LayerComponent
