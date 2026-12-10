-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioImport\\PhotographyStudioImportView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local PhotographyStudioImportView = Class.LightClass("PhotographyStudioImportView", UIView)

function PhotographyStudioImportView:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnBackUButton = objectReference:GetRefValue("btnBackUButton")
	self.titleTxtUBaseText = objectReference:GetRefValue("titleTxtUBaseText")
	self.listItemUList = objectReference:GetRefValue("listItemUList")
	self.listCurrencyUList = objectReference:GetRefValue("listCurrencyUList")
	self.nodePlanUContainer = objectReference:GetRefValue("nodePlanUContainer")
	self.nodeShoppingUContainer = objectReference:GetRefValue("nodeShoppingUContainer")
	self.dIYPreviewRootRectTransform = objectReference:GetRefValue("dIYPreviewRootRectTransform")
end

function PhotographyStudioImportView:initView()
	return
end

return PhotographyStudioImportView
