-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\PBT_10681_PatrolCrab.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_10681_PatrolCrab = {
	behavior = {
		version = 11,
		useForRoute = false,
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/PBT_10681_PatrolCrab",
		properties = {},
		pars = {
			{
				const = 0,
				type = "int",
				name = "tFollowEntActorID",
				value = "0"
			},
			{
				const = 2,
				type = "float",
				name = "tFollowStopDist",
				value = "2"
			},
			{
				const = 0,
				type = "float",
				name = "tStartFollowDist",
				value = "0"
			}
		},
		attachments = {},
		node = {
			class = "DecoratorLoop",
			id = "55",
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
						class = "Sequence",
						id = "56",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Compute",
									id = "58",
									properties = {
										{
											Operator = "Add"
										},
										{
											Opl = {
												field = "tStartFollowDist"
											}
										},
										{
											Opr1 = {
												field = "tFollowStopDist"
											}
										},
										{
											Opr2 = {
												const = 2
											}
										}
									},
									attachments = {},
									children = {}
								}
							},
							{
								node = {
									class = "IfElse",
									id = "59",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Condition",
												id = "60",
												properties = {
													{
														Operator = "Greater"
													},
													{
														Opl = {
															func = "getDistByTgt",
															params = {
																{
																	field = "tFollowEntActorID"
																},
																{
																	const = false
																},
																{
																	const = false
																},
																{
																	const = 0
																}
															}
														}
													},
													{
														Opr = {
															field = "tStartFollowDist"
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
												id = "57",
												properties = {
													{
														Method = {
															func = "moveToTarget",
															params = {
																{
																	field = "tFollowEntActorID"
																},
																{
																	field = "tFollowStopDist"
																},
																{
																	const = 5
																},
																{
																	const = false
																},
																{
																	const = true
																},
																{
																	const = false
																},
																{
																	const = 0
																},
																{
																	const = BaseEnum.MoveUpdateLevel.VeryFast
																},
																{
																	const = BaseEnum.PathFindType.Auto
																},
																{
																	const = BaseEnum.SpeedRateType.Fast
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
										},
										{
											node = {
												class = "Noop",
												id = "61",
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
		}
	}
}

return PBT_10681_PatrolCrab
