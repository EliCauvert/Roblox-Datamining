local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local PromiseModule = require(Parent.Promise)
local _ = require(AppChat.Models.ConversationChannels)
local ReloadedMessagesForConversationsModule = require(AppChat.Conversations.Actions.ReloadedMessagesForConversations)
local MultiGetConversationDetailsModule = require(AppChat.Conversations.Thunks.multiGetConversationDetails)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil

return function(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), CryoModule (copy), PromiseModule (copy), ReloadedMessagesForConversationsModule (copy), MultiGetConversationDetailsModule (copy)
	return function(p2)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), CryoModule (upval), p1 (copy), PromiseModule (upval), ReloadedMessagesForConversationsModule (upval), MultiGetConversationDetailsModule (upval)
		local ConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false) else nil
		local Conversations = if FFlagAppChatUseSignalsForConversationsModule then nil else p2:getState().ChatAppReducer.Conversations
		local FilterResult = CryoModule.List.filter(p1, function(p3): boolean
			-- upvalues: ConversationStoreModule (copy), Conversations (copy)
			local Conversation = if ConversationStoreModule then ConversationStoreModule.getConversation(p3, false) else Conversations[p3]
			
			return Conversation ~= nil and Conversation.source == "channels"
		end)
		
		if #FilterResult == 0 then
			return PromiseModule.resolve()
		else
			p2:dispatch(ReloadedMessagesForConversationsModule(FilterResult))
			
			return p2:dispatch(MultiGetConversationDetailsModule(FilterResult))
		end
	end
end