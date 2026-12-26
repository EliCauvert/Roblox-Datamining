-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagBuildExperienceLibrary = require(script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent.SharedFlags).FFlagBuildExperienceLibrary

return {
	isViewer = function(p1)
		-- upvalues: FFlagBuildExperienceLibrary (copy)
		local p2 = p1 or game
		
		return FFlagBuildExperienceLibrary and (p2:GetEngineFeature("IsTeamCreateViewerEnabled") and p2:GetService("RunService"):IsTeamCreateViewer())
	end
}