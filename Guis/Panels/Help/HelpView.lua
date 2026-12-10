-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\Help\\HelpView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local LuaUIUtils = require("Utils.LuaUIUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local ClientConst = require("Const.ClientConst")
local CdnCacheConst = require("Const.CdnCacheConst")
local Utils = require("Common.Utils.Utils")
local HelpView = Class.LightClass("HelpView", UIView)

function HelpView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.panelObj = self.objectReference:GetRefValue("panelObj")
	self.closeBtn = self.objectReference:GetRefValue("closeBtn")
	self.helpInfoPanel = self.objectReference:GetRefValue("helpInfoPanel")
	self.searchInputField = self.objectReference:GetRefValue("searchInputField")
	self.trashBtn = self.objectReference:GetRefValue("trashBtn")
	self.titlePanel = self.objectReference:GetRefValue("titlePanel")
	self.titleText = self.objectReference:GetRefValue("titleText")
	self.titleNum = self.objectReference:GetRefValue("titleNum")
	self.optionList = self.objectReference:GetRefValue("optionList")
	self.contextPanel = self.objectReference:GetRefValue("contextPanel")
	self.contextImg = self.objectReference:GetRefValue("contextImg")
	self.redirectBtn = self.objectReference:GetRefValue("redirectBtn")
	self.contextNameText = self.objectReference:GetRefValue("contextNameText")
	self.scrollRectUScrollRect = self.objectReference:GetRefValue("scrollRectUScrollRect")
	self.prevBtn = self.objectReference:GetRefValue("prevBtn")
	self.prevBtnDisabledImg = self.objectReference:GetRefValue("prevBtnDisabledImg")
	self.nextBtn = self.objectReference:GetRefValue("nextBtn")
	self.nextBtnDisabledImg = self.objectReference:GetRefValue("nextBtnDisabledImg")
	self.pagePointList = self.objectReference:GetRefValue("pagePointList")
	self.emptySearchText = self.objectReference:GetRefValue("emptySearchText")
	self.root = self.objectReference:GetRefValue("root")
	self.consoleKeyUList = self.objectReference:GetRefValue("consoleKeyUList")
	self.tabBarObjectCom = self.objectReference:GetRefValue("tabBarObjectCom")
	self.closeBtnUSDFText = self.objectReference:GetRefValue("closeBtnUSDFText")
	self.listTabUList = self.objectReference:GetRefValue("listTabUList")

	local objectReference = self.transform:GetComponent("ObjectReference")

	self.videoPlayer = objectReference:GetRefValue("videoPlayer")
	self.titleUSDFText = self.objectReference:GetRefValue("titleUSDFText")
	self.btnRedirectUSDFText = self.objectReference:GetRefValue("btnRedirectUSDFText")

	local inputOC = self.searchInputField:GetComponent("ObjectReference")

	self.inputDeleteBtn = inputOC:GetRefValue("btnDeleteUButton")
end

function HelpView:registerObjects()
	return
end

function HelpView:initView()
	return
end

function HelpView:setHelpInfo(info)
	if info == nil then
		return
	end

	local picCdn = info.picCDN
	local videoCdn = info.videoCDN
	local cdnHost = Utils.isOverseas() and ClientConst.SERVER_LIST.GLOBAL_HOST or ClientConst.SERVER_LIST.CN_HOST

	if not string.isNilOrEmpty(picCdn) and not string.match(picCdn, "^https?://") then
		local imagePath = "/public/img/"

		picCdn = "https://" .. cdnHost .. imagePath .. picCdn
	end

	if not string.isNilOrEmpty(videoCdn) and not string.match(videoCdn, "^https?://") then
		local videoPath = IS_MOBILE and "/public/video/m/" or "/public/video/"

		videoCdn = "https://" .. cdnHost .. videoPath .. videoCdn
	end

	if not string.isNilOrEmpty(picCdn) then
		self.contextImgCdnUrl = picCdn

		LuaUIUtils.setUIViewVisible(self.contextImg, false)
		LuaUIUtils.setUIViewVisible(self.videoPlayer, false)

		self.videoPlayer.url = ""

		local function onImageLoaded(sprite)
			if self.contextImgCdnUrl ~= picCdn or IsNil(self.contextImg) or not sprite or IsNil(sprite) or IsNil(sprite.texture) then
				if sprite and not IsNil(sprite) and not IsNil(sprite.texture) then
					pg.global.uiMgr:ReleaseTexture2D(sprite.texture)
				end

				return
			end

			self.contextImg.sprite = sprite

			if self.contextImgSprite and not IsNil(self.contextImgSprite) and not IsNil(self.contextImgSprite.texture) then
				pg.global.uiMgr:ReleaseTexture2D(self.contextImgSprite.texture)
			end

			self.contextImgSprite = sprite

			LuaUIUtils.setUIViewVisible(self.contextImg, true)
		end

		if UIUtils.SetTextureByUrlWithDiskCache ~= nil then
			UIUtils.SetTextureByUrlWithDiskCache(picCdn, CdnCacheConst.GROUP.UI, onImageLoaded, CdnCacheConst.UI_ROOT)
		else
			UIUtils.SetTextureByUrl(picCdn, onImageLoaded)
		end
	elseif not string.isNilOrEmpty(videoCdn) then
		self.contextImgCdnUrl = nil

		if self.contextImgSprite and not IsNil(self.contextImgSprite) and not IsNil(self.contextImgSprite.texture) then
			pg.global.uiMgr:ReleaseTexture2D(self.contextImgSprite.texture)
		end

		self.contextImgSprite = nil
		self.contextImg.url = nil

		LuaUIUtils.setUIViewVisible(self.contextImg, false)
		LuaUIUtils.setUIViewVisible(self.videoPlayer, true)

		self.videoPlayer.videoLoop = true

		if self.videoPlayer.SetVideoUrlWithDiskCache ~= nil then
			self.videoPlayer:SetVideoUrlWithDiskCache(videoCdn, CdnCacheConst.GROUP.UI, nil, nil, CdnCacheConst.UI_ROOT)
		else
			self.videoPlayer:SetVideoUrlWithCallback(videoCdn, nil, nil)
		end
	else
		self.contextImgCdnUrl = nil

		if self.contextImgSprite and not IsNil(self.contextImgSprite) and not IsNil(self.contextImgSprite.texture) then
			pg.global.uiMgr:ReleaseTexture2D(self.contextImgSprite.texture)
		end

		self.contextImgSprite = nil
		self.contextImg.url = nil

		LuaUIUtils.setUIViewVisible(self.contextImg, false)
		LuaUIUtils.setUIViewVisible(self.videoPlayer, false)

		self.videoPlayer.url = ""
	end

	if info.text then
		ClientTextUtils.setText(self.scrollRectUScrollRect.content, pg.getLocalizationText(info.text))
	end

	local showRedirectBtn = info.openUi or ToBool(info.course)

	if showRedirectBtn then
		LuaUIUtils.setUIViewVisible(self.redirectBtn, true)
	else
		LuaUIUtils.setUIViewVisible(self.redirectBtn, false)
	end
end

function HelpView:setListTab(visible, index)
	LuaUIUtils.setUIViewVisible(self.listTabUList, visible)

	if not visible then
		return
	end

	self.listTabUList:SelectItem(index)
end

return HelpView
