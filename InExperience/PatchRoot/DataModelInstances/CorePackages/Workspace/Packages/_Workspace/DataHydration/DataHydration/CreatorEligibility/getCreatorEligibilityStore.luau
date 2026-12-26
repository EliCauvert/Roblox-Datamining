-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateCreatorEligibilityStoreModule = require(script.Parent.createCreatorEligibilityStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateCreatorEligibilityStoreModule (copy)
	return CreateCreatorEligibilityStoreModule()
end)