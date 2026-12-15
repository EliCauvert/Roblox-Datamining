local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local SharedFlagsModule = require(AppChat.Parent.SharedFlags)
local ConstantsModule = require(AppChat.Constants)
local GetOverlayStoreModule = require(AppChat.Stores.GetOverlayStore)
local OverlayTypesModule = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local LoggerModule = require(AppChat.Logger)
local FetchLatestConversationDetailsModule = require(AppChat.Conversations.Thunks.fetchLatestConversationDetails)
local ShouldShowOSAForConversationModule = require(AppChat.Utils.shouldShowOSAForConversation)
local ShouldShowU13ChatOptInForConversationModule = require(AppChat.Utils.shouldShowU13ChatOptInForConversation)
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local ReceivedConversationModule = require(AppChat.Conversations.Actions.ReceivedConversation)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local ConversationModule = require(AppChat.Models.Conversation)
local ConversationRoduxSeedModule = require(AppChat.Utils.ConversationRoduxSeed)
local IsFriendsPlaceholderConversationFunction = ConversationRoduxSeedModule.isFriendsPlaceholderConversation
local FFlagAppChatShowOSAOnPageEntry = SharedFlagsModule.FFlagAppChatShowOSAOnPageEntry
local FFlagAppChatRefreshHistoryOnPush = SharedFlagsModule.FFlagAppChatRefreshHistoryOnPush
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)

local function evaluateAndShowGate(p1, Conversation, Callback)
	-- upvalues: FFlagAppChatRefreshHistoryOnPush (copy), ShouldShowU13ChatOptInForConversationModule (copy), ConversationModule (copy), ConstantsModule (copy), ShouldShowOSAForConversationModule (copy), GetOverlayStoreModule (copy), LoggerModule (copy), OverlayTypesModule (copy), HttpService (copy), RemovedConversationModule (copy)
	local ConversationId = p1.conversationId
	local DispatchFunction = p1.dispatch
	local OnAccepted: () -> () = if FFlagAppChatRefreshHistoryOnPush and Callback then function()
		-- upvalues: p1 (copy), Callback (copy)
		p1.onAccepted()
		Callback()
	end else p1.onAccepted
	local OnDeclinedFunction = p1.onDeclined
	local ChatOptInInfoCard = nil
	local ShouldShowU13ChatOptInForConversationModule1 = ShouldShowU13ChatOptInForConversationModule(Conversation)
	
	if ShouldShowU13ChatOptInForConversationModule1 and p1.requireMultiUserForU13 then
		ShouldShowU13ChatOptInForConversationModule1 = Conversation and Conversation.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION
	end
	if ShouldShowU13ChatOptInForConversationModule1 then
		ChatOptInInfoCard = ConstantsModule.OptInVariant.ChatOptInInfoCard
	elseif ShouldShowOSAForConversationModule(Conversation) then
		ChatOptInInfoCard = ConstantsModule.OptInVariant.OsaContextCard
	end
	if ChatOptInInfoCard then
		local OverlayStoreModule = GetOverlayStoreModule(false)
		LoggerModule:debug("[OSA Gate] Showing overlay variant={} for conversation {}", ChatOptInInfoCard, ConversationId)
		OverlayStoreModule.showOverlay(OverlayTypesModule.GroupOSADialog, {
			conversationId = ConversationId,
			impressionId = HttpService:GenerateGUID(false),
			modalVariant = ChatOptInInfoCard,
			onJoin = function()
				-- upvalues: OverlayStoreModule (copy), OnAccepted (copy)
				OverlayStoreModule.dismissOverlay()
				OnAccepted()
			end,
			onDecline = function()
				-- upvalues: ConversationId (copy), Conversation (copy), ConversationModule (upval), DispatchFunction (copy), RemovedConversationModule (upval), OverlayStoreModule (copy), OnDeclinedFunction (copy)
				if ConversationId and Conversation and Conversation.conversationType == ConversationModule.Type.MULTI_USER_CONVERSATION then
					DispatchFunction(RemovedConversationModule(ConversationId))
				end
				OverlayStoreModule.dismissOverlay()
				
				if OnDeclinedFunction then
					OnDeclinedFunction()
				end
			end,
			onClose = function()
				-- upvalues: OnDeclinedFunction (copy)
				if OnDeclinedFunction then
					OnDeclinedFunction()
				end
			end
		})
		
		return
	else
		OnAccepted()
	end
end

local function _(Callback: (any) -> (), p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy)
	if FFlagAppChatUseSignalsForConversationsModule then
		return GetConversationStoreModule(false).getConversation(p1, false)
	else
		local Conversation = nil
		Callback(function(p2)
			-- upvalues: Conversation (ref), p1 (copy)
			Conversation = p2:getState().ChatAppReducer.Conversations[p1]
		end)
		
		return Conversation
	end
end

local _ = function(Callback: (any) -> (), p1)
	-- upvalues: GetConversationStoreModule (copy), ConversationRoduxSeedModule (copy), ReceivedConversationModule (copy)
	local Conversation = GetConversationStoreModule(false).getConversation(p1, false)
	
	if Conversation == nil then
		return nil
	else
		local NormalizeStoreConversationForRoduxResult = ConversationRoduxSeedModule.normalizeStoreConversationForRodux(Conversation)
		Callback(ReceivedConversationModule(NormalizeStoreConversationForRoduxResult))
		
		return NormalizeStoreConversationForRoduxResult
	end
end

return function(p1)
	-- upvalues: FFlagAppChatShowOSAOnPageEntry (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), ConversationRoduxSeedModule (copy), ReceivedConversationModule (copy), IsFriendsPlaceholderConversationFunction (copy), evaluateAndShowGate (copy), FetchLatestConversationDetailsModule (copy), FFlagAppChatRefreshHistoryOnPush (copy), LoggerModule (copy)
	local ConversationId = p1.conversationId
	local DispatchFunction = p1.dispatch
	local OnAcceptedFunction: () -> () = p1.onAccepted
	
	if not FFlagAppChatShowOSAOnPageEntry then
		OnAcceptedFunction()
		
		return
	end
	if not ConversationId or ConversationId == "" then
		OnAcceptedFunction()
		
		return
	end
	local Conversation = nil
	if FFlagAppChatUseSignalsForConversationsModule then
		Conversation = GetConversationStoreModule(false).getConversation(ConversationId, false)
	else
		local Conversation1 = nil
		DispatchFunction(function(p2)
			-- upvalues: Conversation1 (ref), ConversationId (copy)
			Conversation1 = p2:getState().ChatAppReducer.Conversations[ConversationId]
		end)
		Conversation = Conversation1
	end
	if not FFlagAppChatUseSignalsForConversationsModule and Conversation == nil then
		local Conversation2 = GetConversationStoreModule(false).getConversation(ConversationId, false)
		
		if Conversation2 == nil then
			Conversation = nil
		else
			local NormalizeStoreConversationForRoduxResult = ConversationRoduxSeedModule.normalizeStoreConversationForRodux(Conversation2)
			DispatchFunction(ReceivedConversationModule(NormalizeStoreConversationForRoduxResult))
			Conversation = NormalizeStoreConversationForRoduxResult
		end
	end
	if IsFriendsPlaceholderConversationFunction(ConversationId, Conversation) then
		evaluateAndShowGate(p1, Conversation)
		
		return
	else
		DispatchFunction(FetchLatestConversationDetailsModule(ConversationId)):andThen(function(Result)
			-- upvalues: evaluateAndShowGate (upval), p1 (copy), DispatchFunction (copy), ConversationId (copy), FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), FFlagAppChatRefreshHistoryOnPush (upval)
			local Conversation = nil
			if FFlagAppChatUseSignalsForConversationsModule then
				Conversation = GetConversationStoreModule(false).getConversation(ConversationId, false)
			else
				local Conversation1 = nil
				DispatchFunction(function(p2)
					-- upvalues: Conversation1 (ref), ConversationId (copy)
					Conversation1 = p2:getState().ChatAppReducer.Conversations[ConversationId]
				end)
				Conversation = Conversation1
			end
			evaluateAndShowGate(p1, Conversation, if FFlagAppChatRefreshHistoryOnPush and Result then p1.afterAcceptedWithDetails else nil)
		end):catch(function(Err)
			-- upvalues: LoggerModule (upval), ConversationId (copy), p1 (copy)
			LoggerModule:warning("[OSA Gate] Error fetching conversation details for {}: {}", ConversationId, (tostring(Err)))
			
			if p1.onError then
				p1.onError(Err)
			end
		end)
	end
end