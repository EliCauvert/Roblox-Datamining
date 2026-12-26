-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("ExpChatShared").Parent.Rodux).makeActionCreator(script.Name, function(p1, Username, DisplayName, HasVerifiedBadge)
	return {
		userId = tostring(p1),
		username = Username,
		displayName = DisplayName,
		hasVerifiedBadge = HasVerifiedBadge
	}
end)