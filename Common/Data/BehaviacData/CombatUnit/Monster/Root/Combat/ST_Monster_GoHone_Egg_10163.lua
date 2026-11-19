-- chunkname: @E:\\dev\\jkroot\\ws\\workspace\\WinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_GoHone_Egg_10163.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_GoHone_Egg_10163 = {
	behavior = {
		version = 188,
		agenttype = "PuppetAgent",
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_GoHone_Egg_10163",
		useForRoute = false,
		properties = {},
		pars = {
			{
				const = 0,
				type = "float",
				name = "CurrentDistToTarget",
				value = "0"
			},
			{
				const = 0,
				type = "float",
				name = "CurrentBoxDistToTarget",
				value = "0"
			},
			{
				const = 0,
				type = "float",
				name = "goBackDist",
				value = "0"
			},
			{
				const = 0,
				type = "float",
				name = "skillStopDist",
				value = "0"
			},
			{
				const = 100,
				type = "int",
				name = "tWeight_Group_SideWalk",
				value = "100"
			},
			{
				const = 100,
				type = "int",
				name = "tWeight_Group_Wait",
				value = "100"
			},
			{
				const = 100,
				type = "int",
				name = "tWeight_Group_Angry",
				value = "100"
			}
		},
		attachments = {},
		node = {
			id = "344",
			class = "Sequence",
			properties = {},
			attachments = {},
			children = {
				{
					node = {
						id = "768",
						class = "Action",
						properties = {
							{
								Method = {
									func = "gotoBornPos",
									params = {
										{
											const = -1
										}
									}
								}
							},
							{
								ResultOption = "BT_INVALID"
							},
							{
								ResultResumeOption = "BT_NextNode"
							}
						},
						attachments = {},
						children = {}
					}
				},
				{
					node = {
						id = "769",
						class = "Action",
						properties = {
							{
								Method = {
									func = "switchToSneak"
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

return ST_Monster_GoHone_Egg_10163
