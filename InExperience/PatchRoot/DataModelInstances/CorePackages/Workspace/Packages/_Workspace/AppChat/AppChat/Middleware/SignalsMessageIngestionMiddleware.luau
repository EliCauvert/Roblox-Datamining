local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local SharedFlagsModule = require(Parent.SharedFlags)
local BuildConversationMessageFromApiModule = require(AppChat.Stores.Ingestion.buildConversationMessageFromApi)
local IngestBatchModule = require(AppChat.Stores.Ingestion.ingestBatch)
local IngestOperationModule = require(AppChat.Stores.Ingestion.IngestOperation)
local ConversationsModule = require(AppChat.Conversations)
local ReceivedMessages = ConversationsModule.Actions.ReceivedMessages
local ReconciledPushHistoryModule = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local SendingMessage = ConversationsModule.Actions.SendingMessage
local SentMessage = ConversationsModule.Actions.SentMessage
local MessageModerated = ConversationsModule.Actions.MessageModerated
local MessageFailedToSend = ConversationsModule.Actions.MessageFailedToSend
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local ReloadedMessagesForConversationsModule = require(AppChat.Conversations.Actions.ReloadedMessagesForConversations)
local ReceivedChannelsMigrationConflictModule = require(AppChat.Conversations.Actions.ReceivedChannelsMigrationConflict)
local _ = require(AppChat.MessageData.Types)
local EnumsModule = require(AppChat.MessageData.Enums)
local MessageStatus = EnumsModule.MessageStatus
local MessageType = EnumsModule.MessageType
local MessageVisibility = EnumsModule.MessageVisibility
local GetFFlagEnableSocialCardsFunction = SharedFlagsModule.GetFFlagEnableSocialCards
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local GetMessageReactionsStoreModule = require(AppChat.Stores.GetMessageReactionsStore)
local GetMessageReactionsViewModelStoreModule = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local ParseIsoDateUnixMillisModule = require(AppChat.Utils.parseIsoDateUnixMillis)
local FFlagAppChatIncrementalPaginationProjectionModule = require(AppChat.Flags.FFlagAppChatIncrementalPaginationProjection)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil
local FFlagAppChatEnableReactions = SharedFlagsModule.FFlagAppChatEnableReactions
local FFlagAppChatRefreshHistoryOnPush = SharedFlagsModule.FFlagAppChatRefreshHistoryOnPush
local GetFFlagAppChatEnableManualTranslationModule = require(AppChat.Flags.getFFlagAppChatEnableManualTranslation)

local function _(p1, p2, p3, Hidden)
	-- upvalues: MessageStatus (copy), MessageVisibility (copy)
	return if p1 then MessageStatus.Pending elseif p2 then MessageStatus.Failed elseif p3 then MessageStatus.Moderated elseif Hidden == MessageVisibility.Hidden then MessageStatus.Hidden else MessageStatus.Default
end

local function extractLegacyTimestamp(Sent)
	if Sent == nil or typeof(Sent) ~= "table" then
		return nil
	end
	if Sent.ToIsoDate then
		return Sent:ToIsoDate()
	end
	local UnixTimestamp = nil
	
	if Sent.GetUnixTimestamp then
		UnixTimestamp = Sent:GetUnixTimestamp()
	elseif Sent.UnixTimestamp then
		UnixTimestamp = Sent.UnixTimestamp
	end
	if UnixTimestamp and UnixTimestamp > 0 then
		local Success, Result = pcall(DateTime.fromUnixTimestamp, UnixTimestamp)
		
		if Success and Result then
			return Result:ToIsoDate()
		end
	end
	return nil
end

local function buildFromLegacy(Message, ConversationId)
	-- upvalues: extractLegacyTimestamp (copy), MessageType (copy), GetFFlagEnableSocialCardsFunction (copy), MessageStatus (copy), MessageVisibility (copy)
	local Failed = Message.failed
	local Moderated = Message.moderated
	local Visibility = Message.visibility
	
	return {
		id = Message.id or Message.messageId,
		type = if Message.messageType == "System" then MessageType.System else MessageType.User,
		content = Message.content,
		created_at = extractLegacyTimestamp(Message.sent),
		sender_user_id = if Message.senderTargetId then tonumber(Message.senderTargetId) else nil,
		moderation_type = Message.moderationType,
		visibility = Message.visibility,
		preview_content = Message.previewContent,
		content_to_display = Message.contentToDisplay or Message.content,
		replies_to = if Message.repliesTo and Message.repliesTo.id then {
			id = Message.repliesTo.id,
			content = Message.repliesTo.content,
			sender_user_id = if Message.repliesTo.senderTargetId then tonumber(Message.repliesTo.senderTargetId) else nil,
			created_at = extractLegacyTimestamp(Message.repliesTo.sent),
			type = if Message.repliesTo.messageType == "System" then MessageType.System else MessageType.User
		} else nil,
		cards = if GetFFlagEnableSocialCardsFunction() then Message.cards else nil,
		filtered_for_receivers = Message.filteredForReceivers,
		is_previewable = Message.isPreviewable,
		conversationId = ConversationId,
		status = if Message.isSending then MessageStatus.Pending elseif Failed then MessageStatus.Failed elseif Moderated then MessageStatus.Moderated elseif Visibility == MessageVisibility.Hidden then MessageStatus.Hidden else MessageStatus.Default,
		stableKey = Message.stableKey or (Message.stable_key or (Message.id or Message.messageId))
	}
end

local function clearConversationStores(p1, ConversationId)
	-- upvalues: FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), GetMessageReactionsViewModelStoreModule (copy)
	local OrderedIds = p1.conversationMessageListStore.getOrderedIds(ConversationId)
	
	for _, orderedId in OrderedIds do
		p1.conversationMessageStore.removeMessage(orderedId)
	end
	if FFlagAppChatEnableReactions then
		GetMessageReactionsStoreModule(false).evictMessageReactions(OrderedIds)
		GetMessageReactionsViewModelStoreModule(false).evictMessages(OrderedIds)
	end
	p1.evictConversation(ConversationId)
	p1.conversationMessageListStore.clearConversation(ConversationId)
end

local _ = function(p2)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy)
	return FFlagAppChatUseSignalsForConversationsModule and (p2 ~= nil and GetConversationStoreModule(false).isConversationRemoved(p2))
end

local _ = function(p2)
	-- upvalues: ParseIsoDateUnixMillisModule (copy)
	local CreatedAtUnixMillis = nil
	if p2 then
		CreatedAtUnixMillis = p2.createdAtUnixMillis
		
		if not CreatedAtUnixMillis then
			return (ParseIsoDateUnixMillisModule(p2.created_at))
		end
	else
		CreatedAtUnixMillis = nil
	end
	return CreatedAtUnixMillis
end

local function handleReconciledPushHistory(p2, p3)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), BuildConversationMessageFromApiModule (copy), MessageStatus (copy), ParseIsoDateUnixMillisModule (copy), FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy)
	local ConversationId = p2.conversationId
	
	if FFlagAppChatUseSignalsForConversationsModule and (ConversationId ~= nil and GetConversationStoreModule(false).isConversationRemoved(ConversationId)) then return end
	local List = {}
	local t = {}
	
	for _, message in p2.messages do
		table.insert(List, message.id)
		t[message.id] = BuildConversationMessageFromApiModule(message, ConversationId)
	end
	if #List == 0 then return end
	local ConversationMessageStore = p3.conversationMessageStore
	local ConversationMessageListStore = p3.conversationMessageListStore
	local NewerBoundaryId = p2.newerBoundaryId
	
	if NewerBoundaryId and not t[NewerBoundaryId] and ConversationMessageListStore.getIndex(ConversationId, NewerBoundaryId, false) then
		table.insert(List, 1, NewerBoundaryId)
	end
	ConversationMessageListStore.batchMutations(function()
		-- upvalues: ConversationMessageStore (copy), t (copy), ConversationMessageListStore (copy), ConversationId (copy), List (copy), MessageStatus (upval), ParseIsoDateUnixMillisModule (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStoreModule (upval), p2 (copy)
		ConversationMessageStore.upsertMessages(t)
		ConversationMessageListStore.reconcileHistory(ConversationId, List, function(p4, p5)
			-- upvalues: ConversationMessageStore (upval), MessageStatus (upval), ParseIsoDateUnixMillisModule (upval)
			local Message = ConversationMessageStore.getMessage(p4, false)
			
			if Message and Message.status == MessageStatus.Pending then
				return true
			else
				local CreatedAtUnixMillis = if Message then Message.createdAtUnixMillis or ParseIsoDateUnixMillisModule(Message.created_at) else nil
				local Message1 = ConversationMessageStore.getMessage(p5, false)
				local CreatedAtUnixMillis1 = if Message1 then Message1.createdAtUnixMillis or ParseIsoDateUnixMillisModule(Message1.created_at) else nil
				
				return if CreatedAtUnixMillis and CreatedAtUnixMillis1 and CreatedAtUnixMillis ~= CreatedAtUnixMillis1 then CreatedAtUnixMillis1 < CreatedAtUnixMillis else nil
			end
		end)
		
		if FFlagAppChatEnableReactions then
			GetMessageReactionsStoreModule(false).ingestMessageReactions(p2.messages)
		end
	end)
end

local function ingestConversationsFromResponse(ResponseBody, _)
	-- upvalues: CryoModule (copy), BuildConversationMessageFromApiModule (copy), IngestBatchModule (copy), IngestOperationModule (copy)
	if not ResponseBody or not ResponseBody.conversations then return end
	for _, conversation in ResponseBody.conversations do
		local Id = conversation.id
		
		if Id and conversation.messages then
			IngestBatchModule(Id, CryoModule.List.filterMap(conversation.messages, function(p4)
				-- upvalues: BuildConversationMessageFromApiModule (upval), Id (copy)
				return if p4 and p4.id then BuildConversationMessageFromApiModule(p4, Id) else nil
			end), IngestOperationModule.Prepend)
		end
	end
end

local function handleTranslateUserMessageSucceeded(p4, p5)
	-- upvalues: FFlagAppChatIncrementalPaginationProjectionModule (copy)
	local PostBody = p4.postBody
	local ResponseBody = p4.responseBody
	
	if PostBody and PostBody.conversation_id and PostBody.message_id and ResponseBody then
		p5.conversationMessageStore.updateMessage(PostBody.message_id, { content_to_display = ResponseBody.content_to_display })
		
		if FFlagAppChatIncrementalPaginationProjectionModule then
			p5.conversationMessageListStore.publishMessageUpdates(PostBody.conversation_id, { PostBody.message_id })
		end
	end
end

local function handleReceivedChannelsMigrationConflict(_, p4)
	-- upvalues: FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), GetMessageReactionsViewModelStoreModule (copy)
	p4.conversationMessageStore.clear()
	p4.conversationMessageListStore.clear()
	p4.evictAll()
	
	if FFlagAppChatEnableReactions then
		GetMessageReactionsStoreModule(false).clear()
		GetMessageReactionsViewModelStoreModule(false).evictAll()
	end
end

local config = {
	[ReceivedMessages.name] = function(p4, _)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), CryoModule (copy), buildFromLegacy (copy), IngestBatchModule (copy), IngestOperationModule (copy)
		local ConversationId = p4.conversationId
		local Messages = p4.messages
		
		if FFlagAppChatUseSignalsForConversationsModule and (ConversationId ~= nil and GetConversationStoreModule(false).isConversationRemoved(ConversationId)) then return end
		if Messages and ConversationId then
			IngestBatchModule(ConversationId, CryoModule.List.filterMap(Messages, function(p5)
				-- upvalues: buildFromLegacy (upval), ConversationId (copy)
				return if p5 and p5.id then buildFromLegacy(p5, ConversationId) else nil
			end), IngestOperationModule.Prepend)
		end
	end,
	[SendingMessage.name] = function(p4, _)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), buildFromLegacy (copy), MessageStatus (copy), IngestBatchModule (copy), IngestOperationModule (copy)
		local ConversationId = p4.conversationId
		local Message = p4.message
		
		if FFlagAppChatUseSignalsForConversationsModule and (ConversationId ~= nil and GetConversationStoreModule(false).isConversationRemoved(ConversationId)) then return end
		if Message and Message.id and ConversationId then
			local FromLegacy = buildFromLegacy(Message, ConversationId)
			FromLegacy.status = MessageStatus.Pending
			IngestBatchModule(ConversationId, { FromLegacy }, IngestOperationModule.Prepend)
		end
	end,
	[SentMessage.name] = function(p4, p5)
		local ConversationId = p4.conversationId
		local MessageId = p4.messageId
		
		if ConversationId and MessageId then
			p5.conversationMessageListStore.removeMessage(ConversationId, MessageId)
			p5.conversationMessageStore.removeMessage(MessageId)
		end
	end,
	[MessageModerated.name] = function(p4, p5)
		-- upvalues: MessageStatus (copy), FFlagAppChatIncrementalPaginationProjectionModule (copy)
		local MessageId = p4.messageId
		
		if MessageId then
			p5.conversationMessageStore.updateMessage(MessageId, { status = MessageStatus.Moderated })
			
			if FFlagAppChatIncrementalPaginationProjectionModule and p4.conversationId then
				p5.conversationMessageListStore.publishMessageUpdates(p4.conversationId, { MessageId })
			end
		end
	end,
	[MessageFailedToSend.name] = function(p4, p5)
		-- upvalues: MessageStatus (copy), FFlagAppChatIncrementalPaginationProjectionModule (copy)
		local MessageId = p4.messageId
		
		if MessageId then
			p5.conversationMessageStore.updateMessage(MessageId, { status = MessageStatus.Failed })
			
			if FFlagAppChatIncrementalPaginationProjectionModule and p4.conversationId then
				p5.conversationMessageListStore.publishMessageUpdates(p4.conversationId, { MessageId })
			end
		end
	end,
	[AppChatNetworkingModule.rodux.GetOlderMessages.Succeeded.name] = function(p4, p5)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), CryoModule (copy), BuildConversationMessageFromApiModule (copy), IngestBatchModule (copy), IngestOperationModule (copy), FFlagAppChatRefreshHistoryOnPush (copy)
		local ConversationId = p4.queryArgs and p4.queryArgs.conversation_id
		local ResponseBody = p4.responseBody
		
		if FFlagAppChatUseSignalsForConversationsModule and (ConversationId ~= nil and GetConversationStoreModule(false).isConversationRemoved(ConversationId)) then return end
		if ConversationId and ResponseBody then
			local NextCursor = ResponseBody.next_cursor
			local NextCursor1 = if NextCursor == "" then nil else NextCursor
			
			if ResponseBody.messages then
				local IngestBatchModuleResult = IngestBatchModule(ConversationId, CryoModule.List.filterMap(ResponseBody.messages, function(p6)
					-- upvalues: BuildConversationMessageFromApiModule (upval), ConversationId (copy)
					return if p6 and p6.id then BuildConversationMessageFromApiModule(p6, ConversationId) else nil
				end), IngestOperationModule.AppendAndAdvanceCursor, NextCursor1)
				
				if FFlagAppChatRefreshHistoryOnPush then
					p5.conversationMessageListStore.confirmHistoryPage(ConversationId, p4.queryArgs.cursor, IngestBatchModuleResult, ResponseBody.messages)
					
					return
				end
			elseif FFlagAppChatUseSignalsForConversationsModule then
				p5.conversationMessageListStore.updatePagination(ConversationId, NextCursor1, NextCursor1 == nil)
			end
		end
	end,
	[AppChatNetworkingModule.rodux.GetNewerMessages.Succeeded.name] = function(p4, p5)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), CryoModule (copy), BuildConversationMessageFromApiModule (copy), IngestBatchModule (copy), IngestOperationModule (copy), FFlagAppChatRefreshHistoryOnPush (copy)
		local ConversationId = p4.queryArgs and p4.queryArgs.conversation_id
		local ResponseBody = p4.responseBody
		
		if FFlagAppChatUseSignalsForConversationsModule and (ConversationId ~= nil and GetConversationStoreModule(false).isConversationRemoved(ConversationId)) then return end
		if ConversationId and ResponseBody then
			if ResponseBody.messages then
				local IngestBatchModuleResult = IngestBatchModule(ConversationId, CryoModule.List.filterMap(ResponseBody.messages, function(p6)
					-- upvalues: BuildConversationMessageFromApiModule (upval), ConversationId (copy)
					return if p6 and p6.id then BuildConversationMessageFromApiModule(p6, ConversationId) else nil
				end), IngestOperationModule.Prepend)
				
				if FFlagAppChatRefreshHistoryOnPush then
					p5.conversationMessageListStore.confirmHistoryPage(ConversationId, p4.queryArgs.cursor, IngestBatchModuleResult, ResponseBody.messages)
				end
			end
			if FFlagAppChatUseSignalsForConversationsModule then
				local Metadata = p5.conversationMessageListStore.getMetadata(ConversationId, false)
				local NextCursor = if ResponseBody.next_cursor == "" then nil else ResponseBody.next_cursor
				
				if (Metadata == nil or Metadata.nextPageCursor == nil) and NextCursor ~= nil then
					p5.conversationMessageListStore.updatePagination(ConversationId, NextCursor, Metadata ~= nil and Metadata.fetchedOldest)
				end
			end
		end
	end,
	[AppChatNetworkingModule.rodux.GetUserConversations.Succeeded.name] = function(p4, p5)
		-- upvalues: ingestConversationsFromResponse (copy)
		ingestConversationsFromResponse(p4.responseBody, p5)
	end,
	[AppChatNetworkingModule.rodux.GetConversationDetails.Succeeded.name] = function(p4, p5)
		-- upvalues: ingestConversationsFromResponse (copy)
		ingestConversationsFromResponse(p4.responseBody, p5)
	end,
	[AppChatNetworkingModule.rodux.MultiGetConversationDetails.Succeeded.name] = function(p4, p5)
		-- upvalues: ingestConversationsFromResponse (copy)
		ingestConversationsFromResponse(p4.responseBody, p5)
	end,
	[RemovedConversationModule.name] = function(p4, p5)
		-- upvalues: clearConversationStores (copy)
		local ConversationId = p4.conversationId
		
		if ConversationId then
			clearConversationStores(p5, ConversationId)
		end
	end,
	[ReloadedMessagesForConversationsModule.name] = function(p4, p5)
		-- upvalues: clearConversationStores (copy)
		local ConversationIds = p4.conversationIds
		
		if ConversationIds then
			for _, conversationId in ConversationIds do
				clearConversationStores(p5, conversationId)
			end
		end
	end
}

if FFlagAppChatUseSignalsForConversationsModule then
	config[ReceivedChannelsMigrationConflictModule.name] = handleReceivedChannelsMigrationConflict
	
	if GetFFlagAppChatEnableManualTranslationModule() then
		config[AppChatNetworkingModule.rodux.TranslateUserMessage.Succeeded.name] = handleTranslateUserMessageSucceeded
	end
end
if FFlagAppChatRefreshHistoryOnPush then
	config[ReconciledPushHistoryModule.name] = handleReconciledPushHistory
end
return function(Callback, _)
	-- upvalues: config (copy), GetConversationMessageViewModelStoreModule (copy)
	return function(p6)
		-- upvalues: Callback (copy), config (upval), GetConversationMessageViewModelStoreModule (upval)
		local CallbackResult = Callback(p6)
		local Entry: (any, any) -> () = config[p6.type]
		
		if Entry then
			Entry(p6, GetConversationMessageViewModelStoreModule(false))
		end
		return CallbackResult
	end
end