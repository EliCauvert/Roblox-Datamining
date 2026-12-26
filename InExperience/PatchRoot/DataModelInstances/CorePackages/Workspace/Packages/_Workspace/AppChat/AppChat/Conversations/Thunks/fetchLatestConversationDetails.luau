-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local ProcessConversationsModule = require(script.Parent.processConversations)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local LoggerModule = require(AppChat.Logger)
local FFlagAppChatPerfTrackingModule = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestonesModule = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)

return function(ConversationId)
	-- upvalues: LoggerModule (copy), FFlagAppChatPerfTrackingModule (copy), FFlagAppChatMessageTTIMilestonesModule (copy), AppChatPerfTrackerModule (copy), AppChatNetworkingModule (copy), ProcessConversationsModule (copy), ConversationChannelsModule (copy)
	return function(p1)
		-- upvalues: LoggerModule (upval), ConversationId (copy), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), AppChatPerfTrackerModule (upval), AppChatNetworkingModule (upval), ProcessConversationsModule (upval), ConversationChannelsModule (upval)
		LoggerModule:info("Fetching latest conversation details for conversationId: {}", ConversationId)
		
		if FFlagAppChatPerfTrackingModule and FFlagAppChatMessageTTIMilestonesModule then
			local Data = { conversationId = ConversationId }
			AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, Data)
			AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, Data)
			AppChatPerfTrackerModule.trackRequest(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, "GetConversationDetails", Data)
		end
		return p1:dispatch(AppChatNetworkingModule.rodux.GetConversationDetails.API(ConversationId)):andThen(function(Result)
			-- upvalues: p1 (copy), ProcessConversationsModule (upval), FFlagAppChatPerfTrackingModule (upval), FFlagAppChatMessageTTIMilestonesModule (upval), ConversationId (upval), AppChatPerfTrackerModule (upval), ConversationChannelsModule (upval)
			local ResponseBody = Result.responseBody
			assert(ResponseBody.conversations and #ResponseBody.conversations == 1, "Expected exactly one conversation in response body")
			p1:dispatch(ProcessConversationsModule(ResponseBody.conversations))
			
			if FFlagAppChatPerfTrackingModule and FFlagAppChatMessageTTIMilestonesModule then
				local Data = { conversationId = ConversationId }
				AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, Data)
				AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Subphase.ResponseReceived, Data)
			end
			return ConversationChannelsModule.fromChannelsApi(ResponseBody.conversations[1])
		end):catch(function(Err)
			-- upvalues: LoggerModule (upval)
			LoggerModule:warning("Failure in fetchLatestConversationDetails, Status: " .. tostring(Err))
		end)
	end
end