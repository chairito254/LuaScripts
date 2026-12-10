-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_TryAttachPassenger.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_TryAttachPassenger = {
	behavior = {
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/PBT_TryAttachPassenger",
		useForRoute = false,
		version = 14,
		properties = {},
		pars = {
			{
				name = "tBeTakeTargetId",
				type = "int",
				value = "0",
				const = 0
			}
		},
		attachments = {},
		node = {
			id = "14",
			class = "Action",
			properties = {
				{
					Method = {
						func = "tryAttachPassenger",
						params = {
							{
								field = "tBeTakeTargetId"
							},
							{
								const = 5
							}
						}
					}
				},
				{
					ResultOption = "BT_INVALID"
				},
				{
					ResultResumeOption = "BT_ResumeSelf"
				}
			},
			attachments = {},
			children = {}
		}
	}
}

return PBT_TryAttachPassenger
