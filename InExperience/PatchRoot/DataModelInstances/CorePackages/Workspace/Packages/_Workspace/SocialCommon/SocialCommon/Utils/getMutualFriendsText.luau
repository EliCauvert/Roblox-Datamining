-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1)
	return if p1.mutualFriendsCount == 0 then "" elseif p1.mutualFriendsCount == 1 then p1.localized.singularMutualConnection else p1.localized.mutualConnections
end