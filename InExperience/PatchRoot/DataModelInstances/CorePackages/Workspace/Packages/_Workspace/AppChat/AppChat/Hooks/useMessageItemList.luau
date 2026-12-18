local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local _DateTime = require(Parent.Time).DateTime
local FilterForLinksWithPolicyModule = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local AttachTextToLinkCardModule = require(AppChat.Components.ChatConversation.Utils.attachTextToLinkCard)
local PartyMessageVisibilityModule = require(AppChat.Components.ChatConversation.PartyCards.partyMessageVisibility)
local PopulateMessageWithStateModule = require(AppChat.Conversations.populateMessageWithState)
local PartyStatesInChat = require(Parent.Squads).PartyStatesInChat
local GetFFlagEnableSocialCardsFunction = require(Parent.SharedFlags).GetFFlagEnableSocialCards
local FFlagAppChatFilterPartyMessagesModule = require(AppChat.Flags.FFlagAppChatFilterPartyMessages)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local _ = require(AppChat.MessageData.Types)
local EnumsModule = require(AppChat.MessageData.Enums)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FFlagAppChatReactionChipOnLastSegmentModule = require(AppChat.Flags.FFlagAppChatReactionChipOnLastSegment)
local FFlagAppChatAttachTextToLinkCardModule = require(AppChat.Flags.FFlagAppChatAttachTextToLinkCard)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local MessageStatus = EnumsModule.MessageStatus
local MessageType = EnumsModule.MessageType

local function _(p1)
	-- upvalues: _DateTime (copy)
	if p1 == nil or p1 == "" then
		return nil
	else
		local Success, Result = pcall(function()
			-- upvalues: _DateTime (upval), p1 (copy)
			return _DateTime.fromIsoDate(p1)
		end)
		
		return if Success then Result else nil
	end
end

local _ = function(p1)
	-- upvalues: _DateTime (copy)
	local CreatedAtUnixMillis = p1.createdAtUnixMillis
	
	if CreatedAtUnixMillis ~= nil then
		return _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
	end
	local CreatedAt = p1.created_at
	
	if CreatedAt == nil or CreatedAt == "" then
		return nil
	else
		local Success, Result = pcall(function()
			-- upvalues: _DateTime (upval), CreatedAt (copy)
			return _DateTime.fromIsoDate(CreatedAt)
		end)
		
		return if Success then Result else nil
	end
end

local function buildLegacyRepliesTo(p1, p2)
	-- upvalues: CryoModule (copy), _DateTime (copy), MessageType (copy)
	local RepliesTo = p1.replies_to
	
	if RepliesTo == nil then
		return nil
	end
	local v1 = if p2 == nil then nil else p2[RepliesTo.id]
	
	if v1 == nil then
		local config1 = {
			id = RepliesTo.id,
			content = RepliesTo.content,
			messageType = if RepliesTo.type == MessageType.System then "System" else "PlainText",
			senderTargetId = tostring(RepliesTo.sender_user_id)
		}
		local CreatedAtUnixMillis1 = RepliesTo.createdAtUnixMillis
		local FromUnixTimestampMillisResult = nil
		
		if CreatedAtUnixMillis1 == nil then
			local CreatedAt1 = RepliesTo.created_at
			
			if CreatedAt1 == nil or CreatedAt1 == "" then
				FromUnixTimestampMillisResult = nil
			else
				local Success1, Result1 = pcall(function()
					-- upvalues: _DateTime (upval), CreatedAt1 (copy)
					return _DateTime.fromIsoDate(CreatedAt1)
				end)
				FromUnixTimestampMillisResult = if Success1 then Result1 else nil
			end
		else
			FromUnixTimestampMillisResult = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis1)
		end
		config1.sent = FromUnixTimestampMillisResult
		
		return config1
	else
		local JoinFunction = CryoModule.Dictionary.join
		local config = { senderTargetId = tostring(v1.sender_user_id) }
		local CreatedAtUnixMillis = v1.createdAtUnixMillis
		local FromUnixTimestampMillisResult = nil
		
		if CreatedAtUnixMillis == nil then
			local CreatedAt = v1.created_at
			
			if CreatedAt == nil or CreatedAt == "" then
				FromUnixTimestampMillisResult = nil
			else
				local Success, Result = pcall(function()
					-- upvalues: _DateTime (upval), CreatedAt (copy)
					return _DateTime.fromIsoDate(CreatedAt)
				end)
				FromUnixTimestampMillisResult = if Success then Result else nil
			end
		else
			FromUnixTimestampMillisResult = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
		end
		config.sent = FromUnixTimestampMillisResult
		config.messageType = if v1.type == MessageType.System then "System" else "PlainText"
		
		return JoinFunction(v1, config)
	end
end

local function toLegacyMessage(Message, p1)
	-- upvalues: MessageType (copy), CryoModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), _DateTime (copy), MessageStatus (copy), buildLegacyRepliesTo (copy)
	local System: string = if Message.type == MessageType.System then "System" else "PlainText"
	local JoinFunction = CryoModule.Dictionary.join
	local config = {
		senderTargetId = if FFlagAppChatUseSignalsForConversationsModule and Message.sender_user_id == nil then nil else tostring(Message.sender_user_id),
		senderType = Message.type,
		messageType = Message.messageType or System
	}
	local CreatedAtUnixMillis = Message.createdAtUnixMillis
	local FromUnixTimestampMillisResult = nil
	
	if CreatedAtUnixMillis == nil then
		local CreatedAt = Message.created_at
		
		if CreatedAt == nil or CreatedAt == "" then
			FromUnixTimestampMillisResult = nil
		else
			local Success, Result = pcall(function()
				-- upvalues: _DateTime (upval), CreatedAt (copy)
				return _DateTime.fromIsoDate(CreatedAt)
			end)
			FromUnixTimestampMillisResult = if Success then Result else nil
		end
	else
		FromUnixTimestampMillisResult = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
	end
	config.sent = FromUnixTimestampMillisResult
	config.moderationType = Message.moderation_type
	config.moderated = Message.status == MessageStatus.Moderated
	config.failed = Message.status == MessageStatus.Failed
	config.isSending = Message.status == MessageStatus.Pending
	config.filteredForReceivers = Message.filtered_for_receivers
	config.contentToDisplay = Message.content_to_display
	config.repliesTo = buildLegacyRepliesTo(Message, p1)
	
	return JoinFunction(Message, config)
end

local _ = function(p1, First)
	-- upvalues: EnumsModule (copy)
	if First == nil then
		return p1
	end
	local GroupedMessageVariant = EnumsModule.GroupedMessageVariant
	
	if First == GroupedMessageVariant.Single then
		p1.isNewSender = true
		p1.isLastMessageInMessageGroup = true
		
		return p1
	end
	if First == GroupedMessageVariant.First then
		p1.isNewSender = true
		p1.isLastMessageInMessageGroup = false
		
		return p1
	end
	if First == GroupedMessageVariant.Middle then
		p1.isNewSender = false
		p1.isLastMessageInMessageGroup = false
		
		return p1
	end
	if First == GroupedMessageVariant.Last then
		p1.isNewSender = false
		p1.isLastMessageInMessageGroup = true
	end
	return p1
end

local function buildPopulatedMessage(p1, First, p2, p3, p4, Users, LocalUserId, Count)
	-- upvalues: PopulateMessageWithStateModule (copy), EnumsModule (copy)
	local PopulateMessageWithStateModuleResult = PopulateMessageWithStateModule({ Users = Users, LocalUserId = LocalUserId }, p1, p1.id, p4, p2, p1.isSending == true, p3)
	
	if First ~= nil then
		local GroupedMessageVariant = EnumsModule.GroupedMessageVariant
		
		if First == GroupedMessageVariant.Single then
			PopulateMessageWithStateModuleResult.isNewSender = true
			PopulateMessageWithStateModuleResult.isLastMessageInMessageGroup = true
		elseif First == GroupedMessageVariant.First then
			PopulateMessageWithStateModuleResult.isNewSender = true
			PopulateMessageWithStateModuleResult.isLastMessageInMessageGroup = false
		elseif First == GroupedMessageVariant.Middle then
			PopulateMessageWithStateModuleResult.isNewSender = false
			PopulateMessageWithStateModuleResult.isLastMessageInMessageGroup = false
		elseif First == GroupedMessageVariant.Last then
			PopulateMessageWithStateModuleResult.isNewSender = false
			PopulateMessageWithStateModuleResult.isLastMessageInMessageGroup = true
		end
	end
	PopulateMessageWithStateModuleResult.stable_key = `{PopulateMessageWithStateModuleResult.stableKey or PopulateMessageWithStateModuleResult.messageId}_{Count}`
	
	return PopulateMessageWithStateModuleResult
end

local function buildMessageRows(LegacyMessage, LegacyMessage1, Row, GroupedVariant, p1, Users, LocalUserId)
	-- upvalues: FilterForLinksWithPolicyModule (copy), FFlagAppChatAttachTextToLinkCardModule (copy), AttachTextToLinkCardModule (copy), buildPopulatedMessage (copy), FFlagAppChatReactionChipOnLastSegmentModule (copy)
	local FilterForLinksWithPolicyModuleResult = FilterForLinksWithPolicyModule(LegacyMessage)
	
	if FFlagAppChatAttachTextToLinkCardModule then
		FilterForLinksWithPolicyModuleResult = AttachTextToLinkCardModule(FilterForLinksWithPolicyModuleResult, LegacyMessage.content or "")
	end
	local Buffer = table.create(#FilterForLinksWithPolicyModuleResult)
	
	for i, value in FilterForLinksWithPolicyModuleResult do
		local PopulatedMessage = buildPopulatedMessage(value, if #FilterForLinksWithPolicyModuleResult == 1 then GroupedVariant else nil, Row, FilterForLinksWithPolicyModuleResult[i + 1] or LegacyMessage1, p1, Users, LocalUserId, i)
		
		if FFlagAppChatReactionChipOnLastSegmentModule then
			PopulatedMessage.isLastMessageSegment = i == #FilterForLinksWithPolicyModuleResult
		end
		table.insert(Buffer, PopulatedMessage)
		Row = PopulatedMessage
	end
	return Buffer
end

local function createIncrementalMessageItemList()
	-- upvalues: toLegacyMessage (copy), buildMessageRows (copy)
	local T = {}
	local t = {}
	local Count = 0
	local Id = nil
	local ConversationType = nil
	local v1 = nil
	
	return function(List, p2, Callback, p3, p4, p5)
		-- upvalues: T (ref), Count (ref), t (ref), Id (ref), ConversationType (ref), v1 (ref), toLegacyMessage (upval), buildMessageRows (upval)
		if #List == 0 or p3 == nil then
			T = {}
			Count = 0
			
			if #t > 0 then
				t = {}
			end
			return t
		else
			if p3.id ~= Id or p3.conversationType ~= ConversationType or p5 ~= v1 then
				T = {}
				Id = p3.id
				ConversationType = p3.conversationType
				v1 = p5
			end
			local List1 = {}
			
			for _, value in List do
				local v2 = p2[value]
				
				if v2 ~= nil then
					table.insert(List1, v2)
				end
			end
			local function _(p6)
				-- upvalues: p2 (copy)
				return if p6.replies_to == nil then nil else p2[p6.replies_to.id]
			end
			
			local LegacyMessages = {}
			
			local _ = function(Message)
				-- upvalues: LegacyMessages (copy), T (upval), p2 (copy), toLegacyMessage (upval)
				local LegacyMessage = LegacyMessages[Message.id]
				
				if LegacyMessage == nil then
					local Entry = T[Message.id]
					local LegacyMessage1 = if Entry == nil or Entry.message ~= Message then toLegacyMessage(Message, p2) elseif Entry.replyTarget == (if Message.replies_to == nil then nil else p2[Message.replies_to.id]) then Entry.legacyMessage else toLegacyMessage(Message, p2)
					LegacyMessages[Message.id] = LegacyMessage1
					
					return LegacyMessage1
				else
					return LegacyMessage
				end
			end
			
			local t1 = {}
			local Flag = false
			local Row = nil
			local Total = 0
			
			for i = #List1, 1, -1 do
				local Entry = List1[i]
				local Entry1 = List1[i + 1]
				local Entry2 = List1[i - 1]
				local ReplyTarget = if Entry.replies_to == nil then nil else p2[Entry.replies_to.id]
				local CallbackResult = Callback(Entry.id)
				local HasSender: boolean = p4 ~= nil and p4[tostring(Entry.sender_user_id)] ~= nil
				local IsFetchedOldestMessage: boolean = Entry1 == nil and p3.fetchedOldestMessage == true
				local Entry3 = T[Entry.id]
				
				if Entry3 == nil or Entry3.message ~= Entry or Entry3.replyTarget ~= ReplyTarget or Entry3.olderMessage ~= Entry1 or Entry3.newerMessage ~= Entry2 or Entry3.groupedVariant ~= CallbackResult or Entry3.hasSender ~= HasSender or Entry3.showsOldestDateTime ~= IsFetchedOldestMessage then
					Flag = true
					local LegacyMessage = LegacyMessages[Entry.id]
					
					if LegacyMessage == nil then
						local Entry4 = T[Entry.id]
						LegacyMessage = if Entry4 == nil or Entry4.message ~= Entry then toLegacyMessage(Entry, p2) elseif Entry4.replyTarget == (if Entry.replies_to == nil then nil else p2[Entry.replies_to.id]) then Entry4.legacyMessage else toLegacyMessage(Entry, p2)
						LegacyMessages[Entry.id] = LegacyMessage
					end
					local LegacyMessage1 = nil
					if Entry2 == nil then
						LegacyMessage1 = nil
					else
						LegacyMessage1 = LegacyMessages[Entry2.id]
						
						if LegacyMessage1 == nil then
							local Entry5 = T[Entry2.id]
							LegacyMessage1 = if Entry5 == nil or Entry5.message ~= Entry2 then toLegacyMessage(Entry2, p2) elseif Entry5.replyTarget == (if Entry2.replies_to == nil then nil else p2[Entry2.replies_to.id]) then Entry5.legacyMessage else toLegacyMessage(Entry2, p2)
							LegacyMessages[Entry2.id] = LegacyMessage1
						end
					end
					Entry3 = {
						message = Entry,
						replyTarget = ReplyTarget,
						legacyMessage = LegacyMessage,
						olderMessage = Entry1,
						newerMessage = Entry2,
						groupedVariant = CallbackResult,
						hasSender = HasSender,
						showsOldestDateTime = IsFetchedOldestMessage,
						rows = buildMessageRows(LegacyMessage, LegacyMessage1, Row, CallbackResult, p3, p4, p5)
					}
				end
				t1[Entry.id] = Entry3
				Total += #Entry3.rows
				Row = Entry3.rows[#Entry3.rows] or Row
			end
			T = t1
			
			if not Flag and #List1 == Count then
				return t
			end
			Count = #List1
			local Buffer = table.create(Total)
			
			for _, value1 in List1 do
				local Rows = t1[value1.id].rows
				
				for i1 = #Rows, 1, -1 do
					table.insert(Buffer, Rows[i1])
				end
			end
			t = Buffer
			
			return Buffer
		end
	end
end

local function isSameItemListConversation(p6, p7): boolean
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy)
	return if p6 == nil or p7 == nil then p6 == p7 else p6.id == p7.id and (if FFlagAppChatUseSignalsForConversationsModule then p6.conversationType == p7.conversationType else p6.fetchedOldestMessage == p7.fetchedOldestMessage and p6.conversationType == p7.conversationType)
end

local function isSameUserIdSet(List, List1): boolean
	for i in List do
		if not List1[i] then
			return false
		end
	end
	for i1 in List1 do
		if not List[i1] then
			return false
		end
	end
	return true
end

local function useItemListInputs(ConversationId, p6, p7, UseMemoResult)
	-- upvalues: ReactModule (copy), SignalsModule (copy), isSameItemListConversation (copy), isSameUserIdSet (copy), SignalsExperimentalModule (copy)
	local ConversationMessageStore = UseMemoResult.conversationMessageStore
	local ConversationMessageListStore = UseMemoResult.conversationMessageListStore
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p6 (copy), isSameItemListConversation (upval), p7 (copy), ConversationId (copy), ConversationMessageStore (copy), ConversationMessageListStore (copy), isSameUserIdSet (upval)
		local Signal, Signal2 = SignalsModule.createSignal(p6, isSameItemListConversation)
		local Signal1, Signal2_1 = SignalsModule.createSignal(p7)
		
		return {
			getConversation = Signal,
			setConversation = Signal2,
			getUsers = Signal1,
			setUsers = Signal2_1,
			getKnownSenderIds = SignalsModule.createComputed(function(p8)
				-- upvalues: Signal1 (copy), ConversationId (upval), ConversationMessageStore (upval), ConversationMessageListStore (upval)
				local t = {}
				local SignalResult = Signal1(p8)
				
				if ConversationId == nil or SignalResult == nil then
					return t
				end
				local MessagesResult = ConversationMessageStore.messages(p8)
				
				for _, value in ConversationMessageListStore.getOrderedIds(ConversationId, p8) do
					local MessagesResultEntry = MessagesResult[value]
					local NoMessagesResultEntry = MessagesResultEntry == nil
					local Text = nil
					
					if not NoMessagesResultEntry then
						Text = tostring(MessagesResultEntry.sender_user_id)
						NoMessagesResultEntry = SignalResult[Text] == nil
					end
					if not NoMessagesResultEntry then
						t[Text] = true
					end
				end
				return t
			end, isSameUserIdSet)
		}
	end, {
		ConversationId,
		ConversationMessageStore,
		ConversationMessageListStore
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: SignalsExperimentalModule (upval), UseMemoResult1 (copy), p6 (copy), p7 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: UseMemoResult1 (upval), p6 (upval), p7 (upval)
			UseMemoResult1.setConversation(p6)
			UseMemoResult1.setUsers(p7)
		end)
	end, { UseMemoResult1, p6, p7 })
	
	return UseMemoResult1
end

return {
	useMessageItemList = function(ConversationId, p8, p9, p10)
		-- upvalues: ReactModule (copy), GetConversationMessageViewModelStoreModule (copy), useItemListInputs (copy), SignalsModule (copy), createIncrementalMessageItemList (copy), FFlagAppChatUseSignalsForConversationsModule (copy), FFlagAppChatFilterPartyMessagesModule (copy), GetFFlagEnableSocialCardsFunction (copy), PartyMessageVisibilityModule (copy), PartyStatesInChat (copy), CryoModule (copy), AppChatPerfTrackerModule (copy), UseSignalStateFunction (copy)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: GetConversationMessageViewModelStoreModule (upval)
			return GetConversationMessageViewModelStoreModule(false)
		end, {})
		local ConversationMessageStore = UseMemoResult.conversationMessageStore
		local ConversationMessageListStore = UseMemoResult.conversationMessageListStore
		local UseItemListInputsResult = useItemListInputs(ConversationId, p10, p8, UseMemoResult)
		local UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: ConversationId (copy), SignalsModule (upval), createIncrementalMessageItemList (upval), FFlagAppChatUseSignalsForConversationsModule (upval), ConversationMessageListStore (copy), ConversationMessageStore (copy), p9 (copy), FFlagAppChatFilterPartyMessagesModule (upval), GetFFlagEnableSocialCardsFunction (upval), PartyMessageVisibilityModule (upval), PartyStatesInChat (upval), UseItemListInputsResult (copy), CryoModule (upval), AppChatPerfTrackerModule (upval), UseMemoResult (copy)
			if ConversationId == nil then
				return SignalsModule.createComputed(function()
					return {}
				end)
			else
				local IncrementalMessageItemList = createIncrementalMessageItemList()
				local Computed = if FFlagAppChatUseSignalsForConversationsModule then SignalsModule.createComputed(function(p11): boolean
					-- upvalues: ConversationMessageListStore (upval), ConversationId (upval)
					local Metadata = ConversationMessageListStore.getMetadata(ConversationId, p11)
					
					return Metadata ~= nil and Metadata.fetchedOldest == true
				end) else nil
				
				return SignalsModule.createComputed(function(p11)
					-- upvalues: ConversationMessageListStore (upval), ConversationId (upval), ConversationMessageStore (upval), p9 (upval), FFlagAppChatFilterPartyMessagesModule (upval), GetFFlagEnableSocialCardsFunction (upval), PartyMessageVisibilityModule (upval), PartyStatesInChat (upval), UseItemListInputsResult (upval), Computed (copy), CryoModule (upval), AppChatPerfTrackerModule (upval), IncrementalMessageItemList (copy), UseMemoResult (upval)
					local OrderedIds = ConversationMessageListStore.getOrderedIds(ConversationId, p11)
					local MessagesResult = ConversationMessageStore.messages(p11)
					local Text = tostring(p9 or "")
					local v3 = nil
					
					if FFlagAppChatFilterPartyMessagesModule and GetFFlagEnableSocialCardsFunction() then
						OrderedIds, v128 = PartyMessageVisibilityModule.filterPartyMessageIds(OrderedIds, MessagesResult, PartyStatesInChat.FFlagPartyStatesInChat)
					end
					local Conversation = UseItemListInputsResult.getConversation(p11)
					UseItemListInputsResult.getKnownSenderIds(p11)
					local Users = UseItemListInputsResult.getUsers(false)
					
					if Conversation == nil then
						return {}
					end
					if Computed then
						local ComputedResult = Computed(p11)
						
						if Conversation.fetchedOldestMessage ~= ComputedResult then
							Conversation = CryoModule.Dictionary.join(Conversation, { fetchedOldestMessage = ComputedResult })
						end
					end
					local IsActive = AppChatPerfTrackerModule.isActive(AppChatPerfTrackerModule.Events.ChatConversationTTI, { conversationId = ConversationId })
					
					if IsActive then
						local config = { conversationId = ConversationId }
						AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Name, config)
						AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Name, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Subphase.DataUpdate, config)
					end
					local IncrementalMessageItemListResult = IncrementalMessageItemList(OrderedIds, MessagesResult, function(p12)
						-- upvalues: FFlagAppChatFilterPartyMessagesModule (upval), v3 (ref), UseMemoResult (upval), ConversationId (upval), p11 (copy)
						return if FFlagAppChatFilterPartyMessagesModule and v3 ~= nil and v3[p12] then nil else UseMemoResult.getGroupedVariant(p12, ConversationId)(p11)
					end, Conversation, Users, Text)
					
					if IsActive then
						local config = { conversationId = ConversationId }
						AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Name, config)
						AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Name, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Subphase.DataUpdate, config)
					end
					return IncrementalMessageItemListResult
				end)
			end
		end, {
			ConversationId, p9, UseMemoResult, ConversationMessageStore,
			ConversationMessageListStore, UseItemListInputsResult
		})
		UseSignalStateFunction(UseMemoResult1)
		
		return UseMemoResult1(false)
	end,
	buildMessageItemList = function(p8, p9, Callback, p10, p11, p12)
		-- upvalues: CryoModule (copy), toLegacyMessage (copy), buildMessageRows (copy)
		if #p8 == 0 or p10 == nil then
			return {}
		end
		local FilterMapResult = CryoModule.List.filterMap(p8, function(p13)
			-- upvalues: p9 (copy), toLegacyMessage (upval)
			local v3 = p9[p13]
			
			return if v3 == nil then nil else toLegacyMessage(v3, p9)
		end)
		local List = {}
		local v3 = nil
		
		for i = #FilterMapResult, 1, -1 do
			local FilterMapResultEntry = FilterMapResult[i]
			local MessageRows = buildMessageRows(FilterMapResultEntry, if i > 1 then FilterMapResult[i - 1] else nil, v3, Callback(FilterMapResultEntry.id), p10, p11, p12)
			
			for _, messageRow in MessageRows do
				table.insert(List, messageRow)
			end
			v3 = MessageRows[#MessageRows] or v3
		end
		return CryoModule.List.reverse(List)
	end,
	createIncrementalMessageItemList = createIncrementalMessageItemList,
	toLegacyMessage = toLegacyMessage
}