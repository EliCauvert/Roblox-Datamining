-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local IngestNewerMessagesModule = require(AppChat.Stores.Ingestion.ingestNewerMessages)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)

return function(p1)
	-- upvalues: AppChatNetworkingModule (copy), IngestNewerMessagesModule (copy), FFlagAppChatRefreshHistoryOnPush (copy), GetConversationMessageListStoreModule (copy)
	return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, nil):andThen(function(Result)
		-- upvalues: IngestNewerMessagesModule (upval), p1 (copy), FFlagAppChatRefreshHistoryOnPush (upval), GetConversationMessageListStoreModule (upval)
		local ResponseBody = Result and Result.responseBody
		local Messages = if ResponseBody then ResponseBody.messages or {} else {}
		local IngestNewerMessagesModuleResult = IngestNewerMessagesModule(p1, Messages)
		
		if FFlagAppChatRefreshHistoryOnPush then
			GetConversationMessageListStoreModule(false).confirmHistoryPage(p1, nil, IngestNewerMessagesModuleResult, Messages)
		end
		return {
			response = Result,
			ingestedIds = IngestNewerMessagesModuleResult
		}
	end)
end