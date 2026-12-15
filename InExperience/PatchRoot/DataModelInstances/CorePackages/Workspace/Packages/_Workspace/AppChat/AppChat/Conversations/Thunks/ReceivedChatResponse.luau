local AppChat = script:FindFirstAncestor("AppChat")
local ReceivedMessagesModule = require(AppChat.Conversations.Actions.ReceivedMessages)
local MessageModelModule = require(AppChat.Models.MessageModel)
local ReportAnalyticsForNewMessagesModule = require(AppChat.Utils.reportAnalyticsForNewMessages)
local NewResult = require(AppChat.Logger):new(script.Name)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local IsUncommittedMessageModule = require(AppChat.MessageData.isUncommittedMessage)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)

return function(p1, p2, p3)
	-- upvalues: MessageModelModule (copy), ReportAnalyticsForNewMessagesModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), NewResult (copy), GetConversationMessageViewModelStoreModule (copy), IsUncommittedMessageModule (copy), ReceivedMessagesModule (copy)
	return function(p4)
		-- upvalues: MessageModelModule (upval), p2 (copy), p1 (copy), p3 (copy), ReportAnalyticsForNewMessagesModule (upval), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), NewResult (upval), GetConversationMessageViewModelStoreModule (upval), IsUncommittedMessageModule (upval), ReceivedMessagesModule (upval)
		local FromSentChannelsApiResult = MessageModelModule.fromSentChannelsApi(p2, p1, p3)
		
		if not FromSentChannelsApiResult then return end
		ReportAnalyticsForNewMessagesModule(FromSentChannelsApiResult, p1)
		
		if FFlagAppChatUseSignalsForConversationsModule then
			if not (if p1 == nil then nil else GetConversationStoreModule(false).getConversation(p1, false)) then
				NewResult:warning("Dropping ReceivedChatResponse because conversation {} is no longer in state", p1)
				
				return
			end
			local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
			local ConversationMessageStore = ConversationMessageViewModelStoreModule.conversationMessageStore
			
			for _, PreviousMessageId in ConversationMessageViewModelStoreModule.conversationMessageListStore.getOrderedIds(p1, false) do
				if not IsUncommittedMessageModule((ConversationMessageStore.getMessage(PreviousMessageId, false))) then
					FromSentChannelsApiResult.previousMessageId = PreviousMessageId
					break
				end
			end
			p4:dispatch(ReceivedMessagesModule(p1, { FromSentChannelsApiResult }))
			
			return
		else
			local Conversation = p4:getState().ChatAppReducer.Conversations[p1]
			
			if not Conversation then
				NewResult:warning("Dropping ReceivedChatResponse because conversation {} is no longer in state", p1)
				
				return
			end
			if Conversation.messages:Length() > 0 then
				FromSentChannelsApiResult.previousMessageId = Conversation.messages:Last().id
			end
			p4:dispatch(ReceivedMessagesModule(p1, { FromSentChannelsApiResult }))
		end
	end
end