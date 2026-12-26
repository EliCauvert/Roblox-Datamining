-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateCreatorCreditStoreModule = require(script.Parent.createCreatorCreditStore)
local _ = require(script.Parent.types)

return SignalsModule.createComputed(function()
	-- upvalues: CreateCreatorCreditStoreModule (copy)
	return CreateCreatorCreditStoreModule()
end)