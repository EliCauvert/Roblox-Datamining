-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local GetFFlagIsSquadEnabledFunction = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FIntAppChatReactionsRefetchDebounceMsModule = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local NewResult = require(AppChat.Logger):new(script.Name)
local GetResponseBodyModule = require(AppChat.Stores.Ingestion.getResponseBody)
local IngestConversationListPageModule = require(AppChat.Stores.Ingestion.ingestConversationListPage)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local GetUnixTimestampMillisModule = require(AppChat.Utils.getUnixTimestampMillis)
local T = {}

return function(Key)
	-- upvalues: T (copy), PromiseModule (copy), FIntAppChatReactionsRefetchDebounceMsModule (copy), GetConversationStoreModule (copy), GetFFlagIsSquadEnabledFunction (copy), AppChatNetworkingModule (copy), GetResponseBodyModule (copy), GetUnixTimestampMillisModule (copy), SearchIntroducedConversationIdsModule (copy), IngestConversationListPageModule (copy), NewResult (copy)
	local Entry = T[Key]
	
	if Entry == nil then
		local v1 = PromiseModule.new(function(p1)
			-- upvalues: FIntAppChatReactionsRefetchDebounceMsModule (upval)
			task.delay(FIntAppChatReactionsRefetchDebounceMsModule / 1000, p1)
		end):andThen(function()
			-- upvalues: T (upval), Key (copy), GetConversationStoreModule (upval), GetFFlagIsSquadEnabledFunction (upval), AppChatNetworkingModule (upval), GetResponseBodyModule (upval), GetUnixTimestampMillisModule (upval), SearchIntroducedConversationIdsModule (upval), IngestConversationListPageModule (upval)
			T[Key] = nil
			
			if GetConversationStoreModule(false).getConversation(Key, false) == nil then
				return nil
			else
				return AppChatNetworkingModule.http.GetConversations(nil, Key, { check_for_group_up = GetFFlagIsSquadEnabledFunction() }):andThen(function(Result)
					-- upvalues: GetConversationStoreModule (upval), Key (upval), GetResponseBodyModule (upval), GetUnixTimestampMillisModule (upval), SearchIntroducedConversationIdsModule (upval), IngestConversationListPageModule (upval)
					local ConversationStoreModule = GetConversationStoreModule(false)
					local Conversation = ConversationStoreModule.getConversation(Key, false)
					
					if Conversation == nil then return end
					local ResponseBodyModule = GetResponseBodyModule(Result)
					local Conversation1 = if ResponseBodyModule == nil or ResponseBodyModule.conversations == nil then nil else ResponseBodyModule.conversations[1]
					local UnixTimestampMillisModule = GetUnixTimestampMillisModule(if Conversation1 == nil then nil else Conversation1.updated_at) or 0
					local UnixTimestampMillisModule1 = GetUnixTimestampMillisModule(Conversation.lastUpdated) or 0
					
					if not (SearchIntroducedConversationIdsModule.has(Key) and UnixTimestampMillisModule <= UnixTimestampMillisModule1) then
						IngestConversationListPageModule.ingestConversationResponses(ConversationStoreModule, ResponseBodyModule)
					end
				end)
			end
		end):catch(function(Err)
			-- upvalues: NewResult (upval), Key (copy)
			NewResult:warning("Failed to fetch conversation details for conversationId: {}, error: {}", Key, (tostring(Err)))
		end)
		T[Key] = v1
		
		return v1
	else
		return Entry
	end
end