-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\CustomTypes\\AbilityLoadingMap.lua

local CustomDict = require("Core.PropertySync.CustomDict")
local class = require("Core.Framework.Class")
local AbilityLoadingInfo = require("CustomTypes.AbilityLoadingInfo")
local Time = require("Core.Common.Time")
local AbilityLoadingMap = class.LiteClass("AbilityLoadingMap", CustomDict)

function AbilityLoadingMap:onEnterSpace(owner)
	owner._abilityLoadingLeftSpace = nil

	self:stopLoading(owner)

	local abilityMgr = pg.global.abilityMgr
	local now = Time.secondCache

	for abilityId, _ in pairs(owner.abilityMap) do
		local abilityTemplateData = abilityMgr:getAbilityTemplate(abilityId)

		if abilityTemplateData.maxLoadedCnt and abilityTemplateData.loadingCd then
			local abilityLoadingInfo = AbilityLoadingInfo({
				cd = abilityTemplateData.loadingCd,
				lastTime = now,
				cnt = abilityTemplateData.maxLoadedCnt,
				maxCnt = abilityTemplateData.maxLoadedCnt
			})

			self[abilityId] = abilityLoadingInfo
		end
	end

	self.nextLoadingTime = math.maxFloat

	self:loading(owner)
end

function AbilityLoadingMap:onAddAbility(abilityId)
	local abilityMgr = pg.global.abilityMgr
	local now = Time.secondCache
	local abilityTemplateData = abilityMgr:getAbilityTemplate(abilityId)

	if abilityTemplateData.maxLoadedCnt and abilityTemplateData.loadingCd then
		local abilityLoadingInfo = AbilityLoadingInfo({
			cd = abilityTemplateData.loadingCd,
			lastTime = now,
			cnt = abilityTemplateData.maxLoadedCnt,
			maxCnt = abilityTemplateData.maxLoadedCnt
		})

		self[abilityId] = abilityLoadingInfo
	end
end

function AbilityLoadingMap:stopLoading(owner)
	if self.timerId ~= 0 then
		owner:removeTimer(self.timerId)

		self.timerId = 0
	end

	self.nextLoadingTime = math.maxFloat
	self.nextLoadingAbilityId = 0
end

function AbilityLoadingMap:onLeaveSpace(owner)
	owner._abilityLoadingLeftSpace = true

	self:stopLoading(owner)
end

function AbilityLoadingMap:onTimeScaleChanged(owner, oldScale)
	local now = Time.secondCache

	for abilityId, info in pairs(self) do
		if owner.abilityMap[abilityId] and info.cnt < info.maxCnt then
			local remaining = info:getRemainingTime(info.cd, oldScale, now)

			info:setRemainingTime(remaining, info.cd, owner.authoritativeBehaviorTimeScale, now)
		end
	end

	self:loading(owner)
end

function AbilityLoadingMap:loading(owner)
	self:stopLoading(owner)

	local scale = owner.authoritativeBehaviorTimeScale

	if not owner.space or owner.isAbilityComDestroyed or owner._abilityLoadingLeftSpace or scale == 0 then
		return
	end

	local now = Time.secondCache
	local nextRemaining = math.maxFloat
	local nextAbilityId

	for abilityId, info in pairs(self) do
		if owner.abilityMap[abilityId] and info.cnt < info.maxCnt then
			local remaining = info:getRemainingTime(info.cd, scale, now)

			if remaining < nextRemaining then
				nextRemaining = remaining
				nextAbilityId = abilityId
			end
		end
	end

	if not nextAbilityId then
		return
	end

	self.nextLoadingAbilityId = nextAbilityId
	self.nextLoadingTime = now + nextRemaining / scale
	self.timerId = owner:addTimer(nextRemaining / scale, function()
		self.timerId = 0

		local info = self[nextAbilityId]
		local currentScale = owner.authoritativeBehaviorTimeScale

		if owner.space and not owner.isAbilityComDestroyed and not owner._abilityLoadingLeftSpace and owner.abilityMap[nextAbilityId] and info and info.cnt < info.maxCnt and currentScale > 0 and info:getRemainingTime(info.cd, currentScale, Time.secondCache) <= 0 then
			info:setRemainingTime(info.cd, info.cd, currentScale, Time.secondCache)

			info.cnt = math.min(info.cnt + 1, info.maxCnt)
		end

		self:loading(owner)
	end)
end

function AbilityLoadingMap:onAbilityStart(abilityId, owner)
	local abilityLoadingInfo = self[abilityId]

	if abilityLoadingInfo then
		abilityLoadingInfo.cnt = abilityLoadingInfo.cnt - 1

		if abilityLoadingInfo.cnt + 1 == abilityLoadingInfo.maxCnt then
			abilityLoadingInfo:setRemainingTime(abilityLoadingInfo.cd, abilityLoadingInfo.cd, owner.authoritativeBehaviorTimeScale, Time.secondCache)
		end

		self:loading(owner)
	end
end

function AbilityLoadingMap:addLoadedCnt(abilityId, addCnt, owner)
	local abilityLoadingInfo = self[abilityId]

	if not abilityLoadingInfo then
		return
	end

	abilityLoadingInfo.cnt = math.min(abilityLoadingInfo.cnt + addCnt, abilityLoadingInfo.maxCnt)

	self:loading(owner)
end

return AbilityLoadingMap
