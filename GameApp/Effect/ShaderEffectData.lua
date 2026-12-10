-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\GameApp\\Effect\\ShaderEffectData.lua

local data = {
	switchAppearDissolve = {
		endValue = 10,
		changeMatResId = "$Eff_Merge_GeomDissolve_01.mat",
		presetName = "CharacterEdgeDissolve",
		recipeName = "modelDissolve",
		startValue = -0.1,
		duration = 0.5,
		pos = {
			0,
			0,
			0
		}
	},
	switchAppearDissolveTall = {
		endValue = 50,
		changeMatResId = "$Eff_Merge_GeomDissolve_01.mat",
		height = 4,
		presetName = "CharacterEdgeDissolve",
		recipeName = "modelDissolve",
		startValue = -0.1,
		duration = 0.5,
		pos = {
			0,
			0,
			0
		}
	},
	shaderFrozen = {
		stopKey = "shaderFrozen",
		recipeName = "shaderFrozen",
		endValue = 1
	},
	shaderPhyFrozen = {
		stopKey = "shaderPhyFrozen",
		recipeName = "shaderPhyFrozen",
		endValue = 1
	},
	switchSpecialSuitDissolveIn = {
		endValue = 8,
		presetName = "Eff_Avatar_Girl_G10062_Fashion_Pose_Show_Mirror_02_Sun_Into",
		recipeName = "modelDissolve",
		startValue = -3,
		duration = 100,
		pos = {
			0,
			-9,
			6
		}
	},
	switchSpecialSuitDissolveOut = {
		endValue = 4.9,
		presetName = "Eff_Avatar_Girl_G10062_Fashion_Pose_Show_Mirror_02_Sun_Into",
		recipeName = "modelDissolve",
		startValue = 0,
		duration = 100,
		pos = {
			0,
			-6,
			-6
		}
	}
}

return data
