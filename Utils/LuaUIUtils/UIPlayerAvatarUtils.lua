-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Utils\\LuaUIUtils\\UIPlayerAvatarUtils.lua

local PlayerHeadIconData = require("Data.player_head_icon_data")
local PlayerHeadFrameData = require("Data.player_head_frame_data")

return function(LuaUIUtils)
	function LuaUIUtils.renderPlayerAvatarImages(widget, data, forceVisibility, isOnline)
		local objectReference = widget:GetComponent("ObjectReference")

		if not objectReference then
			return
		end

		data.avatarIconId = data.avatarIconId or data.playerInfo and data.playerInfo.headIcon
		data.avatarFrameIconId = data.avatarFrameIconId or data.playerInfo and data.playerInfo.headFrame

		local avatarUImage = objectReference:GetRefValue("avatarUImage")
		local avatarFrameUImage = objectReference:GetRefValue("avatarFrameUImage")
		local headFrameUContainer = objectReference:GetRefValue("headFramUContainer")
		local avatarIconData = PlayerHeadIconData[data.avatarIconId or 1]
		local avatarFrameData = PlayerHeadFrameData[data.avatarFrameIconId] or PlayerHeadFrameData[1]
		local showAvatar = data.showAvatar ~= false
		local showAvatarFrame = data.showAvatarFrame ~= false

		if avatarUImage then
			avatarUImage.url = avatarIconData.res

			if forceVisibility or data.showAvatar ~= nil then
				avatarUImage:SetActive(showAvatar)
			end
		end

		if avatarFrameData.isDynamic == 1 and headFrameUContainer then
			if avatarFrameUImage then
				avatarFrameUImage.url = ""

				avatarFrameUImage:SetActive(false)
			end

			headFrameUContainer:SetActive(showAvatarFrame)

			if showAvatarFrame then
				local frameUrl = avatarFrameData.res

				if not headFrameUContainer:CheckURLLoaded(frameUrl) then
					local function applyDynamicHeadFrame(content)
						local isValidContent = content ~= nil and not IsNil(content) and headFrameUContainer.url == frameUrl

						if isValidContent then
							content:SetActive(true)
							LuaUIUtils.setDynamicHeadFrameGray(content, isOnline == false)
						end
					end

					headFrameUContainer:SetUrlWithCallback(frameUrl, applyDynamicHeadFrame)
				else
					local content = headFrameUContainer.content
					local isValidContent = content ~= nil and not IsNil(content) and headFrameUContainer.url == frameUrl

					if isValidContent then
						content:SetActive(true)
						LuaUIUtils.setDynamicHeadFrameGray(content, isOnline == false)
					end
				end
			end
		else
			if headFrameUContainer then
				headFrameUContainer:DestroyContent()
				headFrameUContainer:SetActive(false)
			end

			if avatarFrameUImage then
				avatarFrameUImage.url = avatarFrameData.res

				avatarFrameUImage:SetActive(showAvatarFrame)
			end
		end
	end

	function LuaUIUtils.setDynamicHeadFrameGray(headFrameWidget, isGray)
		local images = headFrameWidget.transform:GetComponentsInChildren(typeof(CS.XGUI.UImage), true)

		for i = 0, images.Length - 1 do
			local image = images[i]

			if not IsNil(image) then
				image.grayed = isGray
			end
		end
	end
end
