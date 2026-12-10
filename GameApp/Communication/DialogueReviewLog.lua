-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Communication\\DialogueReviewLog.lua

local Lume = require("Core.Common.lume")
local DialogueReviewLog = {}
local _review_log = {}

function DialogueReviewLog.getReviewLog()
	return _review_log
end

function DialogueReviewLog.clearLog()
	Lume.clear(_review_log)
end

function DialogueReviewLog.addPlayerChoiceReviewLog(branchText, dialogId, chatType)
	_review_log[#_review_log + 1] = {
		isChoice = true,
		branchText = branchText,
		dialogId = dialogId,
		chatType = chatType
	}
end

function DialogueReviewLog.addChoiceReviewLog(log)
	if log then
		_review_log[#_review_log + 1] = log
	end
end

function DialogueReviewLog.openDialogReview(closeCb)
	if pg.global.ui.dialogReview ~= nil then
		pg.global.ui.dialogReview:open(_review_log, nil, closeCb)
	end
end

return DialogueReviewLog
