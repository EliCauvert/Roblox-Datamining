local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ConstantsModule = require(AppChat.Constants)
local IsUncommittedMessageModule = require(AppChat.MessageData.isUncommittedMessage)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local ConversationModule = require(AppChat.Models.Conversation)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local GetConversationListStoreModule = require(AppChat.Stores.GetConversationListStore)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetConversationSearchDataHydrationModule = require(AppChat.Stores.GetConversationSearchDataHydration)
local GetMessageReactionsStoreModule = require(AppChat.Stores.GetMessageReactionsStore)
local GetMessageReactionsViewModelStoreModule = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local NetworkingChatModule = require(AppChat.Http.NetworkingChat)
local GetMessageSentUnixSecondsModule = require(AppChat.Utils.getMessageSentUnixSeconds)
local GetUnixTimestampMillisModule = require(AppChat.Utils.getUnixTimestampMillis)
local GetUnixTimestampSecondsModule = require(AppChat.Utils.getUnixTimestampSeconds)
local _ = require(AppChat.AppChatData.Types)
local FindNewestPreviewableMessageModule = require(AppChat.AppChatData.Conversations.findNewestPreviewableMessage)
local HasPreviewableMessageNewerThanModule = require(AppChat.AppChatData.Conversations.hasPreviewableMessageNewerThan)
local ShouldMarkUnreadModule = require(AppChat.AppChatData.Unread.shouldMarkUnread)
local ReconciledPushHistoryModule = require(AppChat.Conversations.Actions.ReconciledPushHistory)
local FFlagAppChatConversationLoadRetryModule = require(AppChat.Flags.FFlagAppChatConversationLoadRetry)
local FFlagAppChatAnyServerSideConversationSearchModule = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)
local FFlagAppChatDerivedConversationLatestActivityModule = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FFlagAppChatUseSignalsForConversationsAsyncModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversationsAsync)
local FFlagAppChatUseSignalsForParticipantMetadataModule = require(AppChat.Flags.FFlagAppChatUseSignalsForParticipantMetadata)
local FFlagAppChatEnableReactions = SharedFlagsModule.FFlagAppChatEnableReactions
local GetFFlagAppChatPCMFixBlockingFunction = SharedFlagsModule.getFFlagAppChatPCMFixBlocking

local function _(p1): boolean
	if typeof(p1) == "string" and p1 ~= "" then
		local Number: number? = tonumber(p1)
		
		return Number == nil or Number > 0
	else
		return false
	end
end

local function clearUserScopedFields(p1)
	-- upvalues: FFlagAppChatUseSignalsForParticipantMetadataModule (copy), FFlagAppChatUseSignalsForConversationsAsyncModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationMessageViewModelStoreModule (copy), FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), GetMessageReactionsViewModelStoreModule (copy)
	if FFlagAppChatUseSignalsForParticipantMetadataModule then
		p1.clearParticipantMetadata()
	end
	if FFlagAppChatUseSignalsForConversationsAsyncModule or FFlagAppChatUseSignalsForConversationsModule then
		p1.resetListStatus()
	end
	if FFlagAppChatUseSignalsForConversationsModule then
		p1.clearConversations(true)
		local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
		ConversationMessageViewModelStoreModule.conversationMessageStore.clear()
		ConversationMessageViewModelStoreModule.conversationMessageListStore.clear()
		ConversationMessageViewModelStoreModule.evictAll()
		
		if FFlagAppChatEnableReactions then
			GetMessageReactionsStoreModule(false).clear()
			GetMessageReactionsViewModelStoreModule(false).evictAll()
		end
	end
end

local config = {
	[ConstantsModule.OptInVariant.OsaContextCard] = {
		field = "osaAcknowledgementStatus",
		value = ConversationChannelsModule.OsaAcknowledgementStatus.Acknowledged
	},
	[ConstantsModule.OptInVariant.ChatOptInInfoCard] = {
		field = "userOptedIntoChatMessages",
		value = ConversationChannelsModule.UserOptedIntoChatMessagesStatus.OptedIn
	}
}

local function clearUsersTypingIfNeeded(p1, ConversationId)
	if ConversationId == nil then return end
	local Conversation = p1.getConversation(ConversationId, false)
	
	if Conversation ~= nil and next(Conversation.usersTyping or {}) ~= nil then
		p1.setUsersTyping(ConversationId, {})
	end
end

local function upsertConversationResponse(p1, Conversation)
	-- upvalues: ConversationChannelsModule (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), SignalsExperimentalModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), clearUsersTypingIfNeeded (copy), SearchIntroducedConversationIdsModule (copy)
	if Conversation == nil or Conversation.status == "failed" then return end
	local FromChannelsApiResult = ConversationChannelsModule.fromChannelsApi(Conversation)
	
	if FFlagAppChatAnyServerSideConversationSearchModule then
		SignalsExperimentalModule.batch(function()
			-- upvalues: p1 (copy), FromChannelsApiResult (copy), FFlagAppChatUseSignalsForConversationsModule (upval), clearUsersTypingIfNeeded (upval), SearchIntroducedConversationIdsModule (upval)
			p1.upsertConversation(FromChannelsApiResult)
			
			if FFlagAppChatUseSignalsForConversationsModule then
				clearUsersTypingIfNeeded(p1, FromChannelsApiResult.id)
			end
			SearchIntroducedConversationIdsModule.remove(FromChannelsApiResult.id)
		end)
		
		return
	end
	p1.upsertConversation(FromChannelsApiResult)
	
	if FFlagAppChatUseSignalsForConversationsModule then
		clearUsersTypingIfNeeded(p1, FromChannelsApiResult.id)
	end
end

local _ = function(p1, p2)
	-- upvalues: SignalsExperimentalModule (copy), upsertConversationResponse (copy)
	if p2 ~= nil and p2.conversations ~= nil then
		SignalsExperimentalModule.batch(function()
			-- upvalues: p2 (copy), upsertConversationResponse (upval), p1 (copy)
			for _, conversation in p2.conversations do
				upsertConversationResponse(p1, conversation)
			end
		end)
		
		return
	end
end

local _ = function(p3, p4, p5)
	-- upvalues: CryoModule (copy)
	if p4 == nil then return end
	local Conversation = p3.getConversation(p4, false)
	
	if Conversation ~= nil then
		p3.upsertConversation(CryoModule.Dictionary.join(Conversation, p5), false)
		
		return
	end
end

local function getNewestMessageUnixSeconds(p3)
	-- upvalues: GetConversationMessageViewModelStoreModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), IsUncommittedMessageModule (copy), GetMessageSentUnixSecondsModule (copy)
	if p3 == nil then
		return 0
	end
	local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
	local OrderedIds = ConversationMessageViewModelStoreModule.conversationMessageListStore.getOrderedIds(p3, false)
	
	if not FFlagAppChatUseSignalsForConversationsModule then
		local OrderedId = OrderedIds[1]
		local Message = OrderedId and ConversationMessageViewModelStoreModule.conversationMessageStore.getMessage(OrderedId, false)
		
		return Message and GetMessageSentUnixSecondsModule(Message) or 0
	end
	local Message = nil
	for _, orderedId in OrderedIds do
		Message = ConversationMessageViewModelStoreModule.conversationMessageStore.getMessage(orderedId, false)
		
		if Message ~= nil and not IsUncommittedMessageModule(Message) then
			return GetMessageSentUnixSecondsModule(Message) or 0
		end
	end
	return 0
end

local function shouldMarkConversationUnreadFromMessages(ConversationId, Messages)
	-- upvalues: ShouldMarkUnreadModule (copy), getNewestMessageUnixSeconds (copy), Players (copy)
	return Messages ~= nil and ShouldMarkUnreadModule(Messages, getNewestMessageUnixSeconds(ConversationId), (tostring(Players.LocalPlayer.UserId)))
end

local _ = function(p4)
	-- upvalues: GetConversationMessageViewModelStoreModule (copy), GetMessageSentUnixSecondsModule (copy)
	if p4.previewMessageId == nil then
		return 0
	else
		local Message = GetConversationMessageViewModelStoreModule(false).conversationMessageStore.getMessage(p4.previewMessageId, false)
		
		return Message and GetMessageSentUnixSecondsModule(Message) or 0
	end
end

local function updateConversationLastUpdatedFromMessages(p4, ConversationId, Messages, ShouldMarkConversationUnread)
	-- upvalues: FindNewestPreviewableMessageModule (copy), GetConversationMessageViewModelStoreModule (copy), GetMessageSentUnixSecondsModule (copy), GetUnixTimestampSecondsModule (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), SearchIntroducedConversationIdsModule (copy), CryoModule (copy)
	if ConversationId == nil or Messages == nil then return end
	local Conversation = p4.getConversation(ConversationId, false)
	
	if Conversation == nil then return end
	local v1 = nil
	if Conversation.previewMessageId == nil then
		v1 = 0
	else
		local Message = GetConversationMessageViewModelStoreModule(false).conversationMessageStore.getMessage(Conversation.previewMessageId, false)
		v1 = Message and GetMessageSentUnixSecondsModule(Message) or 0
	end
	local NewestPreviewableMessageModule = FindNewestPreviewableMessageModule(Messages, v1)
	local UnixTimestampSecondsModule = GetUnixTimestampSecondsModule(Conversation.lastUpdated) or 0
	
	if NewestPreviewableMessageModule ~= nil then
		local config = {
			previewMessageId = NewestPreviewableMessageModule.messageId
		}
		
		if UnixTimestampSecondsModule < NewestPreviewableMessageModule.sentUnixSeconds then
			config.lastUpdated = NewestPreviewableMessageModule.sentDateTime
			
			if FFlagAppChatAnyServerSideConversationSearchModule then
				SearchIntroducedConversationIdsModule.remove(ConversationId)
			end
		end
		if ShouldMarkConversationUnread then
			config.hasUnreadMessages = true
		end
		if ConversationId == nil then return end
		local Conversation1 = p4.getConversation(ConversationId, false)
		
		if Conversation1 ~= nil then
			p4.upsertConversation(CryoModule.Dictionary.join(Conversation1, config), false)
			
			return
		end
		return
	elseif ShouldMarkConversationUnread then
		local config = { hasUnreadMessages = true }
		
		if ConversationId == nil then return end
		local Conversation2 = p4.getConversation(ConversationId, false)
		
		if Conversation2 == nil then return end
		p4.upsertConversation(CryoModule.Dictionary.join(Conversation2, config), false)
	end
end

local function updateConversationFromMessages(p4, ConversationId, Messages, ShouldMarkConversationUnread)
	-- upvalues: FFlagAppChatAnyServerSideConversationSearchModule (copy), SearchIntroducedConversationIdsModule (copy), HasPreviewableMessageNewerThanModule (copy), GetUnixTimestampMillisModule (copy), CryoModule (copy)
	if ConversationId == nil or Messages == nil then return end
	local Conversation = p4.getConversation(ConversationId, false)
	
	if Conversation == nil then return end
	local Flag = false
	
	if FFlagAppChatAnyServerSideConversationSearchModule and SearchIntroducedConversationIdsModule.has(ConversationId) and HasPreviewableMessageNewerThanModule(Messages, GetUnixTimestampMillisModule(Conversation.lastUpdated) or 0) then
		SearchIntroducedConversationIdsModule.remove(ConversationId)
		Flag = true
	end
	local t = {}
	
	if ShouldMarkConversationUnread then
		t.hasUnreadMessages = true
	end
	if Flag or ShouldMarkConversationUnread then
		if ConversationId == nil then return end
		local Conversation1 = p4.getConversation(ConversationId, false)
		
		if Conversation1 == nil then return end
		p4.upsertConversation(CryoModule.Dictionary.join(Conversation1, t), false)
	end
end

local _ = function(p4): boolean
	local QueryArgs = if p4 == nil then nil else p4.queryArgs
	
	if type(QueryArgs) ~= "table" then
		return true
	elseif QueryArgs.pageNumber == nil then
		local Cursor = QueryArgs.cursor
		
		return Cursor == nil or Cursor == ""
	else
		return QueryArgs.pageNumber == 1
	end
end

local _ = function(p4, p5)
	-- upvalues: FFlagAppChatConversationLoadRetryModule (copy), CryoModule (copy)
	if not FFlagAppChatConversationLoadRetryModule then return end
	p5.error = CryoModule.None
	p5.isFetchingNextPage = false
	local QueryArgs = if p4 == nil then nil else p4.queryArgs
	local IsPageNumberMatch = nil
	
	if type(QueryArgs) == "table" then
		if QueryArgs.pageNumber == nil then
			local Cursor = QueryArgs.cursor
			IsPageNumberMatch = Cursor == nil or Cursor == ""
		else
			IsPageNumberMatch = QueryArgs.pageNumber == 1
		end
	else
		IsPageNumberMatch = true
	end
	if IsPageNumberMatch then
		p5.hasFetchedInitialPage = true
	end
end

local _ = function(p4, p5)
	-- upvalues: FFlagAppChatConversationLoadRetryModule (copy)
	if not FFlagAppChatConversationLoadRetryModule then return end
	p5.isFetchingNextPage = false
	local QueryArgs = if p4 == nil then nil else p4.queryArgs
	local IsPageNumberMatch = nil
	
	if type(QueryArgs) == "table" then
		if QueryArgs.pageNumber == nil then
			local Cursor = QueryArgs.cursor
			IsPageNumberMatch = Cursor == nil or Cursor == ""
		else
			IsPageNumberMatch = QueryArgs.pageNumber == 1
		end
	else
		IsPageNumberMatch = true
	end
	if IsPageNumberMatch then
		p5.error = p4 == nil or p4.error == nil or p4.error
	end
end

local function handleGetUserConversationsFailed(p4, p5)
	-- upvalues: FFlagAppChatConversationLoadRetryModule (copy)
	local config = { isFetchingConversations = false }
	
	if FFlagAppChatConversationLoadRetryModule then
		config.isFetchingNextPage = false
		local QueryArgs = if p4 == nil then nil else p4.queryArgs
		local IsPageNumberMatch = nil
		
		if type(QueryArgs) == "table" then
			if QueryArgs.pageNumber == nil then
				local Cursor = QueryArgs.cursor
				IsPageNumberMatch = Cursor == nil or Cursor == ""
			else
				IsPageNumberMatch = QueryArgs.pageNumber == 1
			end
		else
			IsPageNumberMatch = true
		end
		if IsPageNumberMatch then
			config.error = p4 == nil or p4.error == nil or p4.error
		end
	end
	p5.setListStatus(config)
end

local function handleGetConversationDetailsSucceeded(p4, p5)
	-- upvalues: SignalsExperimentalModule (copy), upsertConversationResponse (copy)
	local ResponseBody = p4.responseBody
	
	if ResponseBody ~= nil then
		if ResponseBody.conversations == nil then return end
		SignalsExperimentalModule.batch(function()
			-- upvalues: ResponseBody (copy), upsertConversationResponse (upval), p5 (copy)
			for _, conversation in ResponseBody.conversations do
				upsertConversationResponse(p5, conversation)
			end
		end)
	end
end

local function clearConversationMessageAndReactionStores(FriendConversationId)
	-- upvalues: GetConversationMessageViewModelStoreModule (copy), FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), GetMessageReactionsViewModelStoreModule (copy)
	local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
	local OrderedIds = ConversationMessageViewModelStoreModule.conversationMessageListStore.getOrderedIds(FriendConversationId, false)
	
	for _, orderedId in OrderedIds do
		ConversationMessageViewModelStoreModule.conversationMessageStore.removeMessage(orderedId)
	end
	if FFlagAppChatEnableReactions then
		GetMessageReactionsStoreModule(false).evictMessageReactions(OrderedIds)
		GetMessageReactionsViewModelStoreModule(false).evictMessages(OrderedIds)
	end
	ConversationMessageViewModelStoreModule.evictConversation(FriendConversationId)
	ConversationMessageViewModelStoreModule.conversationMessageListStore.clearConversation(FriendConversationId)
end

local function handleGetOlderMessagesSucceeded(p6, p7)
	-- upvalues: clearUsersTypingIfNeeded (copy)
	local ConversationId = p6.queryArgs and p6.queryArgs.conversation_id
	
	if p6.responseBody ~= nil then
		clearUsersTypingIfNeeded(p7, ConversationId)
	end
end

local function handleReconciledPushHistory(p6, p7)
	-- upvalues: AppChat (copy), GetConversationMessageViewModelStoreModule (copy), CryoModule (copy)
	local Conversation = p7.getConversation(p6.conversationId, false)
	
	if not Conversation then return end
	local GetPushHistoryPreviewUpdateModule = require(AppChat.Utils.getPushHistoryPreviewUpdate)
	local Message = Conversation.previewMessageId and GetConversationMessageViewModelStoreModule(false).conversationMessageStore.getMessage(Conversation.previewMessageId, false)
	local PushHistoryPreviewUpdateModule = GetPushHistoryPreviewUpdateModule(p6.messages, if Message then Message.created_at else nil, Conversation.lastUpdated)
	
	if PushHistoryPreviewUpdateModule then
		local ConversationId = p6.conversationId
		
		if ConversationId == nil then return end
		local Conversation1 = p7.getConversation(ConversationId, false)
		
		if Conversation1 == nil then return end
		p7.upsertConversation(CryoModule.Dictionary.join(Conversation1, PushHistoryPreviewUpdateModule), false)
	end
end

local config1 = {
	[AppChatNetworkingModule.rodux.CreateConversation.Succeeded.name] = function(p6, p7)
		-- upvalues: upsertConversationResponse (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), GetConversationSearchDataHydrationModule (copy)
		local ResponseBody = p6.responseBody
		upsertConversationResponse(p7, ResponseBody and (ResponseBody.conversations and ResponseBody.conversations[1]))
		
		if FFlagAppChatAnyServerSideConversationSearchModule then
			GetConversationSearchDataHydrationModule(false).invalidate()
		end
	end,
	[AppChatNetworkingModule.rodux.DuplicateConversation.Succeeded.name] = function(p6, p7)
		-- upvalues: upsertConversationResponse (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), GetConversationSearchDataHydrationModule (copy)
		local ResponseBody = p6.responseBody
		upsertConversationResponse(p7, ResponseBody and (ResponseBody.conversations and ResponseBody.conversations[1]))
		
		if FFlagAppChatAnyServerSideConversationSearchModule then
			GetConversationSearchDataHydrationModule(false).invalidate()
		end
	end,
	[AppChatNetworkingModule.rodux.GetUserConversations.Succeeded.name] = function(p6, p7)
		-- upvalues: SignalsExperimentalModule (copy), upsertConversationResponse (copy), FFlagAppChatConversationLoadRetryModule (copy), CryoModule (copy)
		local ResponseBody = p6.responseBody
		
		if ResponseBody ~= nil and ResponseBody.conversations ~= nil then
			SignalsExperimentalModule.batch(function()
				-- upvalues: ResponseBody (copy), upsertConversationResponse (upval), p7 (copy)
				for _, conversation in ResponseBody.conversations do
					upsertConversationResponse(p7, conversation)
				end
			end)
		end
		local NextCursor = p6.responseBody and p6.responseBody.next_cursor
		local config = { isFetchingConversations = false }
		
		if NextCursor == nil or NextCursor == "" then
			config.oldestConversationIsFetched = true
		end
		if FFlagAppChatConversationLoadRetryModule then
			config.error = CryoModule.None
			config.isFetchingNextPage = false
			local QueryArgs = if p6 == nil then nil else p6.queryArgs
			local IsPageNumberMatch = nil
			
			if type(QueryArgs) == "table" then
				if QueryArgs.pageNumber == nil then
					local Cursor = QueryArgs.cursor
					IsPageNumberMatch = Cursor == nil or Cursor == ""
				else
					IsPageNumberMatch = QueryArgs.pageNumber == 1
				end
			else
				IsPageNumberMatch = true
			end
			if IsPageNumberMatch then
				config.hasFetchedInitialPage = true
			end
		end
		p7.setListStatus(config)
	end,
	[AppChatNetworkingModule.rodux.GetUserConversations.Failed.name] = handleGetUserConversationsFailed,
	[AppChatNetworkingModule.rodux.GetConversationDetails.Succeeded.name] = handleGetConversationDetailsSucceeded,
	[AppChatNetworkingModule.rodux.MultiGetConversationDetails.Succeeded.name] = handleGetConversationDetailsSucceeded,
	[AppChatNetworkingModule.rodux.MarkConversation.Succeeded.name] = function(p8, p9)
		-- upvalues: CryoModule (copy)
		local ConversationIds = p8.postBody and p8.postBody.conversation_ids
		
		if ConversationIds == nil then return end
		for _, conversationId in ConversationIds do
			local config = { hasUnreadMessages = false }
			local v1 = conversationId == nil
			local Conversation = nil
			
			if not v1 then
				Conversation = p9.getConversation(conversationId, false)
				v1 = Conversation == nil
			end
			if not v1 then
				p9.upsertConversation(CryoModule.Dictionary.join(Conversation, config), false)
			end
		end
	end,
	[AppChatNetworkingModule.rodux.GetConversationsParticipantsMetadata.Succeeded.name] = function(p10, p11)
		local ResponseBody = p10.responseBody
		
		if ResponseBody == nil or ResponseBody.conversation_participants_metadata == nil then return end
		for i, value in ResponseBody.conversation_participants_metadata do
			local t = {}
			
			for i1, value1 in value.participants_metadata do
				t[i1] = {
					isPending = value1.is_pending,
					isBlocked = value1.is_blocked,
					isInviter = value1.is_inviter,
					isInvited = value1.is_invited
				}
			end
			p11.setParticipantMetadata(i, t)
		end
	end,
	[AppChatNetworkingModule.rodux.RecordModalSequenceResponse.Succeeded.name] = function(p12, p13)
		-- upvalues: ConstantsModule (copy), config (copy), ConversationChannelsModule (copy), CryoModule (copy)
		local PostBody = p12.postBody
		
		if PostBody == nil or PostBody.action_type ~= ConstantsModule.ModalAction.Accept then return end
		local Entry = config[PostBody.modal_variant]
		
		if Entry == nil then return end
		local ConversationId = PostBody.conversation_id or ConversationChannelsModule.getFriendConversationId({ PostBody.friend_id })
		local config1 = { [Entry.field] = Entry.value }
		
		if ConversationId == nil then return end
		local Conversation = p13.getConversation(ConversationId, false)
		
		if Conversation ~= nil then
			p13.upsertConversation(CryoModule.Dictionary.join(Conversation, config1), false)
			
			return
		end
	end,
	[NetworkingChatModule.GetUserConversations.Succeeded.name] = function(p12, p13)
		-- upvalues: ConversationModule (copy), FFlagAppChatConversationLoadRetryModule (copy), CryoModule (copy)
		local ResponseBody = p12.responseBody
		
		if ResponseBody == nil then return end
		for _, value in ipairs(ResponseBody) do
			p13.upsertConversation(ConversationModule.fromWeb(value))
		end
		local config = { isFetchingConversations = false }
		
		if FFlagAppChatConversationLoadRetryModule then
			config.error = CryoModule.None
			config.isFetchingNextPage = false
			local QueryArgs = if p12 == nil then nil else p12.queryArgs
			local IsPageNumberMatch = nil
			
			if type(QueryArgs) == "table" then
				if QueryArgs.pageNumber == nil then
					local Cursor = QueryArgs.cursor
					IsPageNumberMatch = Cursor == nil or Cursor == ""
				else
					IsPageNumberMatch = QueryArgs.pageNumber == 1
				end
			else
				IsPageNumberMatch = true
			end
			if IsPageNumberMatch then
				config.hasFetchedInitialPage = true
			end
		end
		p13.setListStatus(config)
		local PageSize = p12.queryArgs and p12.queryArgs.pageSize
		
		if PageSize ~= nil and #ResponseBody < PageSize then
			p13.setListStatus({ oldestConversationIsFetched = true })
		end
	end,
	[NetworkingChatModule.GetUserConversations.Failed.name] = handleGetUserConversationsFailed,
	[require(AppChat.Http.NetworkingBlocking).BlockUserById.Succeeded.name] = function(p14, p15)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetFFlagAppChatPCMFixBlockingFunction (copy), ConversationChannelsModule (copy), clearConversationMessageAndReactionStores (copy)
		if FFlagAppChatUseSignalsForConversationsModule and not GetFFlagAppChatPCMFixBlockingFunction() then return end
		local Users = p14.namedIds and p14.namedIds.users
		
		if Users == nil then return end
		local Text = tostring(Users)
		
		for _, value in p15.getConversations(false) do
			local Participants = value.participants or {}
			
			if value.type == ConversationChannelsModule.Type.OneToOne and table.find(Participants, Text) then
				p15.removeConversation(value.id, FFlagAppChatUseSignalsForConversationsModule)
				
				if FFlagAppChatUseSignalsForConversationsModule then
					clearConversationMessageAndReactionStores(value.id)
				end
			end
		end
		local FriendConversationId = ConversationChannelsModule.getFriendConversationId({ Text })
		p15.removeConversation(FriendConversationId, FFlagAppChatUseSignalsForConversationsModule)
		
		if FFlagAppChatUseSignalsForConversationsModule then
			clearConversationMessageAndReactionStores(FriendConversationId)
		end
	end,
	[require(AppChat.Conversations.Actions.ReceivedConversation).name] = function(p16, p17)
		p17.upsertConversation(p16.conversation)
	end,
	[require(AppChat.Conversations).Actions.ReceivedMessages.name] = function(p16, p17)
		-- upvalues: FFlagAppChatDerivedConversationLatestActivityModule (copy), updateConversationFromMessages (copy), updateConversationLastUpdatedFromMessages (copy), FFlagAppChatUseSignalsForConversationsModule (copy), clearUsersTypingIfNeeded (copy)
		if FFlagAppChatDerivedConversationLatestActivityModule then
			updateConversationFromMessages(p17, p16.conversationId, p16.messages, p16.shouldMarkConversationUnread)
		else
			updateConversationLastUpdatedFromMessages(p17, p16.conversationId, p16.messages, p16.shouldMarkConversationUnread)
		end
		if FFlagAppChatUseSignalsForConversationsModule then
			clearUsersTypingIfNeeded(p17, p16.conversationId)
		end
	end,
	[require(AppChat.Conversations.Actions.RemovedConversation).name] = function(p16, p17)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy)
		if p16.conversationId then
			p17.removeConversation(p16.conversationId, FFlagAppChatUseSignalsForConversationsModule)
		end
	end,
	[require(AppChat.Conversations.Actions.RenamedGroupConversation).name] = function(p16, p17)
		-- upvalues: CryoModule (copy)
		local ConversationId = p16.conversationId
		local config = {
			lastUpdated = p16.lastUpdated,
			title = p16.title,
			isDefaultTitle = p16.isDefaultTitle
		}
		
		if ConversationId == nil then return end
		local Conversation = p17.getConversation(ConversationId, false)
		
		if Conversation ~= nil then
			p17.upsertConversation(CryoModule.Dictionary.join(Conversation, config), false)
			
			return
		end
	end,
	[require(AppChat.Conversations.Actions.ChangedParticipants).name] = function(p16, p17)
		-- upvalues: CryoModule (copy)
		local ConversationId = p16.conversationId
		local config = {
			participants = p16.participants,
			lastUpdated = p16.lastUpdated,
			title = p16.title
		}
		
		if ConversationId == nil then return end
		local Conversation = p17.getConversation(ConversationId, false)
		
		if Conversation ~= nil then
			p17.upsertConversation(CryoModule.Dictionary.join(Conversation, config), false)
			
			return
		end
	end,
	[require(AppChat.Conversations.Actions.SetUserTyping).name] = function(p16, p17)
		local Conversation = p16.conversationId and p17.getConversation(p16.conversationId, false)
		
		if Conversation ~= nil then
			local Copy = table.clone(Conversation.usersTyping or {})
			Copy[p16.userId] = p16.value
			p17.setUsersTyping(p16.conversationId, Copy)
			
			return
		end
	end,
	[require(AppChat.Conversations.Actions.ConversationModerationTypeChanged).name] = function(p16, p17)
		-- upvalues: CryoModule (copy)
		local ConversationId = p16.conversationId
		local config = { moderationType = p16.moderationType }
		
		if ConversationId == nil then return end
		local Conversation = p17.getConversation(ConversationId, false)
		
		if Conversation ~= nil then
			p17.upsertConversation(CryoModule.Dictionary.join(Conversation, config), false)
			
			return
		end
	end,
	[require(AppChat.Conversations.Actions.FriendConversationCreated).name] = function(p16, p17)
		-- upvalues: FFlagAppChatAnyServerSideConversationSearchModule (copy), GetConversationSearchDataHydrationModule (copy)
		if p16.oldFriendConversationId then
			p17.removeConversation(p16.oldFriendConversationId)
		end
		if FFlagAppChatAnyServerSideConversationSearchModule then
			GetConversationSearchDataHydrationModule(false).invalidate()
		end
	end,
	[require(AppChat.Actions.FriendshipDestroyed).name] = function(p16, p17)
		-- upvalues: ConversationChannelsModule (copy)
		local UserId2 = if p16.userId1 == "localUserId" then if p16.userId2 == "localUserId" then nil else p16.userId2 else p16.userId1
		
		if UserId2 ~= nil then
			p17.removeConversation(ConversationChannelsModule.getFriendConversationId({ UserId2 }))
			
			return
		end
	end,
	[require(AppChat.Conversations.Actions.RequestPageConversations).name] = function(_, p16)
		p16.setListStatus({ isFetchingConversations = true })
	end,
	[require(AppChat.Conversations.Actions.ReceivedPageConversations).name] = function(_, p16)
		p16.setListStatus({ isFetchingConversations = false })
	end,
	[AppChatNetworkingModule.rodux.GetNewerMessages.Succeeded.name] = function(p16, p17)
		-- upvalues: FFlagAppChatDerivedConversationLatestActivityModule (copy), updateConversationFromMessages (copy), shouldMarkConversationUnreadFromMessages (copy), updateConversationLastUpdatedFromMessages (copy), FFlagAppChatUseSignalsForConversationsModule (copy), clearUsersTypingIfNeeded (copy)
		local ConversationId = p16.queryArgs and p16.queryArgs.conversation_id
		local ResponseBody = p16.responseBody
		local Messages = ResponseBody and ResponseBody.messages
		
		if FFlagAppChatDerivedConversationLatestActivityModule then
			updateConversationFromMessages(p17, ConversationId, Messages, shouldMarkConversationUnreadFromMessages(ConversationId, Messages))
		else
			updateConversationLastUpdatedFromMessages(p17, ConversationId, Messages, shouldMarkConversationUnreadFromMessages(ConversationId, Messages))
		end
		if FFlagAppChatUseSignalsForConversationsModule and ResponseBody ~= nil then
			clearUsersTypingIfNeeded(p17, ConversationId)
		end
	end,
	[require(AppChat.Conversations.Actions.ReceivedChannelsMigrationConflict).name] = function(_, p16)
		-- upvalues: GetConversationListStoreModule (copy)
		p16.clear()
		GetConversationListStoreModule(false).setLatestMessagesFetching(false)
	end
}

if FFlagAppChatUseSignalsForConversationsModule then
	config1[AppChatNetworkingModule.rodux.GetOlderMessages.Succeeded.name] = handleGetOlderMessagesSucceeded
end
if FFlagAppChatRefreshHistoryOnPush and not FFlagAppChatDerivedConversationLatestActivityModule then
	config1[ReconciledPushHistoryModule.name] = handleReconciledPushHistory
end
return function(Callback, _)
	-- upvalues: FFlagAppChatUseSignalsForParticipantMetadataModule (copy), FFlagAppChatUseSignalsForConversationsAsyncModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), clearUserScopedFields (copy), GetConversationStoreModule (copy), config1 (copy)
	local UserId = nil
	local Flag = false
	
	return function(p16)
		-- upvalues: Callback (copy), FFlagAppChatUseSignalsForParticipantMetadataModule (upval), FFlagAppChatUseSignalsForConversationsAsyncModule (upval), FFlagAppChatUseSignalsForConversationsModule (upval), Flag (ref), UserId (ref), clearUserScopedFields (upval), GetConversationStoreModule (upval), config1 (upval)
		local CallbackResult = Callback(p16)
		
		if FFlagAppChatUseSignalsForParticipantMetadataModule or FFlagAppChatUseSignalsForConversationsAsyncModule or FFlagAppChatUseSignalsForConversationsModule then
			if p16.type == "ClearUserSpecificData" then
				Flag = true
				UserId = nil
				clearUserScopedFields(GetConversationStoreModule(false))
				
				return CallbackResult
			end
			if p16.type == "SetLocalUserId" then
				local UserId1 = p16.userId
				
				if Flag or UserId ~= nil and UserId1 ~= UserId then
					clearUserScopedFields(GetConversationStoreModule(false))
				end
				local v2 = nil
				if typeof(UserId1) == "string" and UserId1 ~= "" then
					local Number: number? = tonumber(UserId1)
					v2 = Number == nil or Number > 0
				else
					v2 = false
				end
				if v2 then
					UserId = UserId1
					Flag = false
					
					return CallbackResult
				end
				if UserId ~= nil then
					UserId = nil
					Flag = true
				end
				return CallbackResult
			end
		end
		local Entry: (any, any) -> () = config1[p16.type]
		
		if Entry then
			Entry(p16, GetConversationStoreModule(false))
		end
		return CallbackResult
	end
end