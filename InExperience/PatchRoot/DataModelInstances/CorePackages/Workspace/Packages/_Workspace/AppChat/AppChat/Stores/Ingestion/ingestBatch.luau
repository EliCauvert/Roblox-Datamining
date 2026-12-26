-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local _ = require(AppChat.MessageData.Types)
local GetConversationMessageStoreModule = require(AppChat.Stores.GetConversationMessageStore)
local GetConversationMessageListStoreModule = require(AppChat.Stores.GetConversationMessageListStore)
local IngestOperationModule = require(script.Parent.IngestOperation)

return function(p1, List, Append, p2)
	-- upvalues: GetConversationMessageStoreModule (copy), GetConversationMessageListStoreModule (copy), IngestOperationModule (copy)
	local ConversationMessageStoreModule = GetConversationMessageStoreModule(false)
	local ConversationMessageListStoreModule = GetConversationMessageListStoreModule(false)
	local T = {}
	local Ids = {}
	
	for _, Value in List do
		if Value and Value.id then
			T[Value.id] = Value
			table.insert(Ids, Value.id)
		end
	end
	if next(T) ~= nil then
		ConversationMessageStoreModule.upsertMessages(T)
	end
	if Append == IngestOperationModule.AppendAndAdvanceCursor then
		ConversationMessageListStoreModule.receivePage(p1, Ids, p2)
		
		return Ids
	end
	if Append ~= IngestOperationModule.Append then
		if #Ids > 0 then
			ConversationMessageListStoreModule.prependMessages(p1, Ids)
		end
	elseif #Ids > 0 then
		ConversationMessageListStoreModule.appendMessages(p1, Ids)
		
		return Ids
	end
	return Ids
end