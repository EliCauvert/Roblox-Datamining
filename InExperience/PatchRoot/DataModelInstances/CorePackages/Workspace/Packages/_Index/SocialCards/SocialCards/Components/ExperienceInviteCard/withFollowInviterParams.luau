local _ = require(script.Parent.InviteTypes)

return function(p1, FollowUserId, FollowUserId1)
	return if FollowUserId1 == nil or FollowUserId == FollowUserId1 then p1 else {
		placeId = p1.placeId,
		launchData = p1.launchData,
		followUserId = FollowUserId,
		referredByPlayerId = FollowUserId
	}
end