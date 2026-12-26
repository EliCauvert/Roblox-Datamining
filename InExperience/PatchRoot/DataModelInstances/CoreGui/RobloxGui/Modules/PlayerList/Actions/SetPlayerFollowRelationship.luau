-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script.Parent.Parent.ActionCreator)("SetPlayerFollowRelationship", function(Player: Player, IsFollower, IsFollowing)
	return {
		player = Player,
		userId = Player.UserId,
		isFollower = IsFollower,
		isFollowing = IsFollowing
	}
end)