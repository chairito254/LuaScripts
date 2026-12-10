-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LuaUIUtils\\UIPetHeadAddonUtils.lua

local EMPTY_TABLE = require("Core.Common.EmptyTable")
local AbilityConst = require("Common.Const.AbilityConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local PetCardAsyncUtils = require("Utils.PetCardAsyncUtils")

return function(LuaUIUtils)
	function LuaUIUtils.loadPetHeadAddon(button, data, container, show, options, onReady, useLoadedContent)
		options = options or EMPTY_TABLE

		if options.detachedPetHead and not options.addonIsValid then
			error("Detached pet head add-ons require an owner validity callback")
		end

		local component = options.addonComponent
		local owner = options.addonOwner or component and component.ctrl
		local view = owner and owner.view
		local rowData = options.addonRowData or data

		local function isCurrent()
			if IsNil(button) or data.isEmpty then
				return false
			end

			if not options.detachedPetHead and button.dataFromUList ~= rowData then
				return false
			end

			if owner and (not owner._isOpen or owner.view ~= view or not view or view._destroyed) then
				return false
			end

			if component and (component.ctrl ~= owner or component.view ~= view) then
				return false
			end

			return not options.addonIsValid or options.addonIsValid()
		end

		if not isCurrent() or IsNil(container) then
			return
		end

		if useLoadedContent then
			if NotNil(container.content) then
				onReady(container.content)
			end

			return
		end

		if not show then
			PetCardAsyncUtils.hideContent(container)

			return
		end

		PetCardAsyncUtils.loadContent(container, isCurrent, onReady)
	end

	function LuaUIUtils.renderPetHeadCP(button, data, show, options)
		local refs = button:GetComponent("ObjectReference")
		local container = refs:GetRefValue("panelCPUContainer")

		show = show and (options and options.showEmptyPetCP or #data.elementNames > 0)

		LuaUIUtils.loadPetHeadAddon(button, data, container, show, options, function(content)
			local contentRefs = content:GetComponent("ObjectReference")

			ClientTextUtils.setText(contentRefs:GetRefValue("numCPUSDFText"), LuaUIUtils.isCatchReportingPet(data) and "???" or data.cp or "")
			content.gameObject:SetActiveEx(true)

			if #data.elementNames == 1 then
				content:TryChangePage("DetailState", 0)
				LuaUIUtils.setElementButtonNew(contentRefs:GetRefValue("singleElement"), data.elementNames[1].element, false)
			elseif #data.elementNames > 1 then
				content:TryChangePage("DetailState", 1)
				LuaUIUtils.setElementButtonNew(contentRefs:GetRefValue("doubleElement1"), data.elementNames[1].element, false)
				LuaUIUtils.setElementButtonNew(contentRefs:GetRefValue("doubleElement2"), data.elementNames[2].element, false)
			end
		end)
	end

	function LuaUIUtils.renderPetHeadExploreItem(button, index, data)
		button:TryChangePage("PetChar", AbilityConst.SPECIFIC_ABILITY_NAME_2_INDEX[data.exploreName])
		button:TryChangePage("quality", data.exploreLevel - 1)
	end

	function LuaUIUtils.renderPetHeadElements(button, data, show, options)
		local container = button:GetComponent("ObjectReference"):GetRefValue("panelCharListUContainer")
		local skills = data.exploreSkillsLevel or EMPTY_TABLE

		LuaUIUtils.loadPetHeadAddon(button, data, container, show and next(skills) ~= nil, options, function(content)
			local items = {}

			for name, level in pairs(data.exploreSkillsLevel or EMPTY_TABLE) do
				items[#items + 1] = {
					exploreName = name,
					exploreLevel = level
				}
			end

			local list = content:GetComponent("UList")

			list.luaRenderItem = LuaUIUtils.renderPetHeadExploreItem

			list:SetList(items)
			content.gameObject:SetActiveEx(#items > 0)
		end)
	end

	function LuaUIUtils.renderPetHeadFavorite(button, data, show, event, iconUrl, options)
		local container = button:GetComponent("ObjectReference"):GetRefValue("iconFavUContainer")
		local playExit = not show and event ~= nil and NotNil(container) and NotNil(container.content)

		LuaUIUtils.loadPetHeadAddon(button, data, container, show, options, function(content)
			if show then
				if not content.gameObject.activeSelf then
					local refs = content:GetComponent("ObjectReference")
					local iconFav = refs and refs:GetRefValue("iconFavUImage")

					if iconFav then
						iconFav.renderOpacity = 1
					end
				end

				content.gameObject:SetActiveEx(true)

				if iconUrl then
					local icon = content:GetComponent("ObjectReference"):GetRefValue("iconUImage")

					if icon then
						icon.url = iconUrl
					end
				end
			end

			if event then
				content:InvokeCallback(event)
			end

			if not show and (not options or not options.keepFavoriteExit) then
				content.gameObject:SetActiveEx(false)
			end
		end, playExit)
	end

	function LuaUIUtils.renderPetHeadAddons(button, data, options)
		options = options or EMPTY_TABLE

		if not options.deferPetHeadStats then
			LuaUIUtils.renderPetHeadCP(button, data, true, options)
			LuaUIUtils.renderPetHeadElements(button, data, false, options)
		end

		if not options.deferPetHeadFavorite then
			LuaUIUtils.renderPetHeadFavorite(button, data, data.isFavorite and true or false, data.isFavorite and CS.XGUI.EInvokeTime.User3 or nil, nil, options)
		end
	end

	function LuaUIUtils.hidePetHeadAddons(button)
		if IsNil(button) then
			return
		end

		local refs = button:GetComponent("ObjectReference")

		if not refs then
			return
		end

		PetCardAsyncUtils.hideContent(refs:GetRefValue("panelCPUContainer"))
		PetCardAsyncUtils.hideContent(refs:GetRefValue("panelCharListUContainer"))
		PetCardAsyncUtils.hideContent(refs:GetRefValue("iconFavUContainer"))
	end
end
