-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CalculatePotentialAudibilityModule = require(script:FindFirstAncestor("SceneUnderstanding").audio.calculatePotentialAudibility)

return function(p1): boolean
	-- upvalues: CalculatePotentialAudibilityModule (copy)
	return CalculatePotentialAudibilityModule(p1) > 0.01
end