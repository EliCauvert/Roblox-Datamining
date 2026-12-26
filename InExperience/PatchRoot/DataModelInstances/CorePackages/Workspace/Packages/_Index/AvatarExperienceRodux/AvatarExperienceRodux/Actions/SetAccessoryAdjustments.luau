-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script:FindFirstAncestor("AvatarExperienceRodux").Parent.Rodux).makeActionCreator(script.Name, function(Position, Rotation, Scale, ItemId)
	return {
		position = Position,
		rotation = Rotation,
		scale = Scale,
		itemId = ItemId
	}
end)