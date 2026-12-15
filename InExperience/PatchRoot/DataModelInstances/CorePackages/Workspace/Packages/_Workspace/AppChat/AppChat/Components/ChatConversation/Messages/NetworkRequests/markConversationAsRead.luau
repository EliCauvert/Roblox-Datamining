local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local GetDeepValueModule = require(AppChat.Utils.getDeepValue)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil
local LoggerModule = require(AppChat.Logger)

return function(p1)
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), GetDeepValueModule (copy), LoggerModule (copy), AppChatNetworkingModule (copy)
	return function(p2)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), p1 (copy), GetConversationStoreModule (upval), GetDeepValueModule (upval), LoggerModule (upval), AppChatNetworkingModule (upval)
		local Conversation = if FFlagAppChatUseSignalsForConversationsModule then if p1 == nil then nil else GetConversationStoreModule(false).getConversation(p1, false) else GetDeepValueModule(p2:getState(), string.format("ChatAppReducer.Conversations.%s", p1 or ""))
		
		if Conversation and Conversation.hasUnreadMessages then
			LoggerModule:info("Marking conversation {} as read", p1)
			p2:dispatch(AppChatNetworkingModule.rodux.MarkConversation.API(p1)):catch(function(Err)
				-- upvalues: LoggerModule (upval)
				LoggerModule:error(`AppChatNetworking failure in markConversationAsRead, Status: {tostring(Err)}`)
			end)
		end
	end
end