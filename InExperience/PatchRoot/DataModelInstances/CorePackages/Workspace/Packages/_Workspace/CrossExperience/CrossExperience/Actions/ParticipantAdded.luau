-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local DependenciesModule = require(CrossExperience.dependencies)
local _ = require(CrossExperience.Types)

return DependenciesModule.Rodux.makeActionCreator(script.Name, function(Participant)
	return { payload = { participant = Participant } }
end)