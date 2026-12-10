-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\AvatarAndbook\\AvatarAndbookView.lua

local Class = require("Core.Framework.Class")
local UIView = require("Guis.UIView")
local RedDotConst = require("Const.RedDotConst")
local ClientTextUtils = require("Utils.ClientTextUtils")
local AvatarAndbookView = Class.LightClass("AvatarAndbookView", UIView)

function AvatarAndbookView:findObjects()
	self.objectReference = self.transform:GetComponent("ObjectReference")
	self.titleUSDFText = self.objectReference:GetRefValue("titleUSDFText")
	self.closeUButton = self.objectReference:GetRefValue("closeUButton")
	self.levelUProgress = self.objectReference:GetRefValue("levelUProgress")
	self.levelExperienceUSDFText = self.objectReference:GetRefValue("levelExperienceUSDFText")
	self.levelUSDFText = self.objectReference:GetRefValue("levelUSDFText")
	self.scheduleUList = self.objectReference:GetRefValue("scheduleUList")
	self.desContentUScrollRect = self.objectReference:GetRefValue("desContentUScrollRect")

	local contentReference = self.desContentUScrollRect.content:GetComponent("ObjectReference")

	self.des1USDFText = contentReference:GetRefValue("des1USDFText")
	self.des2USDFText = contentReference:GetRefValue("des2USDFText")
end

function AvatarAndbookView:registerObjects()
	return
end

function AvatarAndbookView:initView()
	return
end

function AvatarAndbookView:refreshView(data)
	ClientTextUtils.setText(self.titleUSDFText, data.title)
	ClientTextUtils.setText(self.levelExperienceUSDFText, data.score)
	ClientTextUtils.setText(self.levelUSDFText, data.level)
	ClientTextUtils.setText(self.des1USDFText, data.tips)
	ClientTextUtils.setText(self.des2USDFText, data.description)
	self.des1USDFText:SetActive(data.tips ~= "")
	self.levelUProgress:ProgressToValue(data.progress, nil, 0)

	if self.scheduleUList.itemCount == #data.levels then
		self:refreshRewards(data.levels)
	else
		self.scheduleUList:SetList(data.levels)
	end
end

function AvatarAndbookView:refreshRewards(levels)
	for index, data in ipairs(levels) do
		self.scheduleUList:SetElement(index - 1, data)
	end
end

function AvatarAndbookView:renderLevelItem(button, data)
	local objectReference = button:GetComponent("ObjectReference")
	local levelUSDFText = objectReference:GetRefValue("levelUSDFText")
	local numUSDFText = objectReference:GetRefValue("numUSDFText")
	local titleUSDFText = objectReference:GetRefValue("titleUSDFText")
	local describeUSDFText = objectReference:GetRefValue("describeUSDFText")
	local propItemUButton = objectReference:GetRefValue("propItemUButton")

	ClientTextUtils.setText(levelUSDFText, data.level)
	ClientTextUtils.setText(numUSDFText, data.needNum)
	ClientTextUtils.setText(titleUSDFText, data.title)
	ClientTextUtils.setText(describeUSDFText, data.description)
	button:TryChangePage("State", data.isCurrent and 1 or 0)
	button:TryChangePage("Type", data.hasReward and 1 or 0)

	button.enabledTooltip = false
	propItemUButton.enabledTooltip = false

	local rewardReference = propItemUButton:GetComponent("ObjectReference")
	local iconUImage = rewardReference:GetRefValue("iconUImage")
	local rewardNumUSDFText = rewardReference:GetRefValue("numUSDFText")
	local reward = data.reward

	if reward then
		iconUImage.url = reward.iconUrl

		ClientTextUtils.setText(rewardNumUSDFText, reward.num)
	else
		iconUImage:ClearUrl()
		ClientTextUtils.setText(rewardNumUSDFText, "")
	end

	propItemUButton:TryChangePage("Quality", reward and reward.quality or 0)
	propItemUButton:TryChangePage("State", data.hasReceived and 1 or 0)
	propItemUButton:ClearRedDot()

	local redDotPath = string.format(RedDotConst.RedDotPath.AVATAR_ANDBOOK_REWARD_ITEM, data.level)

	pg.global.setRedDot(redDotPath, propItemUButton, data.canReceive, RedDotConst.RedDotStyle.REWARD)

	return propItemUButton
end

function AvatarAndbookView:locateLevel(index)
	self.scheduleUList:GoToIndex(index, true)
end

return AvatarAndbookView
