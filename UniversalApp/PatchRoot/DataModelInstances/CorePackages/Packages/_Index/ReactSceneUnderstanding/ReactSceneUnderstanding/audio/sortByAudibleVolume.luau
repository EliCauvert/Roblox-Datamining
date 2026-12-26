-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local CryoModule = require(ReactSceneUnderstanding.Parent.Cryo)
local SceneUnderstandingModule = require(ReactSceneUnderstanding.Parent.SceneUnderstanding)

return function(p1)
	-- upvalues: CryoModule (copy), SceneUnderstandingModule (copy)
	return CryoModule.List.sort(CryoModule.List.filter(p1, SceneUnderstandingModule.isAudible), function(p2, p3): boolean
		-- upvalues: SceneUnderstandingModule (upval)
		local PotentialAudibility = SceneUnderstandingModule.calculatePotentialAudibility(p2)
		
		return SceneUnderstandingModule.calculatePotentialAudibility(p3) < PotentialAudibility
	end)
end