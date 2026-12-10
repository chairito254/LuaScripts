-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_10511_Follow.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_10511_Follow = {
	behavior = {
		agenttype = "CombatAgent",
		version = 9,
		name = "ParmonBehaviorTree/SubTree/PBT_10511_Follow",
		useForRoute = false,
		properties = {},
		pars = {
			{
				const = 0,
				name = "tTargetActorId",
				type = "int",
				value = "0"
			},
			{
				const = 0,
				name = "Speed",
				type = "float",
				value = "0"
			},
			{
				const = 0,
				name = "StopDist",
				type = "float",
				value = "0"
			}
		},
		attachments = {},
		node = {
			id = "6",
			class = "DecoratorLoop",
			properties = {
				{
					Count = {
						const = -1
					}
				},
				{
					DecorateWhenChildEnds = "false"
				},
				{
					DoneWithinFrame = "false"
				}
			},
			attachments = {},
			children = {
				{
					node = {
						id = "4",
						class = "Action",
						properties = {
							{
								Method = {
									func = "moveToTarget",
									params = {
										{
											field = "tTargetActorId"
										},
										{
											field = "StopDist"
										},
										{
											const = 10
										},
										{
											const = false
										},
										{
											const = false
										},
										{
											const = true
										},
										{
											field = "Speed"
										},
										{
											const = BaseEnum.MoveUpdateLevel.VeryFast
										},
										{
											const = BaseEnum.PathFindType.Voxel
										},
										{
											const = BaseEnum.SpeedRateType.Slow
										},
										{
											const = 0
										},
										{
											const = false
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

return PBT_10511_Follow
