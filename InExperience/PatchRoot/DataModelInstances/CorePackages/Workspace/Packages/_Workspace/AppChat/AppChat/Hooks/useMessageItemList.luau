-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local _DateTime = require(Parent.Time).DateTime
local FilterForLinksWithPolicyModule = require(AppChat.Components.ChatConversation.Utils.filterForLinksWithPolicy)
local PopulateMessageWithStateModule = require(AppChat.Conversations.populateMessageWithState)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local _ = require(AppChat.MessageData.Types)
local EnumsModule = require(AppChat.MessageData.Enums)
local FFlagAppChatPerfTrackingModule = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestonesModule = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local FFlagAppChatIncrementalMessageItemListModule = require(AppChat.Flags.FFlagAppChatIncrementalMessageItemList)
local FFlagAppChatParseMessageTimestampsOnceModule = require(AppChat.Flags.FFlagAppChatParseMessageTimestampsOnce)
local FFlagAppChatFixMessageItemListStaleRefsModule = require(AppChat.Flags.FFlagAppChatFixMessageItemListStaleRefs)
local FFlagAppChatMessageItemListCurrentOnSwitchModule = require(AppChat.Flags.FFlagAppChatMessageItemListCurrentOnSwitch)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local MessageStatus = EnumsModule.MessageStatus
local MessageType = EnumsModule.MessageType

local function toLuaDateTime(CreatedAt) --[[ Line: 37 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: _DateTime (copy)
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

local function toLuaDateTimeFromMessage(p1)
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
	-- upvalues: CryoModule (copy), FFlagAppChatParseMessageTimestampsOnceModule (copy), _DateTime (copy), MessageType (copy), toLuaDateTime (copy)
	local RepliesTo = p1.replies_to
	
	if RepliesTo == nil then
		return nil
	end
	local v1 = p2[RepliesTo.id]
	
	if v1 == nil then
		local Data1 = {
			id = RepliesTo.id,
			content = RepliesTo.content,
			messageType = if RepliesTo.type == MessageType.System then "System" else "PlainText",
			senderTargetId = tostring(RepliesTo.sender_user_id)
		}
		local LuaDateTime = nil
		
		if FFlagAppChatParseMessageTimestampsOnceModule then
			local CreatedAtUnixMillis = RepliesTo.createdAtUnixMillis
			
			if CreatedAtUnixMillis == nil then
				local CreatedAt = RepliesTo.created_at
				LuaDateTime = toLuaDateTime(CreatedAt)
			else
				LuaDateTime = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
			end
		else
			local CreatedAt = RepliesTo.created_at
			LuaDateTime = toLuaDateTime(CreatedAt)
		end
		Data1.sent = LuaDateTime
		
		return Data1
	else
		local JoinFunction = CryoModule.Dictionary.join
		local Data = { senderTargetId = tostring(v1.sender_user_id) }
		local LuaDateTime = nil
		
		if FFlagAppChatParseMessageTimestampsOnceModule then
			local CreatedAtUnixMillis = v1.createdAtUnixMillis
			
			if CreatedAtUnixMillis == nil then
				local CreatedAt = v1.created_at
				LuaDateTime = toLuaDateTime(CreatedAt)
			else
				LuaDateTime = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
			end
		else
			local CreatedAt = v1.created_at
			LuaDateTime = toLuaDateTime(CreatedAt)
		end
		Data.sent = LuaDateTime
		Data.messageType = if v1.type == MessageType.System then "System" else "PlainText"
		
		return JoinFunction(v1, Data)
	end
end

local function toLegacyMessage(Message, p1)
	-- upvalues: MessageType (copy), CryoModule (copy), FFlagAppChatParseMessageTimestampsOnceModule (copy), _DateTime (copy), MessageStatus (copy), buildLegacyRepliesTo (copy), toLuaDateTime (copy)
	local System: string = if Message.type == MessageType.System then "System" else "PlainText"
	local JoinFunction = CryoModule.Dictionary.join
	local Data = {
		senderTargetId = tostring(Message.sender_user_id),
		senderType = Message.type,
		messageType = Message.messageType or System
	}
	local LuaDateTime = nil
	
	if FFlagAppChatParseMessageTimestampsOnceModule then
		local CreatedAtUnixMillis = Message.createdAtUnixMillis
		
		if CreatedAtUnixMillis == nil then
			local CreatedAt = Message.created_at
			LuaDateTime = toLuaDateTime(CreatedAt)
		else
			LuaDateTime = _DateTime.fromUnixTimestampMillis(CreatedAtUnixMillis)
		end
	else
		local CreatedAt = Message.created_at
		LuaDateTime = toLuaDateTime(CreatedAt)
	end
	Data.sent = LuaDateTime
	Data.moderationType = Message.moderation_type
	Data.moderated = Message.status == MessageStatus.Moderated
	Data.failed = Message.status == MessageStatus.Failed
	Data.isSending = Message.status == MessageStatus.Pending
	Data.filteredForReceivers = Message.filtered_for_receivers
	Data.contentToDisplay = Message.content_to_display
	Data.repliesTo = buildLegacyRepliesTo(Message, p1)
	
	return JoinFunction(Message, Data)
end

local function applyGroupedVariant(p1, First)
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

local function buildPopulatedMessage(p1, First, p2, p3, p4, Users, LocalUserId, p5)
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
	PopulateMessageWithStateModuleResult.stable_key = `{PopulateMessageWithStateModuleResult.stableKey or PopulateMessageWithStateModuleResult.messageId}_{p5}`
	
	return PopulateMessageWithStateModuleResult
end

local function buildMessageRows(LegacyMessage, LegacyMessage1, Row, GroupedVariant, p1, Users, LocalUserId)
	-- upvalues: FilterForLinksWithPolicyModule (copy), buildPopulatedMessage (copy)
	local FilterForLinksWithPolicyModuleResult = FilterForLinksWithPolicyModule(LegacyMessage)
	local Buffer = table.create(#FilterForLinksWithPolicyModuleResult)
	
	for i, Value in FilterForLinksWithPolicyModuleResult do
		local PopulatedMessage = buildPopulatedMessage(Value, if #FilterForLinksWithPolicyModuleResult == 1 then GroupedVariant else nil, Row, FilterForLinksWithPolicyModuleResult[i + 1] or LegacyMessage1, p1, Users, LocalUserId, i)
		table.insert(Buffer, PopulatedMessage)
		Row = PopulatedMessage
	end
	return Buffer
end

local function buildMessageItemList(p2, p3, Callback, p4, p5, p6)
	-- upvalues: CryoModule (copy), toLegacyMessage (copy), buildMessageRows (copy)
	if #p2 == 0 or p4 == nil then
		return {}
	end
	local FilterMapResult = CryoModule.List.filterMap(p2, function(p7)
		-- upvalues: p3 (copy), toLegacyMessage (upval)
		local v1 = p3[p7]
		
		if v1 == nil then
			return nil
		else
			return toLegacyMessage(v1, p3)
		end
	end)
	local List = {}
	local v1 = nil
	
	for i = #FilterMapResult, 1, -1 do
		local FilterMapResultEntry = FilterMapResult[i]
		local MessageRows = buildMessageRows(FilterMapResultEntry, if i > 1 then FilterMapResult[i - 1] else nil, v1, Callback(FilterMapResultEntry.id), p4, p5, p6)
		
		for _, MessageRow in MessageRows do
			table.insert(List, MessageRow)
		end
		v1 = MessageRows[#MessageRows] or v1
	end
	return CryoModule.List.reverse(List)
end

local function createIncrementalMessageItemList()
	-- upvalues: toLegacyMessage (copy), buildMessageRows (copy)
	local T = {}
	local T1 = {}
	local Count = 0
	local Id = nil
	local ConversationType = nil
	local v2 = nil
	
	return function(List, p7, Callback, p8, p9, p10)
		-- upvalues: T (ref), Count (ref), T1 (ref), Id (ref), ConversationType (ref), v2 (ref), toLegacyMessage (upval), buildMessageRows (upval)
		if #List == 0 or p8 == nil then
			T = {}
			Count = 0
			
			if #T1 > 0 then
				T1 = {}
			end
			return T1
		else
			if p8.id ~= Id or p8.conversationType ~= ConversationType or p10 ~= v2 then
				T = {}
				Id = p8.id
				ConversationType = p8.conversationType
				v2 = p10
			end
			local List1 = {}
			
			for _, Value in List do
				local v3 = p7[Value]
				
				if v3 ~= nil then
					table.insert(List1, v3)
				end
			end
			local function getReplyTarget(Message) --[[ Line: 317 | Recovered 4 calls inlined by the compiler ]]
				-- upvalues: p7 (copy)
				return if Message.replies_to == nil then nil else p7[Message.replies_to.id]
			end
			
			local LegacyMessages = {}
			
			local function getLegacyMessage(Message)
				-- upvalues: LegacyMessages (copy), T (upval), p7 (copy), toLegacyMessage (upval), getReplyTarget (copy)
				local LegacyMessage = LegacyMessages[Message.id]
				
				if LegacyMessage == nil then
					local Entry = T[Message.id]
					local LegacyMessage1 = if Entry == nil or Entry.message ~= Message then toLegacyMessage(Message, p7) elseif Entry.replyTarget == getReplyTarget(Message) then Entry.legacyMessage else toLegacyMessage(Message, p7)
					LegacyMessages[Message.id] = LegacyMessage1
					
					return LegacyMessage1
				else
					return LegacyMessage
				end
			end
			
			local T2 = {}
			local Flag = false
			local Row = nil
			local Total = 0
			
			for i = #List1, 1, -1 do
				local Item = List1[i]
				local Item1 = List1[i + 1]
				local Item2 = List1[i - 1]
				local ReplyTarget = getReplyTarget(Item)
				local CallbackResult = Callback(Item.id)
				local HasSender: boolean = p9 ~= nil and p9[tostring(Item.sender_user_id)] ~= nil
				local IsFetchedOldestMessage: boolean = Item1 == nil and p8.fetchedOldestMessage == true
				local Entry = T[Item.id]
				
				if Entry == nil or Entry.message ~= Item or Entry.replyTarget ~= ReplyTarget or Entry.olderMessage ~= Item1 or Entry.newerMessage ~= Item2 or Entry.groupedVariant ~= CallbackResult or Entry.hasSender ~= HasSender or Entry.showsOldestDateTime ~= IsFetchedOldestMessage then
					Flag = true
					local LegacyMessage = LegacyMessages[Item.id]
					
					if LegacyMessage == nil then
						local Entry1 = T[Item.id]
						LegacyMessage = if Entry1 == nil or Entry1.message ~= Item then toLegacyMessage(Item, p7) elseif Entry1.replyTarget == getReplyTarget(Item) then Entry1.legacyMessage else toLegacyMessage(Item, p7)
						LegacyMessages[Item.id] = LegacyMessage
					end
					local LegacyMessage1 = nil
					if Item2 == nil then
						LegacyMessage1 = nil
					else
						LegacyMessage1 = LegacyMessages[Item2.id]
						
						if LegacyMessage1 == nil then
							local Entry2 = T[Item2.id]
							LegacyMessage1 = if Entry2 == nil or Entry2.message ~= Item2 then toLegacyMessage(Item2, p7) elseif Entry2.replyTarget == getReplyTarget(Item2) then Entry2.legacyMessage else toLegacyMessage(Item2, p7)
							LegacyMessages[Item2.id] = LegacyMessage1
						end
					end
					Entry = {
						message = Item,
						replyTarget = ReplyTarget,
						legacyMessage = LegacyMessage,
						olderMessage = Item1,
						newerMessage = Item2,
						groupedVariant = CallbackResult,
						hasSender = HasSender,
						showsOldestDateTime = IsFetchedOldestMessage,
						rows = buildMessageRows(LegacyMessage, LegacyMessage1, Row, CallbackResult, p8, p9, p10)
					}
				end
				T2[Item.id] = Entry
				Total += #Entry.rows
				Row = Entry.rows[#Entry.rows] or Row
			end
			T = T2
			
			if not Flag and #List1 == Count then
				return T1
			end
			Count = #List1
			local Buffer = table.create(Total)
			
			for _, Value1 in List1 do
				local Rows = T2[Value1.id].rows
				
				for i = #Rows, 1, -1 do
					table.insert(Buffer, Rows[i])
				end
			end
			T1 = Buffer
			
			return Buffer
		end
	end
end

local function isSameItemListConversation(p11, p12): boolean
	return if p11 == nil or p12 == nil then p11 == p12 else p11.id == p12.id and p11.fetchedOldestMessage == p12.fetchedOldestMessage and p11.conversationType == p12.conversationType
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

local function useItemListInputs(ConversationId, Current, Current1, UseMemoResult)
	-- upvalues: ReactModule (copy), SignalsModule (copy), isSameItemListConversation (copy), isSameUserIdSet (copy), SignalsExperimentalModule (copy)
	local ConversationMessageStore = UseMemoResult.conversationMessageStore
	local ConversationMessageListStore = UseMemoResult.conversationMessageListStore
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Current (copy), isSameItemListConversation (upval), Current1 (copy), ConversationId (copy), ConversationMessageStore (copy), ConversationMessageListStore (copy), isSameUserIdSet (upval)
		local Signal, Signal2 = SignalsModule.createSignal(Current, isSameItemListConversation)
		local Signal1, Signal2_1 = SignalsModule.createSignal(Current1)
		
		return {
			getConversation = Signal,
			setConversation = Signal2,
			getUsers = Signal1,
			setUsers = Signal2_1,
			getKnownSenderIds = SignalsModule.createComputed(function(p11)
				-- upvalues: Signal1 (copy), ConversationId (upval), ConversationMessageStore (upval), ConversationMessageListStore (upval)
				local T = {}
				local SignalResult = Signal1(p11)
				
				if ConversationId == nil or SignalResult == nil then
					return T
				end
				local MessagesResult = ConversationMessageStore.messages(p11)
				
				for _, Value in ConversationMessageListStore.getOrderedIds(ConversationId, p11) do
					local MessagesResultEntry = MessagesResult[Value]
					
					if MessagesResultEntry ~= nil then
						local Text = tostring(MessagesResultEntry.sender_user_id)
						
						if SignalResult[Text] ~= nil then
							T[Text] = true
						end
					end
				end
				return T
			end, isSameUserIdSet)
		}
	end, {
		ConversationId,
		ConversationMessageStore,
		ConversationMessageListStore
	})
	ReactModule.useLayoutEffect(function()
		-- upvalues: SignalsExperimentalModule (upval), UseMemoResult1 (copy), Current (copy), Current1 (copy)
		SignalsExperimentalModule.batch(function()
			-- upvalues: UseMemoResult1 (upval), Current (upval), Current1 (upval)
			UseMemoResult1.setConversation(Current)
			UseMemoResult1.setUsers(Current1)
		end)
	end, { UseMemoResult1, Current, Current1 })
	
	return UseMemoResult1
end

return {
	useMessageItemList = function(ConversationId, Current, p11, Current1)
		-- upvalues: ReactModule (copy), GetConversationMessageViewModelStoreModule (copy), FFlagAppChatFixMessageItemListStaleRefsModule (copy), useItemListInputs (copy), SignalsModule (copy), FFlagAppChatIncrementalMessageItemListModule (copy), createIncrementalMessageItemList (copy), buildMessageItemList (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), FFlagAppChatMessageItemListCurrentOnSwitchModule (copy), UseSignalStateFunction (copy)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: GetConversationMessageViewModelStoreModule (upval)
			return GetConversationMessageViewModelStoreModule(false)
		end, {})
		local ConversationMessageStore = UseMemoResult.conversationMessageStore
		local ConversationMessageListStore = UseMemoResult.conversationMessageListStore
		local UseRefResult = ReactModule.useRef(Current1)
		UseRefResult.current = Current1
		local UseRefResult1 = ReactModule.useRef(Current)
		UseRefResult1.current = Current
		local UseItemListInputsResult = if FFlagAppChatFixMessageItemListStaleRefsModule then useItemListInputs(ConversationId, Current1, Current, UseMemoResult) else nil
		local UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: ConversationId (copy), SignalsModule (upval), FFlagAppChatIncrementalMessageItemListModule (upval), createIncrementalMessageItemList (upval), buildMessageItemList (upval), ConversationMessageListStore (copy), ConversationMessageStore (copy), p11 (copy), UseRefResult (copy), UseRefResult1 (copy), FFlagAppChatFixMessageItemListStaleRefsModule (upval), UseItemListInputsResult (ref), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), AppChatPerfTrackerModule (upval), UseMemoResult (copy)
			if ConversationId == nil then
				return SignalsModule.createComputed(function()
					return {}
				end)
			else
				local IncrementalMessageItemList = if FFlagAppChatIncrementalMessageItemListModule then createIncrementalMessageItemList() else buildMessageItemList
				
				return SignalsModule.createComputed(function(p12)
					-- upvalues: ConversationMessageListStore (upval), ConversationId (upval), ConversationMessageStore (upval), p11 (upval), UseRefResult (upval), UseRefResult1 (upval), FFlagAppChatFixMessageItemListStaleRefsModule (upval), UseItemListInputsResult (upval), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), AppChatPerfTrackerModule (upval), IncrementalMessageItemList (copy), UseMemoResult (upval)
					local OrderedIds = ConversationMessageListStore.getOrderedIds(ConversationId, p12)
					local MessagesResult = ConversationMessageStore.messages(p12)
					local Text = tostring(p11 or "")
					local Current = UseRefResult.current
					local Current1 = UseRefResult1.current
					
					if FFlagAppChatFixMessageItemListStaleRefsModule then
						local UseItemListInputsResult1 = UseItemListInputsResult
						Current = UseItemListInputsResult1.getConversation(p12)
						UseItemListInputsResult1.getKnownSenderIds(p12)
						Current1 = UseItemListInputsResult1.getUsers(false)
					end
					if Current == nil then
						return {}
					end
					local IsActive = FFlagAppChatPerfTrackingModule and (FFlagAppChatMessageTTIMilestonesModule and AppChatPerfTrackerModule.isActive(AppChatPerfTrackerModule.Events.ChatConversationTTI, { conversationId = ConversationId }))
					
					if IsActive then
						local Data = { conversationId = ConversationId }
						AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Name, Data)
						AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Name, AppChatPerfTrackerModule.Milestone.DataProcessingStarted.Subphase.DataUpdate, Data)
					end
					local IncrementalMessageItemListResult = IncrementalMessageItemList(OrderedIds, MessagesResult, function(p13)
						-- upvalues: UseMemoResult (upval), ConversationId (upval), p12 (copy)
						return UseMemoResult.getGroupedVariant(p13, ConversationId)(p12)
					end, Current, Current1, Text)
					
					if IsActive then
						local Data = { conversationId = ConversationId }
						AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Name, Data)
						AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Name, AppChatPerfTrackerModule.Milestone.DataProcessingCompleted.Subphase.DataUpdate, Data)
					end
					return IncrementalMessageItemListResult
				end)
			end
		end, {
			ConversationId, p11, UseMemoResult, ConversationMessageStore,
			ConversationMessageListStore, UseItemListInputsResult
		})
		
		if FFlagAppChatMessageItemListCurrentOnSwitchModule then
			UseSignalStateFunction(UseMemoResult1)
			
			return UseMemoResult1(false)
		else
			return UseSignalStateFunction(UseMemoResult1)
		end
	end,
	buildMessageItemList = buildMessageItemList,
	createIncrementalMessageItemList = createIncrementalMessageItemList
}