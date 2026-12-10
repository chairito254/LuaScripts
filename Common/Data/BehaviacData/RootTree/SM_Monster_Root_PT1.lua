-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\RootTree\\SM_Monster_Root_PT1.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local SM_Monster_Root_PT1 = {
	behavior = {
		version = 5,
		name = "RootTree/SM_Monster_Root_PT1",
		useForRoute = false,
		agenttype = "PuppetAgent",
		properties = {},
		pars = {},
		attachments = {},
		node = {
			class = "Selector",
			id = "1",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						class = "ReferencedBehavior",
						id = "2",
						properties = {
							{
								ReferenceBehavior = {
									const = "PBT_Noop"
								}
							},
							{
								subTreeProperties = {}
							}
						},
						attachments = {
							{
								class = "Precondition",
								transition = false,
								effector = false,
								precondition = true,
								id = "15",
								properties = {
									{
										BinaryOperator = "And"
									},
									{
										Operator = "Equal"
									},
									{
										Opl = {
											func = "getRootState"
										}
									},
									{
										Opr2 = {
											const = BaseEnum.EBTRootState.ST_Root_Dead
										}
									},
									{
										Phase = "Both"
									}
								}
							}
						},
						children = {}
					}
				},
				{
					node = {
						class = "ReferencedBehavior",
						id = "0",
						properties = {
							{
								ReferenceBehavior = {
									field = "Param_ST_AutoCombat"
								}
							}
						},
						attachments = {
							{
								class = "Precondition",
								transition = false,
								effector = false,
								precondition = true,
								id = "20",
								properties = {
									{
										BinaryOperator = "And"
									},
									{
										Operator = "Equal"
									},
									{
										Opl = {
											func = "checkHasParmonPlan"
										}
									},
									{
										Opr2 = {
											const = false
										}
									},
									{
										Phase = "Both"
									}
								}
							},
							{
								class = "Precondition",
								transition = false,
								effector = false,
								precondition = true,
								id = "21",
								properties = {
									{
										BinaryOperator = "And"
									},
									{
										Operator = "Equal"
									},
									{
										Opl = {
											func = "getRootState"
										}
									},
									{
										Opr2 = {
											const = BaseEnum.EBTRootState.ST_Root_Combat
										}
									},
									{
										Phase = "Both"
									}
								}
							}
						},
						children = {}
					}
				}
			}
		}
	}
}

return SM_Monster_Root_PT1
