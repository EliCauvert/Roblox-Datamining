-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script.Parent.Parent.ActionCreator)("SetPlayerIsLocalPlayer", function(Player: Player, IsLocalPlayer)
	return {
		player = Player,
		userId = Player.UserId,
		isLocalPlayer = IsLocalPlayer
	}
end)