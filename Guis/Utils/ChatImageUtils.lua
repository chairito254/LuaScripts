-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Utils\\ChatImageUtils.lua

local ChatImageUtils = {}

local function destroySprite(sprite)
	if not IsNil(sprite) then
		local texture = sprite.texture

		CS.UnityEngine.Object.Destroy(sprite)

		if not IsNil(texture) then
			CS.UnityEngine.Object.Destroy(texture)
		end
	end
end

function ChatImageUtils.detach(request, imageUImage)
	if not request or imageUImage and request.image ~= imageUImage then
		return
	end

	if not IsNil(request.image) then
		request.image.sprite = nil
	end

	request.image = nil
	request.adaptationBox = nil
end

local function applySprite(request)
	if request.cancelled or IsNil(request.sprite) or IsNil(request.image) or IsNil(request.adaptationBox) then
		return
	end

	local texture = request.sprite.texture

	request.adaptationBox:SetCustomResolutionEx(texture.width, texture.height)

	request.adaptationBox.useCustomResolution = true

	request.adaptationBox:UpdateAdaptation()

	request.image.sprite = request.sprite
end

function ChatImageUtils.bind(request, imageUImage, adaptationBoxUXAdaptionRect)
	ChatImageUtils.detach(request)

	request.image = imageUImage
	request.adaptationBox = adaptationBoxUXAdaptionRect
	imageUImage.sprite = nil
	imageUImage.preserveAspect = true

	applySprite(request)
end

function ChatImageUtils.release(request)
	if not request then
		return
	end

	request.cancelled = true

	ChatImageUtils.detach(request)
	destroySprite(request.sprite)

	request.sprite = nil
end

function ChatImageUtils.load(imageUImage, adaptationBoxUXAdaptionRect, url)
	local request = {
		url = url
	}

	ChatImageUtils.bind(request, imageUImage, adaptationBoxUXAdaptionRect)
	UIUtils.SetTextureByUrl(url, function(sprite)
		if request.cancelled then
			destroySprite(sprite)

			return
		end

		if IsNil(sprite) or IsNil(sprite.texture) then
			destroySprite(sprite)

			return
		end

		local texture = sprite.texture
		local width, height = texture.width, texture.height

		if width <= 0 or height <= 0 then
			destroySprite(sprite)

			return
		end

		request.sprite = sprite

		applySprite(request)
	end)

	return request
end

return ChatImageUtils
