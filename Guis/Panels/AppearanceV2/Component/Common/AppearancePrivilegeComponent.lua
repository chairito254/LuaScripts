-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AppearanceV2\\Component\\Common\\AppearancePrivilegeComponent.lua

local Class = require("Core.Framework.Class")
local Interaction = require("Guis.Panels.CashShop.Component.SuitPowerInteractionComponent")
local Preview = require("Guis.Panels.AppearanceV2.Component.Common.AppearancePrivilegePreviewComponent")
local FunctionData = require("Data.appearance_function_data")
local SuitData = require("Data.appearance_suit_data")
local EntryData = require("Data.attribute_entry_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AddressDataConst = require("Const.AddressDataConst")
local Privilege = Class.LightClass("AppearancePrivilegeComponent", Interaction)

function Privilege.buildEntries(suitId)
	local result, candidates, seen, entries = {}, {}, {}, {}

	local function append(id)
		if id and id ~= 0 and not seen[id] then
			seen[id] = true
			candidates[#candidates + 1] = id
		end
	end

	append(suitId)

	local suit = SuitData[suitId]

	if suit then
		for _, field in ipairs({
			"appearanceList",
			"jewelryList",
			"kit"
		}) do
			for _, id in ipairs(type(suit[field]) == "table" and suit[field] or {}) do
				append(id)
			end
		end

		append(suit.hair)
		append(suit.makeup)
	end

	for _, id in ipairs(candidates) do
		local config = FunctionData[id]

		if config then
			for _, entryId in ipairs(type(config.Affinity) == "table" and config.Affinity or {}) do
				if EntryData[entryId] and not entries[entryId] then
					entries[entryId] = true
					result[#result + 1] = {
						powerType = 4,
						entryId = entryId,
						functionData = config
					}
				end
			end

			local powers = {}

			for _, power in ipairs(type(config.suitPowerType) == "table" and config.suitPowerType or {}) do
				power = tonumber(power)

				if power and power >= 1 and power <= 4 and not powers[power] then
					powers[power] = true

					if power == 3 then
						for _, actionId in ipairs(type(config.action) == "table" and config.action or {}) do
							local actionConfig = {}

							for k, v in pairs(config) do
								actionConfig[k] = v
							end

							actionConfig.action = {
								actionId
							}
							result[#result + 1] = {
								selected = false,
								powerType = power,
								functionData = actionConfig
							}
						end
					elseif power ~= 4 or type(config.Affinity) ~= "table" or not (#config.Affinity > 0) then
						result[#result + 1] = {
							selected = false,
							powerType = power,
							functionData = config
						}
					end
				end
			end
		end
	end

	return result
end

function Privilege:onCtor(info)
	Privilege.super.onCtor(self, info)

	self.preview = Preview.new(self.ctrl.ctrl)

	function self.getAvatarComponentCallback()
		return self.preview
	end

	function self.isShowingPetCallback()
		return self.preview:isShowingPet()
	end

	function self.switchToPlayerCallback(done)
		return self.preview:switchToPlayer(done)
	end

	function self.switchToPetCallback(id, done)
		return self.preview:switchToPet(id, done)
	end

	self._tooltipUrls = setmetatable({}, {
		__mode = "k"
	})
end

function Privilege:reset()
	self:clearPreviewState(true)
	self.preview:reset()
end

function Privilege:renderInteractionItem(button, index, data)
	if not self._tooltipUrls[button] then
		self._tooltipUrls[button] = button.tooltipTemplateUrl
	end

	Privilege.super.renderInteractionItem(self, button, index, data)

	button.tooltipTemplateUrl = data.entryId and AddressDataConst.UI_TOOLTIP_SKILL_INFO_WITH_TITLE or self._tooltipUrls[button]
end

function Privilege:renderInteractionTooltip(tooltip, textKey, data)
	if not data.entryId then
		return Privilege.super.renderInteractionTooltip(self, tooltip, textKey, data)
	end

	if not tooltip then
		return
	end

	local entry = EntryData[data.entryId]

	tooltip:TryChangePage("headTitle", 0)
	tooltip:TryChangePage("Btn", 0)

	local text = tooltip:GetComponent("ObjectReference"):GetRefValue("txtDesc")

	ClientTextUtils.setText(text, entry and entry.desc and pg.getLocalizationText(entry.desc) or "")
end

function Privilege:selectInteraction(data)
	local stopIdle = data.selected == true and data.powerType == 2

	Privilege.super.selectInteraction(self, data)

	if stopIdle then
		self.preview:switchToPlayer()
	end
end

function Privilege:onDestroy()
	self:reset()
	Privilege.super.onDestroy(self)

	self.preview = nil
end

return Privilege
