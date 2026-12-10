-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Ability\\Projectile\\ProjectileManager.lua

local LoggerManager = require("Core.Log.LoggerManager")
local LoggerConst = require("Core.Log.LoggerConst")
local Class = require("Core.Framework.Class")
local Const = require("Common.Const.Const")
local AbilityConst = require("Common.Const.AbilityConst")
local LoggerManager = require("Core.Log.LoggerManager")
local CombatLogger = require("Common.Ability.CombatLogger")
local CombatActionTool = require("Common.Ability.CombatActionTool")
local ProjectileManager = Class.LiteClass("ProjectileManager")
local EnableBotTest = EnableBotTest
local pg = pg

function ProjectileManager:ctor(space, projectileGenerator)
	self.space = space
	self.projFreeList = {}
	self.projectileMap = {}
	self.curProjNum = 0
	self.projectileGenerator = projectileGenerator
end

function ProjectileManager:tick(deltaTime)
	for instanceId, projectile in pairs(self.projectileMap) do
		local isSucc, result = xpcall(projectile.activate, debug.traceback, projectile, deltaTime)

		if not isSucc then
			CombatLogger.logException("tickProjectile error", projectile.templateId, result)

			if not projectile.isDestroyed then
				if not projectile.combatContext then
					projectile:destroy(true)
				else
					projectile.curTime = projectile.curTime + deltaTime

					if projectile.curTime >= projectile.duration then
						projectile:destroy()
					end
				end
			end
		end
	end
end

function ProjectileManager:onGameTimeScaleChange()
	if pg.component == "game" then
		return
	end

	for _, projectile in pairs(self.projectileMap) do
		projectile:applyTimeScale()
	end
end

function ProjectileManager:newProjectile(projectileParams)
	local newProj

	if next(self.projFreeList) == nil then
		newProj = self.projectileGenerator()
	else
		newProj = self.projFreeList[#self.projFreeList]
		self.projFreeList[#self.projFreeList] = nil
	end

	if not newProj:init(projectileParams) then
		self.projFreeList[#self.projFreeList + 1] = newProj

		return nil
	end

	return newProj
end

function ProjectileManager:recycleProjectile(projectile)
	projectile:clear()

	self.projFreeList[#self.projFreeList + 1] = projectile
end

function ProjectileManager:removeProjectile(instanceId, delayRecycle)
	local projectile = self.projectileMap[instanceId]

	if not projectile then
		if LoggerManager.checkLogger(LoggerConst.DEBUG) then
			CombatLogger.debug("removeProjectile failed, projectile not found", instanceId)
		end

		return
	end

	self.projectileMap[instanceId] = nil
	self.curProjNum = self.curProjNum - 1

	if not delayRecycle then
		self:recycleProjectile(projectile)
	end

	return projectile
end

function ProjectileManager:addProjectile(projectileParams, combatContext)
	if not projectileParams or not projectileParams.instanceId then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			CombatLogger.error("addProjectile missing instanceId", pg.component, projectileParams and projectileParams.templateId, projectileParams and projectileParams.srcActorId, projectileParams and projectileParams.srcCombatContextId, combatContext and combatContext.id)
		end

		pg.global.abilityMgr.projectileParamsPool:returnObject(projectileParams)

		return nil
	end

	combatContext = combatContext or CombatActionTool.getCombatContextById(projectileParams.srcCombatContextId)

	if not combatContext then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			CombatLogger.error("addProjectile failed, combatContext not found", projectileParams.templateId, projectileParams.instanceId, projectileParams.srcActorId, projectileParams.srcCombatContextId)
		end

		pg.global.abilityMgr.projectileParamsPool:returnObject(projectileParams)

		return nil
	end

	local projectile = self:newProjectile(projectileParams)

	if not projectile then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			CombatLogger.error("projectile init failed", projectileParams.templateId, projectileParams.instanceId, projectileParams.srcActorId, projectileParams.srcCombatContextId)
		end

		pg.global.abilityMgr.projectileParamsPool:returnObject(projectileParams)

		return nil
	end

	if LoggerManager.checkLogger(LoggerConst.DEBUG) then
		CombatLogger.debug("addProjectile", projectileParams.templateId, projectileParams.instanceId)
	end

	if not projectile:loadDataFromTemplate() then
		if LoggerManager.checkLogger(LoggerConst.ERROR) then
			CombatLogger.error("projectile loadDataFromTemplate failed", projectileParams.templateId, projectileParams.srcActorId, projectileParams.projectileType)
		end

		projectile:clear()

		self.projFreeList[#self.projFreeList + 1] = projectile
		projectile.owner = nil

		pg.global.abilityMgr.projectileParamsPool:returnObject(projectileParams)

		return nil
	end

	self.curProjNum = self.curProjNum + 1

	local instanceId = projectileParams.instanceId

	self.projectileMap[instanceId] = projectile

	local srcEntity = pg.getEntityByActorId(projectileParams.srcActorId)

	srcEntity.createdProjectileList[instanceId] = projectile

	if pg.component == "client" then
		local isFromDialogueGraph = combatContext and combatContext.constCasterInfo and combatContext.constCasterInfo.castSource == AbilityConst.CAST_SOURCE.DIALOGUE_GRAPH

		if srcEntity.authority == Const.AUTHORITY_MASTER and not isFromDialogueGraph then
			projectileParams.iterNumber = combatContext.iterNumber

			srcEntity:serverMsgNoGC("RPC_CS_AddProjectile", projectileParams, combatContext.id, combatContext.nodeStack)
		end
	elseif pg.component == "game" then
		if srcEntity.authority == Const.AUTHORITY_MASTER then
			srcEntity:allClientsMsgNoGC("RPC_SC_AddProjectile", projectileParams)
		else
			srcEntity:otherClientsMsgNoGC("RPC_SC_AddProjectile", projectileParams)
		end
	end

	projectile:start(combatContext)
	pg.global.abilityMgr.projectileParamsPool:returnObject(projectileParams)

	if projectile.isDestroyed or self:getProjectile(instanceId) ~= projectile then
		return nil
	end

	return projectile
end

function ProjectileManager:getProjectile(instanceId)
	return self.projectileMap[instanceId]
end

function ProjectileManager:destroy()
	for _, projectile in pairs(self.projectileMap) do
		projectile:destroy(true)
	end

	self.space = nil
	self.projectileGenerator = nil
end

return ProjectileManager
