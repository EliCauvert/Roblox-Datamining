-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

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

local function v13(p1) --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ReportToDiagByCountryCodeModule (copy), ConstantsModule (copy)
	ReportToDiagByCountryCodeModule(ConstantsModule.PerformanceMeasurement.LUA_CHAT_RECEIVE_MESSAGE, "MessageReceivedTime", tick() - p1)
end

return function(ConversationId, p1, p2)
	-- upvalues: NewResult (copy), AppChatNetworkingModule (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), FFlagDisableLegacyReportToDiagModule (copy), ReportToDiagByCountryCodeModule (copy), ConstantsModule (copy), FFlagAppChatEnableReactions (copy), GetMessageReactionsStoreModule (copy), PromiseModule (copy), v13 (copy)
	NewResult:info("Getting new messages for {}", ConversationId)
	
	return function(p3)
		-- upvalues: ConversationId (copy), AppChatNetworkingModule (upval), NewResult (upval), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), p1 (copy), AppChatPerfTrackerModule (upval), FFlagDisableLegacyReportToDiagModule (upval), p2 (copy), ReportToDiagByCountryCodeModule (upval), ConstantsModule (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStoreModule (upval), PromiseModule (upval), v13 (upval)
		local List = {}
		
		if not p3:getState().ChatAppReducer.Conversations[ConversationId] then
			table.insert(List, p3:dispatch(AppChatNetworkingModule.rodux.GetConversationDetails.API(ConversationId)):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:error(`AppChatNetworking failure in GetConversationDetails: {tostring(Err)}`)
			end))
		end
		local NoP2: boolean = FFlagAppChatPerfTrackingModule and (FFlagAppChatMessageTTIMilestonesModule and not p1)
		
		if NoP2 then
			local Data = { conversationId = ConversationId }
			AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, Data)
			AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, Data)
			AppChatPerfTrackerModule.trackRequest(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, "GetNewerMessages", Data)
		end
		table.insert(List, p3:dispatch(AppChatNetworkingModule.rodux.GetNewerMessages.API(ConversationId)):andThen(function(Result)
			-- upvalues: FFlagDisableLegacyReportToDiagModule (upval), p2 (upval), ReportToDiagByCountryCodeModule (upval), ConstantsModule (upval), NoP2 (copy), ConversationId (upval), AppChatPerfTrackerModule (upval), FFlagAppChatEnableReactions (upval), GetMessageReactionsStoreModule (upval), v13 (upval)
			if not FFlagDisableLegacyReportToDiagModule then
				v13(p2)
			end
			if NoP2 then
				local Data = { conversationId = ConversationId }
				AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, Data)
				AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.MessageReceiveTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Subphase.ResponseReceived, Data)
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