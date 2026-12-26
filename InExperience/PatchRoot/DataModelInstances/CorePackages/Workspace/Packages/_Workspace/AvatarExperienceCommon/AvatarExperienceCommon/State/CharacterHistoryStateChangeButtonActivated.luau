-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		type = script.Name,
		isUndo = p1.isUndo,
		equipped = p1.equipped,
		tryOn = p1.tryOn
	}
end)