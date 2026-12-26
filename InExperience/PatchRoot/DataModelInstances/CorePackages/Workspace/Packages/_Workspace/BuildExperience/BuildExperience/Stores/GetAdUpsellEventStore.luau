-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("BuildExperience").Parent.Signals)
local CreateAdUpsellEventStoreModule = require(script.createAdUpsellEventStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateAdUpsellEventStoreModule (copy)
	return CreateAdUpsellEventStoreModule()
end)