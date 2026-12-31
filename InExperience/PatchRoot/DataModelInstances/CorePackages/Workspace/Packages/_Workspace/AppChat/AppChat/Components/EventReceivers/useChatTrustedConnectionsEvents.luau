local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local ReactModule = require(Parent.React)
local UseGetConversationFromIdModule = require(AppChat.Hooks.useGetConversationFromId)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local RefreshConversationUnfilteredThreadsDetailsModule = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local ReloadMessagesForConversationsModule = require(AppChat.Conversations.Thunks.reloadMessagesForConversations)
local UseIsInExperienceModule = require(AppChat.Hooks.useIsInExperience)
local TrustedConnections = require(script.Parent.Constants).TrustedConnections
local _ = require(script.Parent.TrustedConnectionsNotificationTypes)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local ConversationModerationTypeChangedModule = require(AppChat.Conversations.Actions.ConversationModerationTypeChanged)
local CryoModule = require(Parent.Cryo)
local NewResult = require(AppChat.Logger):new(script.Name)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil

return function(p1)
	-- upvalues: UseDispatchFunction (copy), FFlagAppChatUseSignalsForConversationsModule (copy), UseSelectorFunction (copy), UseGetConversationFromIdModule (copy), UseIsInExperienceModule (copy), UseLocalUserIdFunction (copy), ReactModule (copy), ConversationChannelsModule (copy), RefreshConversationUnfilteredThreadsDetailsModule (copy), GetConversationStoreModule (copy), CryoModule (copy), ConversationModerationTypeChangedModule (copy), SearchIntroducedConversationIdsModule (copy), ReloadMessagesForConversationsModule (copy), RealtimeDeliveryModule (copy), TrustedConnections (copy), NewResult (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseSelectorResult = if FFlagAppChatUseSignalsForConversationsModule then nil else UseSelectorFunction(function(p2)
		return p2.ChatAppReducer.Conversations
	end)
	local UseGetConversationFromIdModuleResult = UseGetConversationFromIdModule(p1.activeConversationId)
	local UseIsInExperienceModuleResult = UseIsInExperienceModule()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseGetConversationFromIdModuleResult (copy), ConversationChannelsModule (upval), UseDispatchResult (copy), RefreshConversationUnfilteredThreadsDetailsModule (upval), UseIsInExperienceModuleResult (copy)
		if UseGetConversationFromIdModuleResult and UseGetConversationFromIdModuleResult.participants and UseGetConversationFromIdModuleResult.type == ConversationChannelsModule.Type.OneToOne and p2 then
			for _, participant in UseGetConversationFromIdModuleResult.participants do
				if participant == p2 then
					UseDispatchResult(RefreshConversationUnfilteredThreadsDetailsModule(UseGetConversationFromIdModuleResult.id, UseIsInExperienceModuleResult))
					break
				end
			end
		end
	end, {
		UseDispatchResult,
		UseGetConversationFromIdModuleResult,
		UseIsInExperienceModuleResult
	})
	local UseResult1 = ReactModule.useCallback(function(p3, p4)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), UseSelectorResult (copy), ConversationChannelsModule (upval), CryoModule (upval), UseDispatchResult (copy), ConversationModerationTypeChangedModule (upval)
		local Conversations = if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false).getConversations(false) else UseSelectorResult
		for _, conversation in pairs(Conversations) do
			if conversation.type == ConversationChannelsModule.Type.OneToOne and conversation.participants and conversation.source == ConversationChannelsModule.Source.Friends and CryoModule.List.find(conversation.participants, p3) then
				UseDispatchResult(ConversationModerationTypeChangedModule(conversation.id, p4))
				break
			end
		end
	end, { UseDispatchResult, UseSelectorResult })
	local UseResult2 = ReactModule.useCallback(function(p5)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), UseSelectorResult (copy), SearchIntroducedConversationIdsModule (upval), CryoModule (upval), UseDispatchResult (copy), ReloadMessagesForConversationsModule (upval)
		local Ids = {}
		local Conversations = if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false).getConversations(false) else UseSelectorResult
		for _, conversation in pairs(Conversations) do
			if (not FFlagAppChatUseSignalsForConversationsModule or not SearchIntroducedConversationIdsModule.has(conversation.id)) and (conversation.participants and CryoModule.List.find(conversation.participants, p5)) then
				table.insert(Ids, conversation.id)
			end
		end
		if #Ids ~= 0 then
			UseDispatchResult(ReloadMessagesForConversationsModule(Ids))
			
			return
		end
	end, { UseDispatchResult, UseSelectorResult })
	RealtimeDeliveryModule.useRealtimeNamespace(TrustedConnections.Namespace, function(Mouse)
		-- upvalues: NewResult (upval), TrustedConnections (upval), UseLocalUserIdResult (copy), UseResult (copy), UseResult1 (copy), ConversationChannelsModule (upval), UseResult2 (copy)
		NewResult:debug("Received Realtime Event " .. TrustedConnections.Namespace .. " -> Actor: " .. tostring(Mouse.Actor) .. ", Target: " .. tostring(Mouse.Target) .. ", EventType: " .. tostring(Mouse.EventType))
		local Text = tostring(Mouse.Actor)
		local Text1 = tostring(Mouse.Target)
		local EventType = Mouse.EventType
		
		if EventType == TrustedConnections.EventTypes.TrustedConnectionCreated or EventType == TrustedConnections.EventTypes.TrustedConnectionDeleted then
			local Text2: string = if Text == UseLocalUserIdResult then Text1 else Text
			
			if EventType == TrustedConnections.EventTypes.TrustedConnectionCreated then
				UseResult(Text2)
				UseResult1(Text2, ConversationChannelsModule.ModerationType.TrustedComms)
			else
				UseResult1(Text2, ConversationChannelsModule.ModerationType.Moderated)
			end
			UseResult2(Text2)
			
			return
		elseif EventType ~= TrustedConnections.EventTypes.TrustedConnectionRequestSent then
			NewResult:debug("EventType: " .. tostring(EventType) .. " is not suppoprted.")
			
			return
		else
			if Text == UseLocalUserIdResult then
				UseResult(Text1)
				
				return
			else
				UseResult(Text)
			end
		end
	end, { UseLocalUserIdResult, UseResult, UseResult1, UseResult2 })
end