local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local HasConversationChangedModule = require(AppChat.Conversations.hasConversationChanged)
local GetShouldRefetchMessagesModule = require(AppChat.Conversations.getShouldRefetchMessages)
local PaginateAndRefreshConversations = require(AppChat.Logger):new("paginateAndRefreshConversations")
local PaginateForNewerMessagesModule = require(AppChat.Conversations.Thunks.paginateForNewerMessages)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local FFlagAppChatDerivedConversationLatestActivityModule = require(AppChat.Flags.FFlagAppChatDerivedConversationLatestActivity)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil
local GetConversationViewModelStoreModule = if FFlagAppChatUseSignalsForConversationsModule and FFlagAppChatDerivedConversationLatestActivityModule then require(AppChat.Stores.GetConversationViewModelStore) else nil
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local GetUnixTimestampSecondsModule = require(AppChat.Utils.getUnixTimestampSeconds)

local function snapshotInboxConversations()
	-- upvalues: FFlagAppChatDerivedConversationLatestActivityModule (copy), GetConversationViewModelStoreModule (copy), GetConversationStoreModule (copy), SearchIntroducedConversationIdsModule (copy), GetUnixTimestampSecondsModule (copy)
	local t = {}
	local ConversationViewModelStoreModule = if FFlagAppChatDerivedConversationLatestActivityModule then GetConversationViewModelStoreModule(false) else nil
	for _, value in GetConversationStoreModule(false).getConversations(false) do
		if not SearchIntroducedConversationIdsModule.has(value.id) then
			local value1 = value
			
			if ConversationViewModelStoreModule then
				local Value: number = ConversationViewModelStoreModule.getUnixTime(value.id)(false)
				local UnixTimestampSecondsModule: number = GetUnixTimestampSecondsModule(value.lastUpdated)
				
				if Value and (not UnixTimestampSecondsModule or math.floor(UnixTimestampSecondsModule) < math.floor(Value)) then
					value1 = table.clone(value)
					value1.lastUpdated = DateTime.fromUnixTimestamp((math.floor(Value)))
				end
			end
			t[value.id] = value1
		end
	end
	return t
end

local function paginateAndRefreshConversations(NextCursor)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), snapshotInboxConversations (copy), AppChatNetworkingModule (copy), GetDeepValueModule (copy), ConversationChannelsModule (copy), HasConversationChangedModule (copy), GetShouldRefetchMessagesModule (copy), PaginateAndRefreshConversations (copy), PaginateForNewerMessagesModule (copy), paginateAndRefreshConversations (copy)
	return function(p1)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), snapshotInboxConversations (upval), AppChatNetworkingModule (upval), NextCursor (copy), GetDeepValueModule (upval), ConversationChannelsModule (upval), HasConversationChangedModule (upval), GetShouldRefetchMessagesModule (upval), PaginateAndRefreshConversations (upval), PaginateForNewerMessagesModule (upval), paginateAndRefreshConversations (upval)
		local v1 = nil
		local State = nil
		
		if FFlagAppChatUseSignalsForConversationsModule then
			v1 = snapshotInboxConversations()
		else
			State = p1:getState()
		end
		return p1:dispatch(AppChatNetworkingModule.rodux.GetUserConversations.API(NextCursor)):andThen(function(Result)
			-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), v1 (ref), GetDeepValueModule (upval), State (ref), ConversationChannelsModule (upval), HasConversationChangedModule (upval), GetShouldRefetchMessagesModule (upval), PaginateAndRefreshConversations (upval), p1 (copy), PaginateForNewerMessagesModule (upval), paginateAndRefreshConversations (upval)
			for _, conversation in Result.responseBody.conversations do
				local Existing = if FFlagAppChatUseSignalsForConversationsModule then if v1 == nil then nil else v1[tostring(conversation.id)] else GetDeepValueModule(State, `ChatAppReducer.Conversations.{tostring(conversation.id)}`)
				local FromChannelsApiResult = ConversationChannelsModule.fromChannelsApi(conversation)
				
				if not HasConversationChangedModule({ new = FromChannelsApiResult, existing = Existing }) then return end
				if GetShouldRefetchMessagesModule({ new = FromChannelsApiResult, existing = Existing }) then
					PaginateAndRefreshConversations:debug("Fetching missing messages for conversation: {}", FromChannelsApiResult.id)
					p1:dispatch(PaginateForNewerMessagesModule(FromChannelsApiResult))
				end
			end
			local NextCursor = Result.responseBody.next_cursor
			
			if not NextCursor or NextCursor == "" or typeof(NextCursor) ~= "string" then return end
			return p1:dispatch(paginateAndRefreshConversations(NextCursor))
		end):catch(function(Err)
			warn("Failure in paginateAndRefreshConversations: ", (tostring(Err)))
			
			return Err
		end)
	end
end

return function()
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), snapshotInboxConversations (copy), AppChatNetworkingModule (copy), GetDeepValueModule (copy), ConversationChannelsModule (copy), HasConversationChangedModule (copy), GetShouldRefetchMessagesModule (copy), PaginateAndRefreshConversations (copy), PaginateForNewerMessagesModule (copy), paginateAndRefreshConversations (copy)
	return function(p1)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), snapshotInboxConversations (upval), AppChatNetworkingModule (upval), GetDeepValueModule (upval), ConversationChannelsModule (upval), HasConversationChangedModule (upval), GetShouldRefetchMessagesModule (upval), PaginateAndRefreshConversations (upval), PaginateForNewerMessagesModule (upval), paginateAndRefreshConversations (upval)
		local v1 = nil
		
		return p1:dispatch(function(p2)
			-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), snapshotInboxConversations (upval), AppChatNetworkingModule (upval), v1 (copy), GetDeepValueModule (upval), ConversationChannelsModule (upval), HasConversationChangedModule (upval), GetShouldRefetchMessagesModule (upval), PaginateAndRefreshConversations (upval), PaginateForNewerMessagesModule (upval), paginateAndRefreshConversations (upval)
			local v2 = nil
			local State = nil
			
			if FFlagAppChatUseSignalsForConversationsModule then
				v2 = snapshotInboxConversations()
			else
				State = p2:getState()
			end
			return p2:dispatch(AppChatNetworkingModule.rodux.GetUserConversations.API(v1)):andThen(function(Result)
				-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), v2 (ref), GetDeepValueModule (upval), State (ref), ConversationChannelsModule (upval), HasConversationChangedModule (upval), GetShouldRefetchMessagesModule (upval), PaginateAndRefreshConversations (upval), p2 (copy), PaginateForNewerMessagesModule (upval), paginateAndRefreshConversations (upval)
				for _, conversation in Result.responseBody.conversations do
					local Existing = if FFlagAppChatUseSignalsForConversationsModule then if v2 == nil then nil else v2[tostring(conversation.id)] else GetDeepValueModule(State, `ChatAppReducer.Conversations.{tostring(conversation.id)}`)
					local FromChannelsApiResult = ConversationChannelsModule.fromChannelsApi(conversation)
					
					if not HasConversationChangedModule({ new = FromChannelsApiResult, existing = Existing }) then return end
					if GetShouldRefetchMessagesModule({ new = FromChannelsApiResult, existing = Existing }) then
						PaginateAndRefreshConversations:debug("Fetching missing messages for conversation: {}", FromChannelsApiResult.id)
						p2:dispatch(PaginateForNewerMessagesModule(FromChannelsApiResult))
					end
				end
				local NextCursor = Result.responseBody.next_cursor
				
				if not NextCursor or NextCursor == "" or typeof(NextCursor) ~= "string" then return end
				return p2:dispatch(paginateAndRefreshConversations(NextCursor))
			end):catch(function(Err)
				warn("Failure in paginateAndRefreshConversations: ", (tostring(Err)))
				
				return Err
			end)
		end)
	end
end