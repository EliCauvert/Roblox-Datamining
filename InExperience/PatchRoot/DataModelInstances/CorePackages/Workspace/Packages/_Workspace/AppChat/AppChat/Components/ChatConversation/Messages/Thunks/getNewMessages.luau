local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local FFlagDisableLegacyReportToDiagModule = require(Parent.SharedFlags.FFlagDisableLegacyReportToDiag)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local ConstantsModule = require(AppChat.Constants)
local ReportToDiagByCountryCodeModule = require(AppChat.Utils.reportToDiagByCountryCode)
local NewResult = require(AppChat.Logger):new(script.Name)
local FFlagAppChatPerfTrackingModule = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestonesModule = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)
local GetMessageReactionsStoreModule = require(AppChat.Stores.GetMessageReactionsStore)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil

local function _(p1)
	-- upvalues: ReportToDiagByCountryCodeModule (copy), ConstantsModule (copy)
	ReportToDiagByCountryCodeModule(ConstantsModule.PerformanceMeasurement.LUA_CHAT_RECEIVE_MESSAGE, "MessageReceivedTime", tick() - p1)
end

return function(ConversationId, p1, p2)
	-- upvalues: NewResult (copy), FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), SearchIntroducedConversationIdsModule (copy), AppChatNetworkingModule (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), FFlagDisableLegacyReportToDiagModule (copy), ReportToDiagByCountryCodeModule (copy), ConstantsModule (copy), FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), PromiseModule (copy)
	NewResult:info("Getting new messages for {}", ConversationId)
	
	return function(p3)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), ConversationId (copy), SearchIntroducedConversationIdsModule (upval), AppChatNetworkingModule (upval), NewResult (upval), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), p1 (copy), AppChatPerfTrackerModule (upval), FFlagDisableLegacyReportToDiagModule (upval), p2 (copy), ReportToDiagByCountryCodeModule (upval), ConstantsModule (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStoreModule (upval), PromiseModule (upval)
		local List = {}
		
		if not (if FFlagAppChatUseSignalsForConversationsModule then GetConversationStoreModule(false).getConversation(ConversationId, false) else p3:getState().ChatAppReducer.Conversations[ConversationId]) or FFlagAppChatUseSignalsForConversationsModule and SearchIntroducedConversationIdsModule.has(ConversationId) then
			table.insert(List, p3:dispatch(AppChatNetworkingModule.rodux.GetConversationDetails.API(ConversationId)):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:error(`AppChatNetworking failure in GetConversationDetails: {tostring(Err)}`)
			end))
		end
		local NoP2: boolean = FFlagAppChatPerfTrackingModule and (FFlagAppChatMessageTTIMilestonesModule and not p1)
		
		if NoP2 then
			local config = { conversationId = ConversationId }
			AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, config)
			AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, config)
			AppChatPerfTrackerModule.trackRequest(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, "GetNewerMessages", config)
		end
		table.insert(List, p3:dispatch(AppChatNetworkingModule.rodux.GetNewerMessages.API(ConversationId)):andThen(function(Result)
			-- upvalues: FFlagDisableLegacyReportToDiagModule (upval), p2 (upval), ReportToDiagByCountryCodeModule (upval), ConstantsModule (upval), NoP2 (copy), ConversationId (upval), AppChatPerfTrackerModule (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStoreModule (upval)
			if not FFlagDisableLegacyReportToDiagModule then
				ReportToDiagByCountryCodeModule(ConstantsModule.PerformanceMeasurement.LUA_CHAT_RECEIVE_MESSAGE, "MessageReceivedTime", tick() - p2)
			end
			if NoP2 then
				local config = { conversationId = ConversationId }
				AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, config)
				AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Subphase.ResponseReceived, config)
			end
			if FFlagAppChatEnableReactions and Result.responseBody then
				GetMessageReactionsStoreModule(false).ingestMessageReactions(Result.responseBody.messages)
			end
		end):catch(function(Err)
			-- upvalues: NewResult (upval)
			NewResult:error(`AppChatNetworking failure in GetNewerMessages: {tostring(Err)}`)
		end))
		
		return PromiseModule.allSettled(List)
	end
end