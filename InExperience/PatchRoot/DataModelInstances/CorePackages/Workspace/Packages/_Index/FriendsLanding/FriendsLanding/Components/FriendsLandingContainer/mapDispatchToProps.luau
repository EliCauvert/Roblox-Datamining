-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FriendsNetworking = require(script:FindFirstAncestor("FriendsLanding").dependencies).FriendsNetworking

return function(Callback)
	-- upvalues: FriendsNetworking (copy)
	return {
		fetchFriends = function(p1)
			-- upvalues: Callback (copy), FriendsNetworking (upval)
			return Callback(FriendsNetworking.GetFriendsFromUserId.API(p1))
		end,
		getFriendRequestsCount = function()
			-- upvalues: Callback (copy), FriendsNetworking (upval)
			return Callback(FriendsNetworking.GetFriendRequestsCount.API())
		end,
		getInactiveFriends = function(p1)
			-- upvalues: Callback (copy), FriendsNetworking (upval)
			return Callback(FriendsNetworking.GetInactiveFriends.API(p1))
		end
	}
end