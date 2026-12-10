-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_AutoCombat_10683_ExCrab_BossRush.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_AutoCombat_10683_ExCrab_BossRush = {
	behavior = {
		version = 2,
		useForRoute = false,
		agenttype = "PuppetAgent",
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_AutoCombat_10683_ExCrab_BossRush",
		properties = {},
		pars = {
			{
				value = "0",
				type = "int",
				name = "ExStompTargetActorId",
				const = 0
			}
		},
		attachments = {},
		node = {
			class = "DecoratorLoop",
			id = "1",
			properties = {
				{
					Count = {
						const = -1
					}
				},
				{
					DecorateWhenChildEnds = "true"
				},
				{
					DoneWithinFrame = "false"
				}
			},
			attachments = {},
			children = {
				{
					node = {
						class = "Selector",
						id = "8",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Sequence",
									id = "16",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Assignment",
												id = "19",
												properties = {
													{
														CastRight = "false"
													},
													{
														Opl = {
															field = "ExStompTargetActorId"
														}
													},
													{
														Opr = {
															func = "getEntityCacheValue",
															params = {
																{
																	const = "Boss10683ExStompTargetId"
																}
															}
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												class = "Condition",
												id = "20",
												properties = {
													{
														Operator = "Greater"
													},
													{
														Opl = {
															field = "ExStompTargetActorId"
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
												id = "21",
												properties = {
													{
														Method = {
															func = "setEntityCacheValue",
															params = {
																{
																	const = "Boss10683ExStompTargetId"
																},
																{
																	const = 0
																}
															}
														}
													},
													{
														ResultOption = "BT_INVALID"
													},
													{
														ResultResumeOption = "BT_None"
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												class = "Action",
												id = "18",
												properties = {
													{
														Method = {
															func = "castSkill",
															params = {
																{
																	field = "ExStompTargetActorId"
																},
																{
																	const = 16811220
																},
																{
																	const = false
																},
																{
																	const = 0
																},
																{
																	const = false
																},
																{
																	const = BaseEnum.CastAbilitySourceType.Normal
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
									class = "Action",
									id = "17",
									properties = {
										{
											Method = {
												func = "waitTime",
												params = {
													{
														const = 0.05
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
		}
	}
}

return ST_Monster_AutoCombat_10683_ExCrab_BossRush
