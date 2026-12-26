-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(script:FindFirstAncestor("ExpChatShared").Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		team = p1.team,
		isChatCoreGuiEnabled = p1.isChatCoreGuiEnabled == nil or p1.isChatCoreGuiEnabled,
		isTouchEnabled = p1.isTouchEnabled,
		isGamepadEnabled = p1.isGamepadEnabled
	}
end)