-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local IngestMessagePageModule = require(AppChat.Stores.Ingestion.ingestMessagePage)
local GetConversationMessageListStoreModule = if FFlagAppChatRefreshHistoryOnPush then require(AppChat.Stores.GetConversationMessageListStore) else nil

return function(p1, p2)
	-- upvalues: AppChatNetworkingModule (copy), IngestMessagePageModule (copy), FFlagAppChatRefreshHistoryOnPush (copy), GetConversationMessageListStoreModule (copy)
	return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, p2):andThen(function(Result)
		-- upvalues: IngestMessagePageModule (upval), p1 (copy), FFlagAppChatRefreshHistoryOnPush (upval), GetConversationMessageListStoreModule (upval), p2 (copy)
		local ResponseBody = Result and Result.responseBody
		local Messages = if ResponseBody then ResponseBody.messages or {} else {}
		local IngestMessagePageModuleResult = IngestMessagePageModule(p1, Messages)
		
		if FFlagAppChatRefreshHistoryOnPush then
			GetConversationMessageListStoreModule(false).confirmHistoryPage(p1, p2, IngestMessagePageModuleResult, Messages)
		end
		return {
			response = Result,
			ingestedIds = IngestMessagePageModuleResult
		}
	end)
end