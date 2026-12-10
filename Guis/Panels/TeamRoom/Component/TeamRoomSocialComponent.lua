-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Panels\\TeamRoom\\Component\\TeamRoomSocialComponent.lua

local Class = require("Core.Framework.Class")
local UIComponent = require("Guis.Helper.UIComponent")
local AppearanceAction = require("Data.appearance_action_data")
local ClientTextUtils = require("Utils.ClientTextUtils")
local MessageName = require("Const.MessageName")
local VoiceUIComponent = require("Guis.Panels.HudV2.BaseComponent.VoiceUIComponent")
local TeamRoomSocialComponent = Class.LightClass("TeamRoomSocialComponent", UIComponent)

TeamRoomSocialComponent.messages = {
	[MessageName.SPEECH_ROOM_MEMBER_STATE_CHANGE] = {
		"onSpeechRoomMemberStateChange",
		true
	},
	[MessageName.SPEECH_ROOM_STATE_CHANGE] = {
		"refreshBtnVoiceState",
		true
	},
	[MessageName.SYNC_TEAM_INFO] = {
		"refreshVoiceVisible",
		true
	},
	[MessageName.SPEECH_ROOM_MEMBER_ENTER] = {
		"onSpeechRoomMemberEnter",
		true
	}
}

function TeamRoomSocialComponent:findObjects()
	local objectReference = self.transform:GetComponent("ObjectReference")

	self.btnChat = objectReference:GetRefValue("btnChat")
	self.action = objectReference:GetRefValue("action")
	self.btnFold = objectReference:GetRefValue("btnFold")
	self.btnDefaultAction = objectReference:GetRefValue("btnDefaultEmoji")
	self.btnUnfold = objectReference:GetRefValue("btnUnFold")
	self.actionList = objectReference:GetRefValue("actionList")
	self.btnVoice = objectReference:GetRefValue("btnListenUButton")
	self.btnSpeak = objectReference:GetRefValue("btnVoiceUButton")
	self.chatUComponent = objectReference:GetRefValue("chatUComponent")
	self.someoneUWidget = objectReference:GetRefValue("someoneUWidget")
end

function TeamRoomSocialComponent:registerObjects()
	function self.btnFold.luaClick()
		self.action:TryChangePage("Fold", 1)
	end

	function self.btnDefaultAction.luaClick()
		self:onDefaultActionClick()
	end

	function self.btnUnfold.luaClick()
		self.action:TryChangePage("Fold", 0)
	end

	function self.actionList.luaRenderItem(button, index, data)
		self:renderActionButton(button, data)
	end

	function self.actionList.luaClick(button, data)
		self:playAction(data)
	end

	function self.btnVoice.luaClick()
		self:onBtnVoice()
	end
end

function TeamRoomSocialComponent:initView()
	self:initTeamMessage()
	self:initTeamAction()
	self:refreshBtnVoiceState({
		inSpeechRoom = pg.game.speech:checkMemberInRoom(pg.me.uid)
	})

	self.voice = VoiceUIComponent.new(self, self.btnSpeak.transform, {
		isTeamRoom = true,
		needLoadRes = false,
		compName = "voice"
	})

	self:refreshVoiceVisible()
	self.someoneUWidget:SetActive(false)
end

function TeamRoomSocialComponent:refreshVoiceVisible()
	local isMultiPlayerTeam = pg.me and pg.me:isInTeam(true) or false

	self.btnVoice:SetActive(isMultiPlayerTeam)

	if self.voice then
		self.voice:refreshVisible()
	end
end

function TeamRoomSocialComponent:initTeamMessage()
	pg.game.chat:setTeamMiniChatWidget(self.btnChat)
end

function TeamRoomSocialComponent:onShow()
	self:initTeamMessage()
end

function TeamRoomSocialComponent:onHide()
	pg.game.chat:clearTeamMiniChatWidget()
end

function TeamRoomSocialComponent:initTeamAction()
	local data = {}

	self.firstAction = nil

	for key, action in pairs(AppearanceAction) do
		if action.teamUp == 1 then
			local item = {
				configId = key,
				icon = action.icon
			}

			table.insert(data, item)

			if self.firstAction == nil then
				self.firstAction = item
			end
		end
	end

	self.actionList:SetList(data)

	if self.firstAction then
		self:renderActionButton(self.btnDefaultAction, self.firstAction)
	end
end

function TeamRoomSocialComponent:playAction(data)
	if data and data.configId and self.ctrl.uiScene then
		self.ctrl.uiScene:playTeamRoomAni(data.configId)
	end
end

function TeamRoomSocialComponent:onDefaultActionClick()
	self:playAction(self.firstAction)
end

function TeamRoomSocialComponent:renderActionButton(button, action)
	local objectReference = button:GetComponent("ObjectReference")
	local iconUImage = objectReference:GetRefValue("iconUImage")

	iconUImage.url = action.icon
end

function TeamRoomSocialComponent:onBtnVoice()
	if not pg.game.speech:checkMemberInRoom(pg.me.uid) then
		pg.me:operateRtcRoomMember(true, {
			notifyDenied = true
		})
	else
		pg.me:operateRtcRoomMember(false)
	end
end

function TeamRoomSocialComponent:refreshBtnVoiceState(info)
	local inSpeechRoom = info and info.inSpeechRoom or false

	self.btnVoice:TryChangePage("State", inSpeechRoom and 0 or 1)
	self.chatUComponent:TryChangePage("FreeTalk", 0)

	local objectReference = self.btnVoice.transform:GetComponent("ObjectReference")
	local txtNameUText = objectReference:GetRefValue("txtNameUText")

	ClientTextUtils.setText(txtNameUText, inSpeechRoom and pg.getGameString("QUIT_SPEECH_ROOM") or pg.getGameString("JOIN_SPEECH_ROOM"))

	if inSpeechRoom then
		self:hideSomeoneUWidget()
	end
end

function TeamRoomSocialComponent:onSpeechRoomMemberStateChange()
	if self.ctrl.refreshTeamInfo then
		self.ctrl:refreshTeamInfo()
	end

	if self.ctrl.refreshFocusedMemberConsoleBarState then
		self.ctrl:refreshFocusedMemberConsoleBarState()
	end
end

function TeamRoomSocialComponent:onSpeechRoomMemberEnter()
	if self.someoneWidgetTimer then
		self:killTimer(self.someoneWidgetTimer)

		self.someoneWidgetTimer = nil
	end

	if self.someoneUWidget.gameObject.activeSelf then
		self.someoneUWidget:InvokeCallback(CS.XGUI.EInvokeTime.Show)
	else
		self.someoneUWidget:SetActive(true)
	end

	local objectReference = self.someoneUWidget.transform:GetComponent("ObjectReference")
	local txtSomeoneUSDFText = objectReference:GetRefValue("txtSomeoneUSDFText")

	ClientTextUtils.setText(txtSomeoneUSDFText, pg.getGameString("SOMEONE_ENTER_SPEECH_ROOM"))

	self.someoneWidgetTimer = self:startTimer(function()
		self:hideSomeoneUWidget()
	end, 5)
end

function TeamRoomSocialComponent:hideSomeoneUWidget()
	if self.someoneWidgetTimer then
		self:killTimer(self.someoneWidgetTimer)

		self.someoneWidgetTimer = nil
	end

	self.someoneUWidget:SetActive(false)
end

function TeamRoomSocialComponent:onDestroy()
	pg.game.chat:clearTeamMiniChatWidget()
	UIComponent.onDestroy(self)
end

return TeamRoomSocialComponent
