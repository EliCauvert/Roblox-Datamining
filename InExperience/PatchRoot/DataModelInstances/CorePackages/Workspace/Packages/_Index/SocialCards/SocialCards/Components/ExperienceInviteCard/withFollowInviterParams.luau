-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.InviteTypes)

return function(p1, FollowUserId, FollowUserId1)
	return if FollowUserId1 == nil or FollowUserId == FollowUserId1 then p1 else {
		placeId = p1.placeId,
		launchData = p1.launchData,
		followUserId = FollowUserId,
		referredByPlayerId = FollowUserId
	}
end