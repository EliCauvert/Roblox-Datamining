local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseCanAccessPartyModule = require(Parent.Squads.useCanAccessParty)
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local UseSelectorFunction = RoactRodux.useSelector
local UseStoreFunction = RoactRodux.useStore
local ConstantsModule = require(AppChat.Components.EventReceivers.Constants)
local _ = require(AppChat.Components.EventReceivers.PlatformChatConversationTypes)
local UseRealtimePlatformChatConversationModule = require(AppChat.Components.EventReceivers.useRealtimePlatformChatConversation)
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local MessageModelModule = require(AppChat.Models.MessageModel)
local IsUncommittedMessageModule = require(AppChat.MessageData.isUncommittedMessage)
local MessageType = require(AppChat.MessageData.Enums).MessageType
local _ = require(AppChat.MessageData.Types)
local GetConversationMessageViewModelStoreModule = require(AppChat.Stores.GetConversationMessageViewModelStore)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FetchSmartSuggestionsModule = require(script.Parent.fetchSmartSuggestions)
local UseStartPartySuggestionModule = require(script.Parent.useStartPartySuggestion)
local CreateSmartSuggestionActionHandlerFunction = require(script.Parent.SmartSuggestionActionHandler).createSmartSuggestionActionHandler
local SuggestionType = require(script.Parent.Types).SuggestionType

local function _(p1, p2)
	-- upvalues: GetDeepValueModule (copy)
	if p2 == nil then
		return nil
	else
		local DeepValueModule = GetDeepValueModule(p1, `ChatAppReducer.Conversations.{p2}`)
		
		return if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
	end
end

local function getLatestUserMessageId(State, ConversationId)
	-- upvalues: GetDeepValueModule (copy), OrderedMap (copy), MessageModelModule (copy)
	local Messages = nil
	if ConversationId == nil then
		Messages = nil
	else
		local DeepValueModule = GetDeepValueModule(State, `ChatAppReducer.Conversations.{ConversationId}`)
		Messages = if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
	end
	if Messages == nil or Messages.keys == nil or Messages.values == nil then
		return nil
	end
	local ByIndex = nil
	for i = OrderedMap.Length(Messages), 1, -1 do
		ByIndex = OrderedMap.GetByIndex(Messages, i)
		
		if ByIndex and ByIndex.senderType == MessageModelModule.SenderTypes.User then
			return ByIndex.id
		end
	end
	return nil
end

local _ = function(p1, p2, p3): boolean
	-- upvalues: GetDeepValueModule (copy), OrderedMap (copy)
	local Messages = nil
	if p2 == nil then
		Messages = nil
	else
		local DeepValueModule = GetDeepValueModule(p1, `ChatAppReducer.Conversations.{p2}`)
		Messages = if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
	end
	return Messages ~= nil and (Messages.values ~= nil and OrderedMap.Get(Messages, p3) ~= nil)
end

local _ = function(p1): boolean
	-- upvalues: IsUncommittedMessageModule (copy)
	return p1 ~= nil and not IsUncommittedMessageModule(p1)
end

local function getLatestUserMessageIdFromSignals(ConversationId, p1)
	-- upvalues: GetConversationMessageViewModelStoreModule (copy), IsUncommittedMessageModule (copy), MessageType (copy)
	if ConversationId == nil then
		return nil
	end
	local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
	local ConversationMessageStore = ConversationMessageViewModelStoreModule.conversationMessageStore
	local Message = nil
	
	for _, value in ConversationMessageViewModelStoreModule.conversationMessageListStore.getOrderedIds(ConversationId, p1) do
		Message = ConversationMessageStore.getMessage(value, p1)
		
		if Message ~= nil and (Message ~= nil and not IsUncommittedMessageModule(Message) and Message.type == MessageType.User) then
			return Message.id
		end
	end
	return nil
end

local _ = function(p2, p3): boolean
	-- upvalues: GetConversationMessageViewModelStoreModule (copy), IsUncommittedMessageModule (copy)
	local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
	local v1 = false
	
	if ConversationMessageViewModelStoreModule.conversationMessageListStore.getIndex(p2, p3, false) ~= nil then
		local Message = ConversationMessageViewModelStoreModule.conversationMessageStore.getMessage(p3, false)
		v1 = Message ~= nil and not IsUncommittedMessageModule(Message)
	end
	return v1
end

return function(ConversationId, SendMessage, SendGameLinkChatMessage)
	-- upvalues: UseCanAccessPartyModule (copy), UseStartPartySuggestionModule (copy), FFlagAppChatUseSignalsForConversationsModule (copy), ReactModule (copy), SignalsModule (copy), getLatestUserMessageIdFromSignals (copy), UseSignalStateFunction (copy), UseStoreFunction (copy), getLatestUserMessageId (copy), UseSelectorFunction (copy), CreateSmartSuggestionActionHandlerFunction (copy), CryoModule (copy), SuggestionType (copy), FetchSmartSuggestionsModule (copy), ConstantsModule (copy), GetConversationMessageViewModelStoreModule (copy), IsUncommittedMessageModule (copy), GetDeepValueModule (copy), OrderedMap (copy), UseRealtimePlatformChatConversationModule (copy)
	local UseStartPartySuggestionModuleResult = UseStartPartySuggestionModule(ConversationId, (UseCanAccessPartyModule()))
	local CanStartParty = UseStartPartySuggestionModuleResult.canStartParty
	local StartParty = UseStartPartySuggestionModuleResult.startParty
	local v1 = nil
	local UseMemoResultResult = nil
	
	if FFlagAppChatUseSignalsForConversationsModule then
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), getLatestUserMessageIdFromSignals (upval), ConversationId (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: getLatestUserMessageIdFromSignals (upval), ConversationId (upval)
				return (getLatestUserMessageIdFromSignals(ConversationId, p2))
			end)
		end, { ConversationId or false })
		UseSignalStateFunction(UseMemoResult)
		UseMemoResultResult = UseMemoResult(false)
	else
		v1 = UseStoreFunction()
		UseMemoResultResult = UseSelectorFunction((ReactModule.useCallback(function(p2)
			-- upvalues: getLatestUserMessageId (upval), ConversationId (copy)
			return (getLatestUserMessageId(p2, ConversationId))
		end, { ConversationId })))
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateSmartSuggestionActionHandlerFunction (upval), SendMessage (copy), SendGameLinkChatMessage (copy), StartParty (copy)
		return CreateSmartSuggestionActionHandlerFunction({
			sendMessage = SendMessage,
			sendGameLinkChatMessage = SendGameLinkChatMessage,
			startParty = StartParty
		})
	end, { SendMessage, SendGameLinkChatMessage, StartParty })
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), UseStateResult (copy), SuggestionType (upval), CanStartParty (copy)
		return CryoModule.List.filter(UseStateResult, function(p2)
			-- upvalues: SuggestionType (upval), CanStartParty (upval)
			return p2.type ~= SuggestionType.StartParty or CanStartParty
		end)
	end, { UseStateResult, CanStartParty })
	local UseRefResult = ReactModule.useRef({
		requestId = 0,
		pendingRealtimeNotification = nil,
		previousNewestUserMessageId = UseMemoResultResult,
		newestMessageConversationId = ConversationId
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: ConversationId (copy), UseRefResult (copy), FetchSmartSuggestionsModule (upval), UseStateResult2 (copy), UseStateResult2_1 (copy)
		if ConversationId ~= nil then
			local Current = UseRefResult.current
			Current.requestId += 1
			local RequestId = UseRefResult.current.requestId
			FetchSmartSuggestionsModule(ConversationId):andThen(function(Result)
				-- upvalues: UseRefResult (upval), RequestId (copy), UseStateResult2 (upval), UseStateResult2_1 (upval)
				if UseRefResult.current.requestId == RequestId then
					UseStateResult2(Result)
					UseStateResult2_1(false)
					
					return
				end
			end):catch(function() end)
			
			return
		end
	end, { ConversationId })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), UseResult (copy), UseRefResult (copy)
		UseStateResult2({})
		UseStateResult2_1(false)
		UseResult()
		
		return function()
			-- upvalues: UseRefResult (upval)
			local Current = UseRefResult.current
			Current.requestId += 1
			UseRefResult.current.pendingRealtimeNotification = nil
		end
	end, { ConversationId, UseResult })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: ConstantsModule (upval), ConversationId (copy), FFlagAppChatUseSignalsForConversationsModule (upval), getLatestUserMessageIdFromSignals (upval), GetConversationMessageViewModelStoreModule (upval), IsUncommittedMessageModule (upval), v1 (ref), getLatestUserMessageId (upval), GetDeepValueModule (upval), OrderedMap (upval), UseRefResult (copy), UseResult (copy)
		if p2.Type ~= ConstantsModule.PlatformChatConversation.Types.ConversationSuggestionsGenerated then return end
		if ConversationId == nil or p2.ConversationId ~= ConversationId then return end
		local HasGetResult: boolean? = nil
		local LatestUserMessageIdFromSignals = nil
		
		if FFlagAppChatUseSignalsForConversationsModule then
			LatestUserMessageIdFromSignals = getLatestUserMessageIdFromSignals(ConversationId, false)
			
			if p2.MessageId ~= LatestUserMessageIdFromSignals then
				local MessageId = p2.MessageId
				local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
				HasGetResult = false
				
				if ConversationMessageViewModelStoreModule.conversationMessageListStore.getIndex(ConversationId, MessageId, false) ~= nil then
					local Message = ConversationMessageViewModelStoreModule.conversationMessageStore.getMessage(MessageId, false)
					HasGetResult = Message ~= nil and not IsUncommittedMessageModule(Message)
				end
			end
		else
			local State = v1:getState()
			LatestUserMessageIdFromSignals = getLatestUserMessageId(State, ConversationId)
			
			if p2.MessageId ~= LatestUserMessageIdFromSignals then
				local MessageId = p2.MessageId
				local Messages = nil
				
				if ConversationId == nil then
					Messages = nil
				else
					local DeepValueModule = GetDeepValueModule(State, `ChatAppReducer.Conversations.{ConversationId}`)
					Messages = if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
				end
				HasGetResult = Messages ~= nil and (Messages.values ~= nil and OrderedMap.Get(Messages, MessageId) ~= nil)
			end
		end
		if p2.MessageId == LatestUserMessageIdFromSignals then
			if UseRefResult.current.newestMessageConversationId == ConversationId and UseRefResult.current.previousNewestUserMessageId == p2.MessageId then
				UseResult()
				
				return
			else
				UseRefResult.current.pendingRealtimeNotification = {
					conversationId = ConversationId,
					messageId = p2.MessageId
				}
				
				return
			end
		elseif not HasGetResult then
			UseRefResult.current.pendingRealtimeNotification = {
				conversationId = ConversationId,
				messageId = p2.MessageId
			}
			
			return
		else
		end
	end, { ConversationId, v1, UseResult })
	UseRealtimePlatformChatConversationModule(UseResult1, { UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseMemoResultResult (ref), ConversationId (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseResult (copy), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationMessageViewModelStoreModule (upval), IsUncommittedMessageModule (upval), v1 (ref), GetDeepValueModule (upval), OrderedMap (upval)
		local NewestMessageConversationId = UseRefResult.current.newestMessageConversationId
		UseRefResult.current.previousNewestUserMessageId = UseMemoResultResult
		UseRefResult.current.newestMessageConversationId = ConversationId
		
		if UseRefResult.current.previousNewestUserMessageId == UseMemoResultResult then return end
		if NewestMessageConversationId ~= ConversationId then return end
		local Current = UseRefResult.current
		Current.requestId += 1
		UseStateResult2({})
		UseStateResult2_1(false)
		local PendingRealtimeNotification = UseRefResult.current.pendingRealtimeNotification
		
		if PendingRealtimeNotification == nil or PendingRealtimeNotification.conversationId ~= ConversationId then return end
		if PendingRealtimeNotification.messageId == UseMemoResultResult then
			UseRefResult.current.pendingRealtimeNotification = nil
			UseResult()
			
			return
		end
		local HasGetResult = nil
		if FFlagAppChatUseSignalsForConversationsModule then
			local MessageId = PendingRealtimeNotification.messageId
			local ConversationMessageViewModelStoreModule = GetConversationMessageViewModelStoreModule(false)
			HasGetResult = false
			
			if ConversationMessageViewModelStoreModule.conversationMessageListStore.getIndex(ConversationId, MessageId, false) ~= nil then
				local Message = ConversationMessageViewModelStoreModule.conversationMessageStore.getMessage(MessageId, false)
				HasGetResult = Message ~= nil and not IsUncommittedMessageModule(Message)
			end
		else
			local State = v1:getState()
			local MessageId1 = PendingRealtimeNotification.messageId
			local Messages = nil
			
			if ConversationId == nil then
				Messages = nil
			else
				local DeepValueModule = GetDeepValueModule(State, `ChatAppReducer.Conversations.{ConversationId}`)
				Messages = if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
			end
			HasGetResult = Messages ~= nil and (Messages.values ~= nil and OrderedMap.Get(Messages, MessageId1) ~= nil)
		end
		if HasGetResult then
			UseRefResult.current.pendingRealtimeNotification = nil
		end
	end, { UseMemoResultResult, ConversationId, v1, UseResult })
	
	return {
		suggestions = UseMemoResult1,
		areSuggestionsDismissed = UseStateResult1,
		onActivated = ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult2_1 (copy), UseMemoResult (copy), ConversationId (copy)
			UseStateResult2_1(true)
			local UseMemoResultResult = UseMemoResult(p2, ConversationId)
			
			if typeof(UseMemoResultResult) == "table" and typeof(UseMemoResultResult.catch) == "function" then
				UseMemoResultResult:catch(function()
					-- upvalues: UseStateResult2_1 (upval)
					UseStateResult2_1(false)
				end)
			end
		end, { UseMemoResult, ConversationId })
	}
end