-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local CreateConversationViewModelStoreModule = require(script.createConversationViewModelStore)

return SignalsModule.createComputed(function()
	-- upvalues: GetConversationStoreModule (copy), GetConversationMessageStoreModule (copy), GetConversationMessageListStoreModule (copy), CreateConversationViewModelStoreModule (copy)
	return CreateConversationViewModelStoreModule(GetConversationStoreModule(false), GetConversationMessageStoreModule(false), (GetConversationMessageListStoreModule(false)))
end)