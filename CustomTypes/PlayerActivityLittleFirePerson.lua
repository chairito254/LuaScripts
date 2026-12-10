-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\PlayerActivityLittleFirePerson.lua

local CustomDict = require("Core.PropertySync.CustomDict")
local class = require("Core.Framework.Class")
local ItemConst = require("Common.Const.ItemConst")
local EventGlobalProgressData = require("Data.event_global_progress_data")
local LEGACY_ACTIVITY_ID = 11000002
local PlayerActivityLittleFirePerson = class.LiteClass("PlayerActivityLittleFirePerson", CustomDict)

function PlayerActivityLittleFirePerson:getCountItemId()
	local activityId = self.activityBase.activityId
	local cfg = EventGlobalProgressData[activityId]

	if cfg and (cfg.countItemId or 0) > 0 then
		return cfg.countItemId
	end

	if activityId == LEGACY_ACTIVITY_ID then
		return ItemConst.ITEM_SPECIAL_MONEY_ACTLITFIRE_NOTE
	end
end

return PlayerActivityLittleFirePerson
