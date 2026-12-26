-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateMomentsReactionsStoreModule = require(script.Parent.createMomentsReactionsStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateMomentsReactionsStoreModule (copy)
	return CreateMomentsReactionsStoreModule()
end)