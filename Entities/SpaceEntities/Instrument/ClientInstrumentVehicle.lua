-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\Instrument\\ClientInstrumentVehicle.lua

local class = require("Core.Framework.Class")
local ClientVehicle = require("Entities.SpaceEntities.VehicleEntities.ClientVehicle")
local vehicleData = require("Data.vehicle_data")
local ClientInstrumentVehicle = class.Class("ClientInstrumentVehicle", ClientVehicle)
local Components = {}

class.AddComponents(ClientInstrumentVehicle, Components)

function ClientInstrumentVehicle:getVehicleConfig()
	local config = vehicleData[self.vehicleId]

	if not config then
		error(string.format("instrument vehicle config missing, vehicleId=%s", tostring(self.vehicleId)))
	end

	return config
end

function ClientInstrumentVehicle:init(dict)
	local result = ClientInstrumentVehicle.super.init(self, dict)

	self.instrumentId = dict.instrumentId
	self.instrumentInstanceId = dict.instrumentInstanceId

	return result
end

function ClientInstrumentVehicle:isInstrumentVehicle()
	return true
end

function ClientInstrumentVehicle:onVehicleMountLoopEntered(passenger, sessionId)
	ClientInstrumentVehicle.super.onVehicleMountLoopEntered(self, passenger, sessionId)
	self:postComponentMethod("EVENT_OnInstrumentSeated", self, passenger, sessionId)
end

return ClientInstrumentVehicle
