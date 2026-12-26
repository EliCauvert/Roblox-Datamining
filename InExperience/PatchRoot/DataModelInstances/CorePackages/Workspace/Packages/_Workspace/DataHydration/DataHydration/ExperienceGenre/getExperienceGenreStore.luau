-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateExperienceGenreStoreModule = require(script.Parent.createExperienceGenreStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateExperienceGenreStoreModule (copy)
	return CreateExperienceGenreStoreModule()
end)