-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local CreateModeratedItemsStoreModule = require(script.createModeratedItemsStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateModeratedItemsStoreModule (copy)
	return CreateModeratedItemsStoreModule()
end)