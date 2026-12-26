-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(script:FindFirstAncestor("AppChat").Parent.Rodux).makeActionCreator(script.Name, function(ConversationId, Messages, ShouldMarkConversationUnread, ExclusiveStartMessageId)
	return {
		conversationId = ConversationId,
		messages = Messages,
		shouldMarkConversationUnread = ShouldMarkConversationUnread,
		exclusiveStartMessageId = ExclusiveStartMessageId
	}
end)