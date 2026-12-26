-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local SignalsModule = require(AppChat.Parent.Signals)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local CreateConversationMessageViewModelStoreModule = require(script.createConversationMessageViewModelStore)

return SignalsModule.createComputed(function()
	-- upvalues: GetConversationMessageStoreModule (copy), GetConversationMessageListStoreModule (copy), CreateConversationMessageViewModelStoreModule (copy)
	return CreateConversationMessageViewModelStoreModule(GetConversationMessageStoreModule(false), (GetConversationMessageListStoreModule(false)))
end)