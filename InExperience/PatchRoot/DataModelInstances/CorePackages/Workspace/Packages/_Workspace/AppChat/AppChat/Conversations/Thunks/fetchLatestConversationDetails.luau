local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local ProcessConversationsModule = require(script.Parent.processConversations)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local LoggerModule = require(AppChat.Logger)
local AppChatPerfTrackerModule = require(AppChat.Telemetry.AppChatPerfTracker)

return function(ConversationId)
	-- upvalues: LoggerModule (copy), AppChatPerfTrackerModule (copy), AppChatNetworkingModule (copy), ProcessConversationsModule (copy), ConversationChannelsModule (copy)
	return function(p1)
		-- upvalues: LoggerModule (upval), ConversationId (copy), AppChatPerfTrackerModule (upval), AppChatNetworkingModule (upval), ProcessConversationsModule (upval), ConversationChannelsModule (upval)
		LoggerModule:info("Fetching latest conversation details for conversationId: {}", ConversationId)
		local config = { conversationId = ConversationId }
		AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, config)
		AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Subphase.NetworkFetch, config)
		AppChatPerfTrackerModule.trackRequest(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataStarted.Name, "GetConversationDetails", config)
		
		return p1:dispatch(AppChatNetworkingModule.rodux.GetConversationDetails.API(ConversationId)):andThen(function(Result)
			-- upvalues: p1 (copy), ProcessConversationsModule (upval), ConversationId (upval), AppChatPerfTrackerModule (upval), ConversationChannelsModule (upval)
			local ResponseBody = Result.responseBody
			assert(ResponseBody.conversations and #ResponseBody.conversations == 1, "Expected exactly one conversation in response body")
			p1:dispatch(ProcessConversationsModule(ResponseBody.conversations))
			local config = { conversationId = ConversationId }
			AppChatPerfTrackerModule.trackMilestone(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, config)
			AppChatPerfTrackerModule.trackSubphase(AppChatPerfTrackerModule.Events.ChatConversationTTI, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Name, AppChatPerfTrackerModule.Milestone.PrimaryDataReady.Subphase.ResponseReceived, config)
			
			return ConversationChannelsModule.fromChannelsApi(ResponseBody.conversations[1])
		end):catch(function(Err)
			-- upvalues: LoggerModule (upval)
			LoggerModule:warning("Failure in fetchLatestConversationDetails, Status: " .. tostring(Err))
		end)
	end
end