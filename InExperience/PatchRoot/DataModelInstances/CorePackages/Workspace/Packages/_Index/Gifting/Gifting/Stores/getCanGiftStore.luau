-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local SignalsModule = require(Gifting.Parent.Signals)
local CreateCanGiftStoreModule = require(Gifting.Stores.createCanGiftStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateCanGiftStoreModule (copy)
	return CreateCanGiftStoreModule()
end)