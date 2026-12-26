-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script.Parent.Parent.ActionCreator)("SetPlayerIsCreator", function(Player: Player, IsCreator)
	return {
		player = Player,
		userId = Player.UserId,
		isCreator = IsCreator
	}
end)