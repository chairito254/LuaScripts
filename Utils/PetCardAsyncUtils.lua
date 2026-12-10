-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\PetCardAsyncUtils.lua

local ClientTextUtils = require("Utils.ClientTextUtils")
local UIContainerAsyncUtils = require("Utils.UIContainerAsyncUtils")
local PetCardAsyncUtils = {}

function PetCardAsyncUtils.loadContent(container, isValid, onReady)
	UIContainerAsyncUtils.load(container, nil, isValid, onReady)
end

function PetCardAsyncUtils.renderCP(container, value, elementNames, isValid)
	local LuaUIUtils = require("Utils.LuaUIUtils")

	PetCardAsyncUtils.loadContent(container, isValid, function(content)
		local refs = content:GetComponent("ObjectReference")

		ClientTextUtils.setText(refs:GetRefValue("numCPUSDFText"), value)
		content.gameObject:SetActiveEx(#elementNames > 0)

		if #elementNames == 1 then
			content:TryChangePage("DetailState", 0)
			LuaUIUtils.setElementButtonNew(refs:GetRefValue("singleElement"), elementNames[1].element)
		elseif #elementNames > 1 then
			content:TryChangePage("DetailState", 1)
			LuaUIUtils.setElementButtonNew(refs:GetRefValue("doubleElement1"), elementNames[1].element)
			LuaUIUtils.setElementButtonNew(refs:GetRefValue("doubleElement2"), elementNames[2].element)
		end
	end)
end

function PetCardAsyncUtils.renderExploreSkillItem(button, index, data)
	button:TryChangePage("Char", data.index - 1)
	button:TryChangePage("Quality", data.quality)
end

function PetCardAsyncUtils.hideContent(container)
	UIContainerAsyncUtils.hide(container)
end

function PetCardAsyncUtils.hideExploreSkills(container)
	PetCardAsyncUtils.hideContent(container)
end

function PetCardAsyncUtils.renderExploreSkills(container, items, show, isValid)
	if not show then
		if IsNil(container) or not isValid() then
			return
		end

		PetCardAsyncUtils.hideExploreSkills(container)

		return
	end

	PetCardAsyncUtils.loadContent(container, isValid, function(content)
		local list = content:GetComponent("UList")

		list.luaRenderItem = PetCardAsyncUtils.renderExploreSkillItem

		content.gameObject:SetActiveEx(show)

		if show then
			list:SetList(items)
		end
	end)
end

return PetCardAsyncUtils
