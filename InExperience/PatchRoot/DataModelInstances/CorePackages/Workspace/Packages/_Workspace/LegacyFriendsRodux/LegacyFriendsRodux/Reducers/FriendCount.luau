-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SetFriendCount = require(script:FindFirstAncestor("LegacyFriendsRodux").Actions).SetFriendCount

return function(p1, p2)
	-- upvalues: SetFriendCount (copy)
	return if p2.type == SetFriendCount.name then p2.count else p1 or 0
end