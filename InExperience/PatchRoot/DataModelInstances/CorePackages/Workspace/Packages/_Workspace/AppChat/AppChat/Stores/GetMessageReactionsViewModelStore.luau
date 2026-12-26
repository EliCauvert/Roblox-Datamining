-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local GetMessageReactionsStoreModule = require(AppChat.Stores.GetMessageReactionsStore)
local CreateMessageReactionsViewModelStoreModule = require(script.createMessageReactionsViewModelStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateMessageReactionsViewModelStoreModule (copy), GetMessageReactionsStoreModule (copy)
	return CreateMessageReactionsViewModelStoreModule(GetMessageReactionsStoreModule(false))
end)