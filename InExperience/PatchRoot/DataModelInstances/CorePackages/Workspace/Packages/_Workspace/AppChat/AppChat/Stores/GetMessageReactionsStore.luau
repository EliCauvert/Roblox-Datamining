-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("AppChat").Parent.Signals)
local CreateMessageReactionsStoreModule = require(script.createMessageReactionsStore)

return SignalsModule.createComputed(function(_)
	-- upvalues: CreateMessageReactionsStoreModule (copy)
	return CreateMessageReactionsStoreModule()
end)