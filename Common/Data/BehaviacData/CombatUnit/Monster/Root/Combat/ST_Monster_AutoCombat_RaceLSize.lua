-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_AutoCombat_RaceLSize.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_AutoCombat_RaceLSize = {
	behavior = {
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_AutoCombat_RaceLSize",
		useForRoute = false,
		version = 49,
		agenttype = "PuppetAgent",
		properties = {},
		pars = {
			{
				name = "skillWeightA",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightB",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightC",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightD",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightE",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightF",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightG",
				type = "int",
				const = 1,
				value = "1"
			},
			{
				name = "skillWeightH",
				type = "int",
				const = 1,
				value = "1"
			}
		},
		attachments = {},
		node = {
			class = "DecoratorLoop",
			id = "39",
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
						class = "Sequence",
						id = "4",
						properties = {},
						attachments = {},
						children = {
							{
								node = {
									class = "Assignment",
									id = "49",
									properties = {
										{
											CastRight = "false"
										},
										{
											Opl = {
												field = "tgt"
											}
										},
										{
											Opr = {
												func = "getTarget"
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
									id = "48",
									properties = {
										{
											Operator = "NotEqual"
										},
										{
											Opl = {
												field = "tgt"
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
									class = "IfElse",
									id = "79",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "And",
												id = "80",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															class = "Condition",
															id = "81",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightA"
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
															class = "Condition",
															id = "82",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightB"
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
															class = "Condition",
															id = "83",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightC"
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
															class = "Condition",
															id = "89",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightD"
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
															class = "Condition",
															id = "90",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightE"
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
															class = "Condition",
															id = "91",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightF"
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
															class = "Condition",
															id = "92",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightG"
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
															class = "Condition",
															id = "119",
															properties = {
																{
																	Operator = "Equal"
																},
																{
																	Opl = {
																		field = "skillWeightH"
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
													}
												}
											}
										},
										{
											node = {
												class = "Sequence",
												id = "84",
												properties = {},
												attachments = {},
												children = {
													{
														node = {
															class = "Assignment",
															id = "85",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightA"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "86",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightB"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "87",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightC"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "94",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightD"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "95",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightE"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "96",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightF"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "97",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightG"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
																}
															},
															attachments = {},
															children = {}
														}
													},
													{
														node = {
															class = "Assignment",
															id = "118",
															properties = {
																{
																	CastRight = "false"
																},
																{
																	Opl = {
																		field = "skillWeightH"
																	}
																},
																{
																	Opr = {
																		const = 1
																	}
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
												id = "88",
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
									id = "69",
									properties = {},
									attachments = {},
									children = {
										{
											node = {
												class = "SelectorProbability",
												id = "56",
												properties = {
													{
														UntilSuccessOrEnd = true
													}
												},
												attachments = {},
												children = {
													{
														node = {
															class = "DecoratorWeight",
															id = "54",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightA"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "74",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "70",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightA"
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
																					id = "59",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870003
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "65",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightB"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "75",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "76",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightB"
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
																					id = "67",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870004
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "55",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightC"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "77",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "78",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightC"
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
																					id = "61",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870005
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "98",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightD"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "99",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "101",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightD"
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
																					id = "100",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870330
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "102",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightE"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "103",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "105",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightE"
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
																					id = "104",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870340
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "106",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightF"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "107",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "109",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightF"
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
																					id = "108",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870350
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "110",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightG"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "111",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "113",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightG"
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
																					id = "112",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870360
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
																}
															}
														}
													},
													{
														node = {
															class = "DecoratorWeight",
															id = "114",
															properties = {
																{
																	DecorateWhenChildEnds = "false"
																},
																{
																	Weight = {
																		field = "skillWeightH"
																	}
																}
															},
															attachments = {},
															children = {
																{
																	node = {
																		class = "Sequence",
																		id = "115",
																		properties = {},
																		attachments = {},
																		children = {
																			{
																				node = {
																					class = "Assignment",
																					id = "116",
																					properties = {
																						{
																							CastRight = "false"
																						},
																						{
																							Opl = {
																								field = "skillWeightH"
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
																					id = "117",
																					properties = {
																						{
																							Method = {
																								func = "castSkill",
																								params = {
																									{
																										field = "tgt"
																									},
																									{
																										const = 11870512
																									},
																									{
																										const = false
																									},
																									{
																										const = 0
																									},
																									{
																										const = true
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
				}
			}
		}
	}
}

return ST_Monster_AutoCombat_RaceLSize
