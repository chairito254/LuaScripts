-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\Instrument\\ClientMusicianInstrumentVisualEntity.lua

local class = require("Core.Framework.Class")
local ClientInstrumentPreviewEntity = require("Entities.SpaceEntities.Instrument.ClientInstrumentPreviewEntity")
local ClientAudioComponent = require("Entities.SpaceEntities.CommonComponent.ClientAudioComponent")
local ClientMusicianInstrumentVisualEntity = class.Class("ClientMusicianInstrumentVisualEntity", ClientInstrumentPreviewEntity)
local Components = {
	ClientAudioComponent
}

class.AddComponents(ClientMusicianInstrumentVisualEntity, Components)

function ClientMusicianInstrumentVisualEntity:init(dict)
	local result = ClientMusicianInstrumentVisualEntity.super.init(self, dict)

	self.musicianInstrumentId = dict.musicianInstrumentId or 0

	return result
end

function ClientMusicianInstrumentVisualEntity:setPreviewValid(isValid)
	self.previewValid = isValid == true
end

function ClientMusicianInstrumentVisualEntity:destroy()
	local playerSystem = pg.game and pg.game.musicianPlayerSystem

	if playerSystem then
		playerSystem:destroyPlayerById(tostring(self.id))
	end

	ClientMusicianInstrumentVisualEntity.super.destroy(self)
end

return ClientMusicianInstrumentVisualEntity
