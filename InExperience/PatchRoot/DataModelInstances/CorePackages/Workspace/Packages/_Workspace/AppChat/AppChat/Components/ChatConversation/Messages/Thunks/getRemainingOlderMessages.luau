local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local RoduxNetworkingModule = require(AppChat.Http.RoduxNetworking)
local PromiseModule = require(Parent.Promise)
local NewResult = require(AppChat.Logger):new(script.Name)
local GetNewestWithNilPreviousMessageIdModule = require(AppChat.Components.ChatConversation.Utils.getNewestWithNilPreviousMessageId)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local IsUncommittedMessageModule = require(AppChat.MessageData.isUncommittedMessage)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)

return function(Callback, p1)
	-- upvalues: NewResult (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), AppChatNetworkingModule (copy), RoduxNetworkingModule (copy), PromiseModule (copy), GetConversationMessageViewModelStoreModule (copy), IsUncommittedMessageModule (copy), GetNewestWithNilPreviousMessageIdModule (copy)
	NewResult:info("Maybe getting older messages for {}", p1)
	
	return function(p2)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), p1 (copy), GetConversationStoreModule (upval), AppChatNetworkingModule (upval), RoduxNetworkingModule (upval), NewResult (upval), PromiseModule (upval), GetConversationMessageViewModelStoreModule (upval), IsUncommittedMessageModule (upval), Callback (copy), GetNewestWithNilPreviousMessageIdModule (upval)
		if FFlagAppChatUseSignalsForConversationsModule then
			local IsStatusMatch = AppChatNetworkingModule.rodux.GetOlderMessages.getStatus(p2:getState(), p1) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching
			
			if not (if p1 == nil then nil else GetConversationStoreModule(false).getConversation(p1, false)) then
				NewResult:info("Canceling since conversation id {} is not in local state", p1)
				
				return PromiseModule.resolve()
			end
			if IsStatusMatch then
				NewResult:info("Canceling since we are already fetching older messages for conversation id {}", p1)
				
				return PromiseModule.resolve()
			end
			local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
			local ConversationMessageListStore = ConversationMessageViewModelStoreModule.conversationMessageListStore
			local ConversationMessageStore = ConversationMessageViewModelStoreModule.conversationMessageStore
			local Metadata = ConversationMessageListStore.getMetadata(p1, false)
			
			if Metadata ~= nil and Metadata.fetchedOldest == true then
				NewResult:info("Canceling since we have already fetched the oldest message for conversation id {}", p1)
				
				return PromiseModule.resolve()
			end
			local OrderedIds = ConversationMessageListStore.getOrderedIds(p1, false)
			local v1 = nil
			local OrderedId = nil
			
			for i = #OrderedIds, 1, -1 do
				OrderedId = OrderedIds[i]
				
				if IsUncommittedMessageModule(ConversationMessageStore.getMessage(OrderedId, false)) then
					continue
				end
				v1 = OrderedId
				break
			end
			return Callback(p1, v1, if Metadata == nil then nil else Metadata.nextPageCursor)
		else
			local ChatAppReducer = p2:getState().ChatAppReducer
			
			if not ChatAppReducer or not ChatAppReducer.Conversations then
				return PromiseModule.resolve()
			end
			local Conversation = ChatAppReducer.Conversations[p1]
			local IsStatusMatch = AppChatNetworkingModule.rodux.GetOlderMessages.getStatus(p2:getState(), p1) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching
			
			if not Conversation then
				NewResult:info("Canceling since conversation id {} is not in local state", p1)
				
				return PromiseModule.resolve()
			elseif IsStatusMatch then
				NewResult:info("Canceling since we are already fetching older messages for conversation id {}", p1)
				
				return PromiseModule.resolve()
			elseif Conversation.fetchedOldestMessage then
				NewResult:info("Canceling since we have already fetched the oldest message for conversation id {}", p1)
				
				return PromiseModule.resolve()
			else
				return Callback(p1, GetNewestWithNilPreviousMessageIdModule(Conversation.messages), Conversation.nextCursor)
			end
		end
	end
end