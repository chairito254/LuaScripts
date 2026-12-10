-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_TryDeteachPassenger.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_TryDeteachPassenger = {
	behavior = {
		useForRoute = false,
		version = 12,
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/PBT_TryDeteachPassenger",
		properties = {},
		pars = {
			{
				value = "0",
				const = 0,
				name = "tBeTakeTargetId",
				type = "int"
			}
		},
		attachments = {},
		node = {
			id = "13",
			class = "Action",
			properties = {
				{
					Method = {
						func = "tryDetachPassenger",
						params = {
							{
								field = "tBeTakeTargetId"
							},
							{
								const = 0
							},
							{
								const = 0.15
							},
							{
								const = 6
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

return PBT_TryDeteachPassenger
