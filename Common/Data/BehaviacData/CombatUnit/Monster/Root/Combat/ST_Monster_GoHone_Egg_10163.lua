-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Data\\BehaviacData\\CombatUnit\\Monster\\Root\\Combat\\ST_Monster_GoHone_Egg_10163.lua

local BaseEnum = require("Common.Data.BehaviacData.BaseEnum.BaseEnum")
local Enums = require("Common.AI.Behaviac.Enums")
local ST_Monster_GoHone_Egg_10163 = {
	behavior = {
		name = "CombatUnit/Monster/Root/Combat/ST_Monster_GoHone_Egg_10163",
		version = 188,
		useForRoute = false,
		agenttype = "PuppetAgent",
		properties = {},
		pars = {
			{
				name = "CurrentDistToTarget",
				const = 0,
				type = "float",
				value = "0"
			},
			{
				name = "CurrentBoxDistToTarget",
				const = 0,
				type = "float",
				value = "0"
			},
			{
				name = "goBackDist",
				const = 0,
				type = "float",
				value = "0"
			},
			{
				name = "skillStopDist",
				const = 0,
				type = "float",
				value = "0"
			},
			{
				name = "tWeight_Group_SideWalk",
				const = 100,
				type = "int",
				value = "100"
			},
			{
				name = "tWeight_Group_Wait",
				const = 100,
				type = "int",
				value = "100"
			},
			{
				name = "tWeight_Group_Angry",
				const = 100,
				type = "int",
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
