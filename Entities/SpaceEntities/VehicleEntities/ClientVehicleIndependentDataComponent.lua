-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Entities\\SpaceEntities\\VehicleEntities\\ClientVehicleIndependentDataComponent.lua

local Class = require("Core.Framework.Class")
local GlobalData = require("Core.Client.GlobalData")
local Time = require("Core.Common.Time")
local IndependentDataSendInterval = 0.2
local IndependentDataHeartbeatInterval = 1
local ClientVehicleIndependentDataComponent = Class.Component("ClientVehicleIndependentDataComponent")

function ClientVehicleIndependentDataComponent:ctor()
	self.independentDataEnabled = false
	self.independentDataEpoch = 0
	self.independentDataSequence = -1
	self.independentDataSendSequence = 0
	self.hasIndependentData = false
end

function ClientVehicleIndependentDataComponent:init(dict)
	self.independentDataEnabled = self:getVehicleConfig().vehicleType == "SnowSled"

	if self.independentDataEnabled and dict.independentData then
		self:applyIndependentDataSnapshot(dict.independentData)
	end

	return true
end

function ClientVehicleIndependentDataComponent:applyCachedIndependentData()
	local feature = self.independentDataFeature

	if self.hasIndependentData and not IsNil(feature) then
		feature:ReceiveIndependentData(self.independentDataEpoch, self.independentDataSequence, self.independentDataLow, self.independentDataHigh)
	end
end

function ClientVehicleIndependentDataComponent:bindIndependentDataFeature(featureVehicle)
	if not self.independentDataEnabled then
		return false
	end

	if not featureVehicle:ConfigureIndependentData(self.independentDataEpoch) then
		self.independentDataFeature = nil

		return false
	end

	self.independentDataFeature = featureVehicle

	self:applyCachedIndependentData()
	self:refreshIndependentDataTimer()

	return true
end

function ClientVehicleIndependentDataComponent:applyIndependentDataSnapshot(snapshot)
	self:applyIndependentDataUpdate(snapshot.epoch, snapshot.sequence, snapshot.hasData, snapshot.low, snapshot.high)
end

function ClientVehicleIndependentDataComponent:applyIndependentDataUpdate(epoch, sequence, hasData, low, high)
	if not self.independentDataEnabled then
		return
	end

	local stale = epoch < self.independentDataEpoch or epoch == self.independentDataEpoch and sequence <= self.independentDataSequence

	if stale then
		return
	end

	local epochChanged = epoch ~= self.independentDataEpoch

	if epochChanged then
		self.independentDataSendSequence = 0
		self.independentDataLastSentTime = nil
	end

	self.independentDataEpoch = epoch
	self.independentDataSequence = sequence
	self.independentDataSendSequence = math.max(self.independentDataSendSequence, sequence)
	self.hasIndependentData = hasData
	self.independentDataLow = low
	self.independentDataHigh = high

	if not IsNil(self.featureVehicle) then
		if epochChanged or self.featureVehicle ~= self.independentDataFeature then
			self:bindIndependentDataFeature(self.featureVehicle)
		else
			self:applyCachedIndependentData()
		end
	end

	self:refreshIndependentDataTimer()
end

function ClientVehicleIndependentDataComponent:refreshIndependentDataTimer()
	local shouldRun = self.independentDataEnabled and self.isMainAuthority and self.independentDataEpoch > 0
	local timer = self.independentDataTimer

	if shouldRun and not timer then
		self.independentDataTimer = self:addRepeatTimer(IndependentDataSendInterval, function()
			self:reportIndependentData()
		end)
	elseif not shouldRun and timer then
		self:removeTimer(timer)

		self.independentDataTimer = nil
	end
end

function ClientVehicleIndependentDataComponent:EVENT_OnAuthorityChanged()
	self:refreshIndependentDataTimer()
end

function ClientVehicleIndependentDataComponent:start()
	self:refreshIndependentDataTimer()
end

function ClientVehicleIndependentDataComponent:onEnterSpace()
	self:refreshIndependentDataTimer()
end

function ClientVehicleIndependentDataComponent:RPC_SC_UpdateVehicleIndependentDataState(snapshot)
	self:applyIndependentDataSnapshot(snapshot)
end

function ClientVehicleIndependentDataComponent:RPC_SC_UpdateVehicleIndependentData(epoch, sequence, low, high)
	self:applyIndependentDataUpdate(epoch, sequence, true, low, high)
end

function ClientVehicleIndependentDataComponent:reportIndependentData()
	if not self.independentDataEnabled or not self.isMainAuthority or not GlobalData.Player then
		return
	end

	local feature = self.featureVehicle

	if IsNil(feature) then
		return
	end

	if feature ~= self.independentDataFeature and not self:bindIndependentDataFeature(feature) then
		return
	end

	local now = Time.getTickSecond()
	local lastSentTime = self.independentDataLastSentTime

	if lastSentTime and now - lastSentTime < IndependentDataSendInterval - 0.0001 then
		return
	end

	local heartbeat = not lastSentTime or now - lastSentTime >= IndependentDataHeartbeatInterval
	local ready, low, high = feature:ReadIndependentData(heartbeat)

	if not ready then
		return
	end

	self.independentDataSendSequence = self.independentDataSendSequence + 1

	GlobalData.Player:serverMsg("RPC_CS_UpdateVehicleIndependentData", self.actorId, self.independentDataEpoch, self.independentDataSendSequence, low, high)

	self.independentDataLastSentTime = now
end

function ClientVehicleIndependentDataComponent:destroy()
	if self.independentDataTimer then
		self:removeTimer(self.independentDataTimer)

		self.independentDataTimer = nil
	end

	self.independentDataFeature = nil
end

return ClientVehicleIndependentDataComponent
