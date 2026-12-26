-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateCreatorAnalyticsStoreModule = require(script.Parent.createCreatorAnalyticsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateCreatorAnalyticsStoreModule (copy)
	return CreateCreatorAnalyticsStoreModule()
end)