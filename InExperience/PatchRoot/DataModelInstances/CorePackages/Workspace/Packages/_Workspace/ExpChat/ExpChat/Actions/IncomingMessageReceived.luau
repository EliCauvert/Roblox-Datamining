-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("ExpChat").Parent.Rodux).makeActionCreator(script.Name, function(TextChatMessage, IsSenderLocalPlayer, ChannelNameOverride, IsUniverseChat)
	return {
		textChatMessage = TextChatMessage,
		isSenderLocalPlayer = IsSenderLocalPlayer,
		channelNameOverride = ChannelNameOverride,
		isUniverseChat = IsUniverseChat
	}
end)