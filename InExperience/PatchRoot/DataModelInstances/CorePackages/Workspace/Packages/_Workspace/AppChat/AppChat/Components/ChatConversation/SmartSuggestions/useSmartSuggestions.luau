-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local OrderedMap = require(Parent.AppCommonLib).OrderedMap
local UseCanAccessPartyModule = require(Parent.Squads.useCanAccessParty)
local RoactRodux = require(Parent.RoactUtils).Hooks.RoactRodux
local UseSelectorFunction = RoactRodux.useSelector
local UseStoreFunction = RoactRodux.useStore
local ConstantsModule = require(AppChat.Components.EventReceivers.Constants)
local _ = require(AppChat.Components.EventReceivers.PlatformChatConversationTypes)
local UseRealtimePlatformChatConversationModule = require(AppChat.Components.EventReceivers.useRealtimePlatformChatConversation)
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local MessageModelModule = require(AppChat.Models.MessageModel)
local FetchSmartSuggestionsModule = require(script.Parent.fetchSmartSuggestions)
local UseStartPartySuggestionModule = require(script.Parent.useStartPartySuggestion)
local CreateSmartSuggestionActionHandlerFunction = require(script.Parent.SmartSuggestionActionHandler).createSmartSuggestionActionHandler
local SuggestionType = require(script.Parent.Types).SuggestionType

local function getConversationMessages(State, ConversationId) --[[ Line: 48 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: GetDeepValueModule (copy)
	if ConversationId == nil then
		return nil
	else
		local DeepValueModule = GetDeepValueModule(State, `ChatAppReducer.Conversations.{ConversationId}`)
		
		return if DeepValueModule == nil or DeepValueModule.messages == nil then nil else DeepValueModule.messages
	end
end

local function getLatestUserMessageId(State, ConversationId)
	-- upvalues: GetDeepValueModule (copy), OrderedMap (copy), MessageModelModule (copy), getConversationMessages (copy)
	local ConversationMessages = getConversationMessages(State, ConversationId)
	if ConversationMessages == nil or ConversationMessages.keys == nil or ConversationMessages.values == nil then
		return nil
	end
	local ByIndex = nil
	for i = OrderedMap.Length(ConversationMessages), 1, -1 do
		ByIndex = OrderedMap.GetByIndex(ConversationMessages, i)
		
		if ByIndex and ByIndex.senderType == MessageModelModule.SenderTypes.User then
			return ByIndex.id
		end
	end
	return nil
end

local function isMessageCommitted(State, ConversationId, MessageId): boolean --[[ Line: 77 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetDeepValueModule (copy), OrderedMap (copy), getConversationMessages (copy)
	local ConversationMessages = getConversationMessages(State, ConversationId)
	return ConversationMessages ~= nil and (ConversationMessages.values ~= nil and OrderedMap.Get(ConversationMessages, MessageId) ~= nil)
end

return function(ConversationId, SendMessage, SendGameLinkChatMessage)
	-- upvalues: UseCanAccessPartyModule (copy), UseStartPartySuggestionModule (copy), UseStoreFunction (copy), ReactModule (copy), getLatestUserMessageId (copy), UseSelectorFunction (copy), CreateSmartSuggestionActionHandlerFunction (copy), CryoModule (copy), SuggestionType (copy), FetchSmartSuggestionsModule (copy), ConstantsModule (copy), GetDeepValueModule (copy), OrderedMap (copy), UseRealtimePlatformChatConversationModule (copy), getConversationMessages (copy), isMessageCommitted (copy)
	local UseStartPartySuggestionModuleResult = UseStartPartySuggestionModule(ConversationId, (UseCanAccessPartyModule()))
	local CanStartParty = UseStartPartySuggestionModuleResult.canStartParty
	local StartParty = UseStartPartySuggestionModuleResult.startParty
	local UseStoreResult = UseStoreFunction()
	local UseSelectorResult = UseSelectorFunction((ReactModule.useCallback(function(p1)
		-- upvalues: getLatestUserMessageId (upval), ConversationId (copy)
		return (getLatestUserMessageId(p1, ConversationId))
	end, { ConversationId })))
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
		return CryoModule.List.filter(UseStateResult, function(p1)
			-- upvalues: SuggestionType (upval), CanStartParty (upval)
			return p1.type ~= SuggestionType.StartParty or CanStartParty
		end)
	end, { UseStateResult, CanStartParty })
	local UseRefResult = ReactModule.useRef({
		requestId = 0,
		pendingRealtimeNotification = nil,
		previousNewestUserMessageId = UseSelectorResult,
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
				end
			end):catch(function() end)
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
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: ConstantsModule (upval), ConversationId (copy), UseStoreResult (copy), getLatestUserMessageId (upval), GetDeepValueModule (upval), OrderedMap (upval), UseRefResult (copy), UseResult (copy), getConversationMessages (upval)
		if p1.Type ~= ConstantsModule.PlatformChatConversation.Types.ConversationSuggestionsGenerated then return end
		if ConversationId == nil or p1.ConversationId ~= ConversationId then return end
		local State = UseStoreResult:getState()
		local LatestUserMessageId = getLatestUserMessageId(State, ConversationId)
		
		if p1.MessageId ~= LatestUserMessageId then
			local MessageId = p1.MessageId
			local ConversationMessages = getConversationMessages(State, ConversationId)
			if ConversationMessages == nil or (ConversationMessages.values == nil or OrderedMap.Get(ConversationMessages, MessageId) == nil) then
				UseRefResult.current.pendingRealtimeNotification = {
					conversationId = ConversationId,
					messageId = p1.MessageId
				}
				
				return
			end
		elseif UseRefResult.current.newestMessageConversationId == ConversationId and UseRefResult.current.previousNewestUserMessageId == p1.MessageId then
			UseResult()
		else
			UseRefResult.current.pendingRealtimeNotification = {
				conversationId = ConversationId,
				messageId = p1.MessageId
			}
		end
	end, { ConversationId, UseStoreResult, UseResult })
	UseRealtimePlatformChatConversationModule(UseResult1, { UseResult1 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseSelectorResult (copy), ConversationId (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), UseResult (copy), UseStoreResult (copy), GetDeepValueModule (upval), OrderedMap (upval), getConversationMessages (upval), isMessageCommitted (upval)
		local PreviousNewestUserMessageId = UseRefResult.current.previousNewestUserMessageId
		local NewestMessageConversationId = UseRefResult.current.newestMessageConversationId
		UseRefResult.current.previousNewestUserMessageId = UseSelectorResult
		UseRefResult.current.newestMessageConversationId = ConversationId
		
		if PreviousNewestUserMessageId == UseSelectorResult then return end
		if NewestMessageConversationId ~= ConversationId then return end
		local Current = UseRefResult.current
		Current.requestId += 1
		UseStateResult2({})
		UseStateResult2_1(false)
		local PendingRealtimeNotification = UseRefResult.current.pendingRealtimeNotification
		
		if PendingRealtimeNotification == nil or PendingRealtimeNotification.conversationId ~= ConversationId then return end
		if PendingRealtimeNotification.messageId == UseSelectorResult then
			UseRefResult.current.pendingRealtimeNotification = nil
			UseResult()
			
			return
		end
		local State = UseStoreResult:getState()
		local MessageId = PendingRealtimeNotification.messageId
		if isMessageCommitted(State, ConversationId, MessageId) then
			UseRefResult.current.pendingRealtimeNotification = nil
		end
	end, {
		UseSelectorResult,
		ConversationId,
		UseStoreResult,
		UseResult
	})
	
	return {
		suggestions = UseMemoResult1,
		areSuggestionsDismissed = UseStateResult1,
		onActivated = ReactModule.useCallback(function(p1)
			-- upvalues: UseStateResult2_1 (copy), UseMemoResult (copy), ConversationId (copy)
			UseStateResult2_1(true)
			local UseMemoResultResult = UseMemoResult(p1, ConversationId)
			
			if typeof(UseMemoResultResult) == "table" and typeof(UseMemoResultResult.catch) == "function" then
				UseMemoResultResult:catch(function()
					-- upvalues: UseStateResult2_1 (upval)
					UseStateResult2_1(false)
				end)
			end
		end, { UseMemoResult, ConversationId })
	}
end