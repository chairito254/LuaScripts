-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\ParmonBehaviorTree\\SubTree\\_Behav\\PBT_Behav_Home_Leisure_DualPetInteraction_Action.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local PBT_Behav_Home_Leisure_DualPetInteraction_Action = {
	behavior = {
		useForRoute = false,
		name = "ParmonBehaviorTree/SubTree/_Behav/PBT_Behav_Home_Leisure_DualPetInteraction_Action",
		agenttype = "CombatAgent",
		version = 73,
		properties = {},
		pars = {
			{
				value = "0",
				type = "string",
				const = "0",
				name = "tEmojiKey"
			},
			{
				value = "",
				type = "string",
				const = "",
				name = "tAnimationStartKey"
			},
			{
				value = "",
				type = "string",
				const = "",
				name = "tAnimationLoopKey"
			},
			{
				value = "",
				type = "string",
				const = "",
				name = "tAnimationEndKey"
			},
			{
				value = "0",
				type = "int",
				const = 0,
				name = "tActorId"
			},
			{
				value = "5",
				type = "float",
				const = 5,
				name = "tAnimationTime"
			},
			{
				value = "5",
				type = "float",
				const = 5,
				name = "tEmojiTime"
			}
		},
		attachments = {},
		node = {
			class = "Sequence",
			id = "39",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						class = "Selector",
						id = "65",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Action",
									id = "45",
									properties = {
										{
											Method = {
												func = "showEmojiBubble",
												params = {
													{
														field = "tEmojiKey"
													},
													{
														field = "tEmojiTime"
													},
													{
														const = false
													},
													{
														const = true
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
									class = "Noop",
									id = "66",
									properties = {},
									attachments = {},
									children = {}
								}
							}
						}
					}
				},
				{
					node = {
						class = "Selector",
						id = "48",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Sequence",
									id = "51",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "Action",
												id = "68",
												properties = {
													{
														Method = {
															func = "turnToTarget",
															params = {
																{
																	field = "tActorId"
																},
																{
																	const = false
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
												class = "Action",
												id = "69",
												properties = {
													{
														Method = {
															func = "playPhaseAction",
															params = {
																{
																	field = "tAnimationStartKey"
																},
																{
																	field = "tAnimationLoopKey"
																},
																{
																	field = "tAnimationEndKey"
																},
																{
																	field = "tAnimationTime"
																},
																{
																	const = ""
																},
																{
																	const = false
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
									class = "Noop",
									id = "64",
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

return PBT_Behav_Home_Leisure_DualPetInteraction_Action
