-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("AppChat").Parent.Rodux).makeActionCreator(script.Name, function(ConversationId, Participants, Title, LastUpdated)
	return {
		conversationId = ConversationId,
		participants = Participants,
		title = Title,
		lastUpdated = LastUpdated
	}
end)