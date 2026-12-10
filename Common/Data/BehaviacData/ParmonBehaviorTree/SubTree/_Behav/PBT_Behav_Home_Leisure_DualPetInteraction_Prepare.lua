-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\_Behav\\PBT_Behav_Home_Leisure_DualPetInteraction_Prepare.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_Behav_Home_Leisure_DualPetInteraction_Prepare = {
	behavior = {
		version = 76,
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/_Behav/PBT_Behav_Home_Leisure_DualPetInteraction_Prepare",
		useForRoute = false,
		properties = {},
		pars = {
			{
				const = 2,
				type = "float",
				name = "tSpeed",
				value = "2"
			},
			{
				type = "SpeedRateType",
				name = "tSpeedRateType",
				value = "Mid",
				const = BaseEnum.SpeedRateType.Mid
			},
			{
				const = 0,
				type = "int",
				name = "tActorId",
				value = "0"
			}
		},
		attachments = {},
		node = {
			class = "Selector",
			id = "53",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						class = "Sequence",
						id = "57",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Condition",
									id = "56",
									properties = {
										{
											Operator = "NotEqual"
										},
										{
											Opl = {
												field = "tActorId"
											}
										},
										{
											Opr = {
												const = 0
											}
										}
									},
									attachments = {},
									children = {}
								}
							},
							{
								node = {
									class = "Action",
									id = "58",
									properties = {
										{
											Method = {
												func = "moveToTarget",
												params = {
													{
														field = "tActorId"
													},
													{
														const = 2
													},
													{
														const = 0
													},
													{
														const = false
													},
													{
														const = true
													},
													{
														const = true
													},
													{
														field = "tSpeed"
													},
													{
														const = BaseEnum.MoveUpdateLevel.Normal
													},
													{
														const = BaseEnum.PathFindType.Auto
													},
													{
														field = "tSpeedRateType"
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
				},
				{
					node = {
						class = "Sequence",
						id = "62",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Condition",
									id = "61",
									properties = {
										{
											Operator = "Equal"
										},
										{
											Opl = {
												field = "tActorId"
											}
										},
										{
											Opr = {
												const = 0
											}
										}
									},
									attachments = {},
									children = {}
								}
							},
							{
								node = {
									class = "Noop",
									id = "63",
									properties = {},
									attachments = {},
									children = {}
								}
							}
						}
					}
				}
			}
		}
	}
}

return PBT_Behav_Home_Leisure_DualPetInteraction_Prepare
