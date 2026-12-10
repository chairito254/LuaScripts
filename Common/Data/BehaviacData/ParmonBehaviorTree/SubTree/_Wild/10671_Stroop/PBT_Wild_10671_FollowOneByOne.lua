-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\_Wild\\10671_Stroop\\PBT_Wild_10671_FollowOneByOne.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_Wild_10671_FollowOneByOne = {
	behavior = {
		useForRoute = false,
		agenttype = "CombatAgent",
		name = "ParmonBehaviorTree/SubTree/_Wild/10671_Stroop/PBT_Wild_10671_FollowOneByOne",
		version = 30,
		properties = {},
		pars = {
			{
				value = "0",
				const = 0,
				type = "int",
				name = "tFollowEntActorID"
			},
			{
				value = "0",
				const = 0,
				type = "float",
				name = "tFollowStopDist"
			},
			{
				value = "0",
				const = 0,
				type = "float",
				name = "tRandomFloat"
			}
		},
		attachments = {},
		node = {
			id = "1",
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
						id = "2",
						class = "Sequence",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									id = "12",
									class = "IfElse",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												id = "14",
												class = "Condition",
												properties = {
													{
														Operator = "Equal"
													},
													{
														Opl = {
															func = "checkHasFormation",
															params = {
																{
																	field = "tFollowEntActorID"
																}
															}
														}
													},
													{
														Opr = {
															const = true
														}
													}
												},
												attachments = {},
												children = {}
											}
										},
										{
											node = {
												id = "26",
												class = "Sequence",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															id = "20",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "waitTime",
																		params = {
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
															id = "30",
															class = "Assignment",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "tRandomFloat"
																	}
																},
																{
																	Opr = {
																		func = "getRandomFloat",
																		params = {
																			{
																				const = 25
																			},
																			{
																				const = 30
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
															id = "10",
															class = "Action",
															properties = {
																{
																	Method = {
																		func = "followTargetWithFormation",
																		params = {
																			{
																				field = "tFollowEntActorID"
																			},
																			{
																				field = "tRandomFloat"
																			},
																			{
																				const = 0.1
																			},
																			{
																				const = 2
																			},
																			{
																				const = 4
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
												id = "15",
												class = "Noop",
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

return PBT_Wild_10671_FollowOneByOne
