-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.AppChatNetworking)
local CryoModule = require(Parent.Cryo)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ConversationChannelsModule = require(AppChat.Models.ConversationChannels)
local _ = require(AppChat.Stores.GetConversationStore)
local GetResponseBodyModule = require(script.Parent.getResponseBody)
local BuildValidMessagesModule = require(script.Parent.buildValidMessages)
local IngestBatchModule = require(script.Parent.ingestBatch)
local IngestOperationModule = require(script.Parent.IngestOperation)
local FFlagAppChatIngestConversationMessagesModule = require(AppChat.Flags.FFlagAppChatIngestConversationMessages)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatAnyServerSideConversationSearchModule = require(AppChat.Flags.FFlagAppChatAnyServerSideConversationSearch)

local function isInitialCursor(Cursor): boolean --[[ Line: 25 | Recovered 3 calls inlined by the compiler ]]
	return Cursor == nil or Cursor == ""
end

local function upsertConversationResponse(p1, p2)
	-- upvalues: ConversationChannelsModule (copy), FFlagAppChatAnyServerSideConversationSearchModule (copy), SignalsExperimentalModule (copy), SearchIntroducedConversationIdsModule (copy), FFlagAppChatIngestConversationMessagesModule (copy), BuildValidMessagesModule (copy), IngestBatchModule (copy), IngestOperationModule (copy)
	if p2 == nil or p2.status == "failed" then return end
	if p2.source == ConversationChannelsModule.Source.Channels and p2.type == ConversationChannelsModule.Type.OneToOne and p2.participant_user_ids ~= nil then
		p1.removeConversation(ConversationChannelsModule.getFriendConversationId(p2.participant_user_ids))
	end
	local FromChannelsApiResult = ConversationChannelsModule.fromChannelsApi(p2)
	
	if FFlagAppChatAnyServerSideConversationSearchModule then
		SignalsExperimentalModule.batch(function()
			-- upvalues: p1 (copy), FromChannelsApiResult (copy), SearchIntroducedConversationIdsModule (upval)
			p1.upsertConversation(FromChannelsApiResult)
			SearchIntroducedConversationIdsModule.remove(FromChannelsApiResult.id)
		end)
	else
		p1.upsertConversation(FromChannelsApiResult)
	end
	if FFlagAppChatIngestConversationMessagesModule then
		local ValidMessagesModule = BuildValidMessagesModule(FromChannelsApiResult.id, p2.messages or {})
		
		if #ValidMessagesModule > 0 then
			IngestBatchModule(FromChannelsApiResult.id, ValidMessagesModule, IngestOperationModule.Prepend)
		end
	end
end

return {
	beginFetch = function(p1, p2)
		-- upvalues: CryoModule (copy), isInitialCursor (copy)
		p1.setListStatus({
			isFetchingConversations = true,
			isFetchingNextPage = not isInitialCursor(p2),
			error = CryoModule.None
		})
	end,
	ingestSuccess = function(p1, Cursor, p2)
		-- upvalues: GetResponseBodyModule (copy), upsertConversationResponse (copy), CryoModule (copy), isInitialCursor (copy)
		local ResponseBodyModule = GetResponseBodyModule(p2)
		local NextCursor = if ResponseBodyModule == nil then nil else ResponseBodyModule.next_cursor
		local CountConversations: number = if ResponseBodyModule == nil or ResponseBodyModule.conversations == nil then 0 else #ResponseBodyModule.conversations
		local IsInitialCursor: boolean = isInitialCursor(NextCursor)
		local ListStatus = p1.getListStatus(false)
		
		if ResponseBodyModule ~= nil and ResponseBodyModule.conversations ~= nil then
			for _, Conversation in ResponseBodyModule.conversations do
				upsertConversationResponse(p1, Conversation)
			end
		end
		local Data = {
			isFetchingConversations = false,
			isFetchingNextPage = false,
			hasFetchedInitialPage = if IsInitialCursor then true else ListStatus.hasFetchedInitialPage,
			oldestConversationIsFetched = IsInitialCursor,
			isExhausted = IsInitialCursor,
			nextCursor = if IsInitialCursor then CryoModule.None else NextCursor,
			error = CryoModule.None
		}
		local IsInitialCursor1: boolean = isInitialCursor(Cursor)
		p1.setListStatus(Data)
		
		return {
			cursor = Cursor,
			nextCursor = NextCursor,
			conversationCount = CountConversations,
			responseBody = ResponseBodyModule
		}
	end,
	ingestFailure = function(p3, p4)
		p3.setListStatus({
			isFetchingConversations = false,
			isFetchingNextPage = false,
			error = p4
		})
	end,
	ingestConversationResponses = function(p3, p4)
		-- upvalues: upsertConversationResponse (copy)
		if p4 == nil or p4.conversations == nil then return end
		for _, Conversation in p4.conversations do
			upsertConversationResponse(p3, Conversation)
		end
	end,
	ingestConversationDetails = upsertConversationResponse
}