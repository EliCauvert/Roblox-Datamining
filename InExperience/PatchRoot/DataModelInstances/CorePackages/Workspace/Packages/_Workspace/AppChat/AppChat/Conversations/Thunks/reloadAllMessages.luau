local AppChat = script:FindFirstAncestor("AppChat")
local CryoModule = require(AppChat.Parent.Cryo)
local ReloadMessagesForConversationsModule = require(script.Parent.reloadMessagesForConversations)
local SearchIntroducedConversationIdsModule = require(AppChat.Stores.searchIntroducedConversationIds)
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetConversationStoreModule = if FFlagAppChatUseSignalsForConversationsModule then require(AppChat.Stores.GetConversationStore) else nil

return function()
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetConversationStoreModule (copy), SearchIntroducedConversationIdsModule (copy), ReloadMessagesForConversationsModule (copy), CryoModule (copy)
	return function(p1)
		-- upvalues: FFlagAppChatUseSignalsForConversationsModule (upval), GetConversationStoreModule (upval), SearchIntroducedConversationIdsModule (upval), ReloadMessagesForConversationsModule (upval), CryoModule (upval)
		if not FFlagAppChatUseSignalsForConversationsModule then
			return p1:dispatch(ReloadMessagesForConversationsModule(CryoModule.Dictionary.keys(p1:getState().ChatAppReducer.Conversations)))
		end
		local Ids = {}
		
		for _, value in GetConversationStoreModule(false).getConversations(false) do
			if not SearchIntroducedConversationIdsModule.has(value.id) then
				table.insert(Ids, value.id)
			end
		end
		return p1:dispatch(ReloadMessagesForConversationsModule(Ids))
	end
end