-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreatePlaceDetailsStoreModule = require(script.Parent.createPlaceDetailsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreatePlaceDetailsStoreModule (copy)
	return CreatePlaceDetailsStoreModule()
end)