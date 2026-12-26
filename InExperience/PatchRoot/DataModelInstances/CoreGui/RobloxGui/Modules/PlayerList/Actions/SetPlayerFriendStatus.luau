-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return require(script.Parent.Parent.ActionCreator)("SetPlayerFriendStatus", function(Player: Player, FriendStatus)
	return {
		player = Player,
		userId = Player.UserId,
		friendStatus = FriendStatus
	}
end)