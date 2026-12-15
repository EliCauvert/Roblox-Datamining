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
local AppChatMessageFetchRetryDelayMs = game:DefineFastInt("AppChatMessageFetchRetryDelayMs", 500)

local function fetchNextBatch(p1, Callback, p2, p3, p4)
	-- upvalues: NewResult (copy), PromiseModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), GetConversationMessageViewModelStoreModule (copy), AppChatNetworkingModule (copy), RoduxNetworkingModule (copy), AppChatMessageFetchRetryDelayMs (copy), fetchNextBatch (copy), IsUncommittedMessageModule (copy), GetNewestWithNilPreviousMessageIdModule (copy)
	if p3 <= p4 then
		NewResult:info("Max depth reached ({}), stopping recursive message fetching", p4)
		
		return PromiseModule.resolve()
	end
	if FFlagAppChatUseSignalsForConversationsModule then
		if p2 == nil then
			NewResult:info("Conversation not found, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		end
		if not GetConversationStoreModule(false).getConversation(p2, false) then
			NewResult:info("Conversation not found, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		end
		local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
		local ConversationMessageListStore = ConversationMessageViewModelStoreModule.conversationMessageListStore
		local ConversationMessageStore = ConversationMessageViewModelStoreModule.conversationMessageStore
		local Metadata = ConversationMessageListStore.getMetadata(p2, false)
		
		if Metadata ~= nil and Metadata.fetchedOldest == true then
			NewResult:info("Already fetched oldest message, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		end
		if AppChatNetworkingModule.rodux.GetOlderMessages.getStatus(p1:getState(), p2) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching then
			NewResult:info("Messages are currently being fetched, waiting before trying again")
			
			return PromiseModule.delay(AppChatMessageFetchRetryDelayMs / 1000):andThen(function()
				-- upvalues: fetchNextBatch (upval), p1 (copy), Callback (copy), p2 (copy), p3 (copy), p4 (copy)
				return fetchNextBatch(p1, Callback, p2, p3, p4)
			end)
		end
		local OrderedIds = ConversationMessageListStore.getOrderedIds(p2, false)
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
		local NextPageCursor = if Metadata == nil then nil else Metadata.nextPageCursor
		NewResult:info("Fetching batch {} of older messages for conversation {}", p4, p2)
		
		return p1:dispatch(Callback(p2, v1, NextPageCursor)):andThen(function()
			-- upvalues: NewResult (upval), p4 (copy), fetchNextBatch (upval), p1 (copy), Callback (copy), p2 (copy), p3 (copy)
			NewResult:info("Fetched batch {}, continuing to fetch next batch", p4)
			
			return fetchNextBatch(p1, Callback, p2, p3, p4 + 1)
		end)
	else
		local ChatAppReducer = p1:getState().ChatAppReducer
		
		if not ChatAppReducer or not ChatAppReducer.Conversations then
			NewResult:info("No conversations in state, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		end
		local Conversation = ChatAppReducer.Conversations[p2]
		
		if not Conversation then
			NewResult:info("Conversation not found, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		elseif Conversation.fetchedOldestMessage then
			NewResult:info("Already fetched oldest message, stopping recursive message fetching")
			
			return PromiseModule.resolve()
		elseif AppChatNetworkingModule.rodux.GetOlderMessages.getStatus(p1:getState(), p2) == RoduxNetworkingModule.Enum.NetworkStatus.Fetching then
			NewResult:info("Messages are currently being fetched, waiting before trying again")
			
			return PromiseModule.delay(AppChatMessageFetchRetryDelayMs / 1000):andThen(function()
				-- upvalues: fetchNextBatch (upval), p1 (copy), Callback (copy), p2 (copy), p3 (copy), p4 (copy)
				return fetchNextBatch(p1, Callback, p2, p3, p4)
			end)
		else
			local NewestWithNilPreviousMessageIdModule = GetNewestWithNilPreviousMessageIdModule(Conversation.messages)
			NewResult:info("Fetching batch {} of older messages for conversation {}", p4, p2)
			
			return p1:dispatch(Callback(p2, NewestWithNilPreviousMessageIdModule, Conversation.nextCursor)):andThen(function()
				-- upvalues: NewResult (upval), p4 (copy), fetchNextBatch (upval), p1 (copy), Callback (copy), p2 (copy), p3 (copy)
				NewResult:info("Fetched batch {}, continuing to fetch next batch", p4)
				
				return fetchNextBatch(p1, Callback, p2, p3, p4 + 1)
			end)
		end
	end
end

return function(p5, p6, p7)
	-- upvalues: NewResult (copy), fetchNextBatch (copy), PromiseModule (copy)
	NewResult:info("Starting to fetch all remaining older messages for conversation {}", p6)
	
	return function(p8)
		-- upvalues: fetchNextBatch (upval), p5 (copy), p6 (copy), p7 (copy), NewResult (upval), PromiseModule (upval)
		return fetchNextBatch(p8, p5, p6, p7, 0):catch(function(Err)
			-- upvalues: NewResult (upval), PromiseModule (upval)
			NewResult:warning("Error fetching all remaining older messages: {}", Err)
			
			return PromiseModule.reject(Err)
		end)
	end
end