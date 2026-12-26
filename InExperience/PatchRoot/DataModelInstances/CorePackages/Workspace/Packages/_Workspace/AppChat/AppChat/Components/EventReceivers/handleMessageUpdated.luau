-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetMessageReactionsStoreModule = require(AppChat.Stores.GetMessageReactionsStore)
local QueueConversationDetailsFetchModule = require(AppChat.Stores.Networking.queueConversationDetailsFetch)
local QueueMessageReactionsFetchModule = require(AppChat.Stores.GetMessageReactionsStore.queueMessageReactionsFetch)
local _ = require(script.Parent.CommunicationChannelsTypes)

return function(p1)
	-- upvalues: GetConversationStoreModule (copy), QueueConversationDetailsFetchModule (copy), GetMessageReactionsStoreModule (copy), QueueMessageReactionsFetchModule (copy)
	if not table.find(p1.Updated, "Reactions") then return end
	if GetConversationStoreModule(false).getConversation(p1.ChannelId, false) ~= nil then
		QueueConversationDetailsFetchModule(p1.ChannelId)
	end
	if GetMessageReactionsStoreModule(false).hasMessageReactions(p1.MessageId) then
		QueueMessageReactionsFetchModule(p1.ChannelId, p1.MessageId)
	end
end