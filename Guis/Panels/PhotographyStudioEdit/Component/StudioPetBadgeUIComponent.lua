-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\PhotographyStudioEdit\\Component\\StudioPetBadgeUIComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local LuaUIUtils = require("Utils.LuaUIUtils")
local AddressDataConst = require("Const.AddressDataConst")
local Const = require("Common.Const.Const")
local EMPTY_TABLE = require("Core.Common.EmptyTable")
local PetData = require("Data.pet_data")
local StudioPetBadgeUIComponent = Class.LightClass("StudioPetBadgeUIComponent", UIComponent)
local EDGE_PADDING = 12
local DEFAULT_BODY_HEIGHT = 2

function StudioPetBadgeUIComponent:onCtor()
	self.badges = {}
	self.worldPos = Vector3.New(0, 0, 0)
	self.uiPos = Vector3.New(0, 0, 0)
end

function StudioPetBadgeUIComponent:initView()
	self.rootRect = self.view.rootComponent.rectTransform
end

function StudioPetBadgeUIComponent:onShow()
	if not self.updateTimer then
		self:update()

		self.updateTimer = self:startTimer(function()
			self:update()
		end, 0.05, true)
	end
end

function StudioPetBadgeUIComponent:onHide()
	if self.updateTimer then
		self:killTimer(self.updateTimer)

		self.updateTimer = nil
	end

	for _, badge in pairs(self.badges) do
		self:setBadgeVisible(badge, false)
	end
end

function StudioPetBadgeUIComponent:onVisibleChange(visible)
	if visible then
		self:onShow()
	else
		self:onHide()
	end
end

function StudioPetBadgeUIComponent:setBadgeVisible(badge, visible)
	if badge.rootUImage and badge.visible ~= visible then
		badge.visible = visible

		LuaUIUtils.setUIVisible(badge.rootUImage, visible)
	end
end

function StudioPetBadgeUIComponent:loadBadge(badge)
	if badge.gameObject or badge.loading then
		return
	end

	badge.loading = true
	badge.taskId = self.view:addPrefabWithPathAsync(self.transform, AddressDataConst.STUDIO_PET_BADGE_PREFAB, function(obj)
		badge.loading = false
		badge.taskId = nil

		if IsNil(obj.gameObject) then
			return
		end

		badge.gameObject = obj.gameObject

		local objectReference = obj.gameObject:GetComponent("ObjectReference")

		badge.transform = objectReference:GetRefValue("rootRectTransform")
		badge.rootUImage = objectReference:GetRefValue("rootUImage")
		badge.petIcon = objectReference:GetRefValue("petIconUImage")
		badge.arrow = objectReference:GetRefValue("arrawRectTransform")
		badge.rootUImage.visibility = CS.XGUI.EVisibility.HitTestInvisible

		local arrowPos = badge.arrow.anchoredPosition

		badge.arrowRadius = math.sqrt(arrowPos.x * arrowPos.x + arrowPos.y * arrowPos.y)
		badge.arrowAngleOffset = badge.arrow.localEulerAngles.z - math.deg(math.atan2(arrowPos.y, arrowPos.x))

		local arrowRect = badge.arrow.rect
		local badgeRect = badge.transform.rect

		badge.margin = math.max(badgeRect.width * 0.5, badgeRect.height * 0.5, badge.arrowRadius + math.sqrt(arrowRect.width^2 + arrowRect.height^2) * 0.5) + EDGE_PADDING
		badge.visible = false

		LuaUIUtils.setUIVisible(badge.rootUImage, false)
	end)
end

function StudioPetBadgeUIComponent:removeBadge(entityId, badge)
	if badge.taskId then
		self.view:cancelUIAsyncTask(badge.taskId)
	end

	if NotNil(badge.gameObject) and self.view:checkInstanceExists(badge.gameObject) then
		self.view:destroyInstance(badge.gameObject)
	end

	self.badges[entityId] = nil
end

function StudioPetBadgeUIComponent:updateBadge(entity, badge, camera, screenWidth, screenHeight, rect)
	if not entity.eModel or not self.ctrl:isStudioEntityVisible(entity) then
		self:setBadgeVisible(badge, false)

		return
	end

	local config = PetData[entity.templateId]
	local bodyHeight = config and config.bodyHeight or DEFAULT_BODY_HEIGHT
	local x, y, z = entity.eModel:PositionAgentTransformPointEx(0, bodyHeight * 0.5, 0)

	if x == -9999 and y == -9999 and z == -9999 then
		self:setBadgeVisible(badge, false)

		return
	end

	self.worldPos:Set(x, y, z)

	local screenPos = camera:WorldToScreenPoint(self.worldPos)

	if screenPos.z > 0 and screenPos.x >= 0 and screenWidth >= screenPos.x and screenPos.y >= 0 and screenHeight >= screenPos.y then
		self:setBadgeVisible(badge, false)

		return
	end

	self:loadBadge(badge)

	if not badge.gameObject then
		return
	end

	if badge.templateId ~= entity.templateId then
		badge.templateId = entity.templateId
		badge.petIcon.url = LuaUIUtils.getPetIcon(config.iconName, LuaUIUtils.PET_ICON, Const.PET_LABEL_MASK.NORMAL)
	end

	local dx = (screenPos.x / screenWidth - 0.5) * rect.width
	local dy = (screenPos.y / screenHeight - 0.5) * rect.height

	if screenPos.z < 0 then
		dx, dy = -dx, -dy
	end

	if math.abs(dx) + math.abs(dy) < 0.001 then
		dx, dy = 0, -1
	end

	local halfWidth = math.max(rect.width * 0.5 - badge.margin, 0)
	local halfHeight = math.max(rect.height * 0.5 - badge.margin, 0)
	local ratioX = dx ~= 0 and halfWidth / math.abs(dx) or math.huge
	local ratioY = dy ~= 0 and halfHeight / math.abs(dy) or math.huge
	local ratio = math.min(ratioX, ratioY)
	local badgeX = rect.x + rect.width * 0.5 + dx * ratio
	local badgeY = rect.y + rect.height * 0.5 + dy * ratio

	self.uiPos:Set(badgeX, badgeY, 0)

	local localPos = self.transform:InverseTransformPoint(self.rootRect:TransformPoint(self.uiPos))

	badgeX, badgeY = localPos.x, localPos.y

	if badge.x ~= badgeX or badge.y ~= badgeY then
		badge.x, badge.y = badgeX, badgeY

		badge.transform:SetLocalPositionEx(badgeX, badgeY, 0)
	end

	local angle = math.deg(math.atan2(dy, dx))

	if badge.angle ~= angle then
		badge.angle = angle

		local length = math.sqrt(dx * dx + dy * dy)

		badge.arrow:SetLocalPositionEx(dx / length * badge.arrowRadius, dy / length * badge.arrowRadius, 0)
		badge.arrow:SetLocalEulerAnglesEx(0, 0, angle + badge.arrowAngleOffset)
	end

	self:setBadgeVisible(badge, true)
end

function StudioPetBadgeUIComponent:update()
	local scene = self.ctrl:getAvatarScene()
	local camera = scene and scene.camera
	local screenWidth, screenHeight = Screen.width, Screen.height

	if not scene or IsNil(camera) or screenWidth <= 0 or screenHeight <= 0 or self.ctrl.isStudioCapturing then
		for _, badge in pairs(self.badges) do
			self:setBadgeVisible(badge, false)
		end

		return
	end

	local petKeys = scene.studioPetKeys or EMPTY_TABLE
	local rect = self.rootRect.rect

	for entityId in pairs(petKeys) do
		local entity = scene:getEntity(entityId)

		if entity then
			local badge = self.badges[entityId]

			if not badge then
				badge = {
					visible = false
				}
				self.badges[entityId] = badge
			end

			self:updateBadge(entity, badge, camera, screenWidth, screenHeight, rect)
		end
	end

	for entityId, badge in pairs(self.badges) do
		if not petKeys[entityId] or not scene:getEntity(entityId) then
			self:removeBadge(entityId, badge)
		end
	end
end

function StudioPetBadgeUIComponent:onDestroy()
	for entityId, badge in pairs(self.badges) do
		self:removeBadge(entityId, badge)
	end
end

return StudioPetBadgeUIComponent
