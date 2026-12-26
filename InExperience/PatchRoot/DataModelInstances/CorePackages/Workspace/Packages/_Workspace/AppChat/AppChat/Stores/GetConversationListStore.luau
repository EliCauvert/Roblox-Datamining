-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetConversationViewModelStoreModule = require(AppChat.Stores.GetConversationViewModelStore)
local CreateConversationListStoreModule = require(script.createConversationListStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateConversationListStoreModule (copy), GetConversationStoreModule (copy), GetConversationViewModelStoreModule (copy)
	return CreateConversationListStoreModule(GetConversationStoreModule(false), GetConversationViewModelStoreModule(false))
end)