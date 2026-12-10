-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\Instrument\\ClientMusicianInstrumentFurniture.lua

local Class = require("Core.Framework.Class")
local ClientInstrumentVehicle = require("Entities.SpaceEntities.Instrument.ClientInstrumentVehicle")
local ClientMusicianInstrumentFurniture = Class.Class("ClientMusicianInstrumentFurniture", ClientInstrumentVehicle)

function ClientMusicianInstrumentFurniture:init(dict)
	local result = ClientMusicianInstrumentFurniture.super.init(self, dict)

	self.instrumentId = dict.musicianInstrumentId or dict.instrumentId
	self.instrumentInstanceId = dict.instrumentInstanceId

	return result
end

return ClientMusicianInstrumentFurniture
