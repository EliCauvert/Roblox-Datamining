-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(script:FindFirstAncestor("ExpChat").Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		bubbleChatSettings = p1.bubbleChatSettings or {},
		chatWindowSettings = p1.chatWindowSettings or {},
		chatInputBarSettings = p1.chatInputBarSettings or {},
		channelTabsSettings = p1.channelTabsSettings or {}
	}
end)