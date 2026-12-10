-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\FormationInfo.lua

local CustomDict = require("Core.PropertySync.CustomDict")
local Utils = require("Common.Utils.Utils")
local class = require("Core.Framework.Class")
local FormationInfo = class.LiteClass("FormationInfo", CustomDict)

if Utils.checkClient() then
	local ClientTextUtils = require("Utils.ClientTextUtils")

	function FormationInfo:getDisplayName()
		local name = self.customName

		if self._displayNameSource ~= name then
			self:rawset("_displayNameSource", name)
			self:rawset("_displayName", ClientTextUtils.removeRichText(name))
		end

		return self._displayName or ""
	end
end

return FormationInfo
