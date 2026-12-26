-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local FFlagAppChatRefreshHistoryOnPush = require(Parent.SharedFlags).FFlagAppChatRefreshHistoryOnPush
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local IngestOlderMessagesModule = require(AppChat.Stores.Ingestion.ingestOlderMessages)

return function(p1)
	-- upvalues: GetConversationMessageListStoreModule (copy), PromiseModule (copy), AppChatNetworkingModule (copy), IngestOlderMessagesModule (copy), FFlagAppChatRefreshHistoryOnPush (copy)
	local ConversationMessageListStoreModule = GetConversationMessageListStoreModule(false)
	local Metadata = ConversationMessageListStoreModule.getMetadata(p1, false)
	
	if Metadata and (Metadata.isLoading or Metadata.fetchedOldest) then
		return PromiseModule.resolve({ response = nil, ingestedIds = {} })
	else
		local NextPageCursor = Metadata and Metadata.nextPageCursor or nil
		ConversationMessageListStoreModule.setLoading(p1, true)
		
		return AppChatNetworkingModule.http.GetConversationMessages(nil, p1, NextPageCursor):andThen(function(Result)
			-- upvalues: IngestOlderMessagesModule (upval), p1 (copy), FFlagAppChatRefreshHistoryOnPush (upval), ConversationMessageListStoreModule (copy), NextPageCursor (copy)
			local ResponseBody = Result and Result.responseBody
			local Messages = if ResponseBody then ResponseBody.messages or {} else {}
			local IngestOlderMessagesModuleResult = IngestOlderMessagesModule(p1, Messages, if ResponseBody then ResponseBody.next_cursor else nil)
			
			if FFlagAppChatRefreshHistoryOnPush then
				ConversationMessageListStoreModule.confirmHistoryPage(p1, NextPageCursor, IngestOlderMessagesModuleResult, Messages)
			end
			return {
				response = Result,
				ingestedIds = IngestOlderMessagesModuleResult
			}
		end):catch(function(Err)
			-- upvalues: ConversationMessageListStoreModule (copy), p1 (copy), PromiseModule (upval)
			ConversationMessageListStoreModule.setLoading(p1, false)
			
			return PromiseModule.reject(Err)
		end)
	end
end