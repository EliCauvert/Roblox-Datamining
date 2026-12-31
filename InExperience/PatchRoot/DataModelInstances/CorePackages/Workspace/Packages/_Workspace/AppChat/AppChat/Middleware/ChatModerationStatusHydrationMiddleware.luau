local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local ClearUserSpecificData = require(Parent.UserLib).Actions.ClearUserSpecificData
local RemovedConversationModule = require(AppChat.Conversations.Actions.RemovedConversation)
local GetChatModerationStatusDataHydrationModule = require(AppChat.Stores.GetChatModerationStatusDataHydration)

return function(Callback, _)
	-- upvalues: AppChatNetworkingModule (copy), GetChatModerationStatusDataHydrationModule (copy), RemovedConversationModule (copy), ClearUserSpecificData (copy)
	return function(p1)
		-- upvalues: Callback (copy), AppChatNetworkingModule (upval), GetChatModerationStatusDataHydrationModule (upval), RemovedConversationModule (upval), ClearUserSpecificData (upval)
		local CallbackResult = Callback(p1)
		
		if p1.type == AppChatNetworkingModule.rodux.GetChatModerationStatuses.Succeeded.name then
			GetChatModerationStatusDataHydrationModule(false).ingestResponse(p1.responseBody, {
				includeUser = true,
				conversationIds = if p1.postBody then p1.postBody.ids or {} else {}
			})
			
			return CallbackResult
		end
		if p1.type == RemovedConversationModule.name and p1.conversationId then
			GetChatModerationStatusDataHydrationModule(false).setConversationStatusNone(p1.conversationId)
			
			return CallbackResult
		end
		if p1.type == ClearUserSpecificData.name then
			GetChatModerationStatusDataHydrationModule(false).clear()
		end
		return CallbackResult
	end
end