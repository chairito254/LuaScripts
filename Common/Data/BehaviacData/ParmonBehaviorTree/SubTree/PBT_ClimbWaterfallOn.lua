-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_ClimbWaterfallOn.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_ClimbWaterfallOn = {
	behavior = {
		useForRoute = false,
		name = "ParmonBehaviorTree/SubTree/PBT_ClimbWaterfallOn",
		agenttype = "CombatAgent",
		version = 7,
		properties = {},
		pars = {
			{
				type = "vector<float>",
				name = "tClimbWaterfallOnPos",
				value = "0:",
				const = {}
			},
			{
				type = "vector<float>",
				name = "tClimbWaterfallOnRot",
				value = "0:",
				const = {}
			},
			{
				type = "float",
				const = 0,
				name = "tClimbWaterfallOnYaw",
				value = "0"
			}
		},
		attachments = {},
		node = {
			id = "1",
			class = "Sequence",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						id = "2",
						class = "Action",
						properties = {
							{
								Method = {
									func = "turnToYaw",
									params = {
										{
											field = "tClimbWaterfallOnYaw"
										},
										{
											const = false
										},
										{
											const = 5
										},
										{
											const = false
										},
										{
											const = 1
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
				},
				{
					node = {
						id = "4",
						class = "Action",
						properties = {
							{
								Method = {
									func = "switchToClimbWaterfallOn",
									params = {
										{
											field = "tClimbWaterfallOnPos"
										},
										{
											field = "tClimbWaterfallOnRot"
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
		}
	}
}

return PBT_ClimbWaterfallOn
