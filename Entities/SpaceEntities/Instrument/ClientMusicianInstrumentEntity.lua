-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\Instrument\\ClientMusicianInstrumentEntity.lua

local Class = require("Core.Framework.Class")
local ClientSpaceFurniture = require("Entities.SpaceEntities.SpaceFurniture.ClientSpaceFurniture")
local musicianMusicInstrumentData = require("Data.musician_music_instrument_data")
local ClientMusicianInstrumentEntity = Class.Class("ClientMusicianInstrumentEntity", ClientSpaceFurniture)
local Components = {}

Class.AddComponents(ClientMusicianInstrumentEntity, Components)

function ClientMusicianInstrumentEntity:init(dict)
	self.musicianInstrumentId = dict.musicianInstrumentId or 0
	self.musicianVehicleTemplateId = dict.musicianVehicleTemplateId or 0

	return ClientMusicianInstrumentEntity.super.init(self, dict)
end

function ClientMusicianInstrumentEntity:getMusicianConfig()
	local config = musicianMusicInstrumentData[self.musicianInstrumentId]

	if not config then
		error(string.format("musician instrument config missing, instrumentId=%s", tostring(self.musicianInstrumentId)))
	end

	return config
end

function ClientMusicianInstrumentEntity:getConfigData()
	local config = self:getMusicianConfig()

	return {
		prefabResID = config.instrumentModel,
		prefabScale = config.prefabScale or 1,
		modelHeight = config.modelHeight or 1.5
	}
end

function ClientMusicianInstrumentEntity:refreshAppearance()
	local config = self:getMusicianConfig()

	if not config.instrumentModel then
		error(string.format("musician instrument model missing, instrumentId=%s", tostring(self.musicianInstrumentId)))
	end

	ClientMusicianInstrumentEntity.super.refreshAppearance(self)
end

function ClientMusicianInstrumentEntity:destroy()
	local playerSystem = pg.game and pg.game.musicianPlayerSystem

	if playerSystem then
		playerSystem:destroyPlayerById(tostring(self.id))
	end

	ClientMusicianInstrumentEntity.super.destroy(self)
end

return ClientMusicianInstrumentEntity
