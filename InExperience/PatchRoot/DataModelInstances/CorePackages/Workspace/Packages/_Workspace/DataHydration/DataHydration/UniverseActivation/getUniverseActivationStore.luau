-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateUniverseActivationStoreModule = require(script.Parent.createUniverseActivationStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateUniverseActivationStoreModule (copy)
	return CreateUniverseActivationStoreModule()
end)