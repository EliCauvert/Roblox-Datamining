-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local GetConversationStoreModule = require(AppChat.Stores.GetConversationStore)
local GetResponseBodyModule = require(AppChat.Stores.Ingestion.getResponseBody)
local IngestConversationListPageModule = require(AppChat.Stores.Ingestion.ingestConversationListPage)

return function(p1)
	-- upvalues: AppChatNetworkingModule (copy), GetConversationStoreModule (copy), GetResponseBodyModule (copy), IngestConversationListPageModule (copy)
	return AppChatNetworkingModule.http.GetConversations(nil, p1):andThen(function(Result)
		-- upvalues: GetConversationStoreModule (upval), GetResponseBodyModule (upval), IngestConversationListPageModule (upval)
		local ConversationStoreModule = GetConversationStoreModule(false)
		IngestConversationListPageModule.ingestConversationResponses(ConversationStoreModule, (GetResponseBodyModule(Result)))
		
		return Result
	end)
end