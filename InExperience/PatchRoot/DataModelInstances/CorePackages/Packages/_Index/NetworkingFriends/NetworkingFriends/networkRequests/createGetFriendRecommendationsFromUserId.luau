-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FriendsUrlModule = require(script.Parent.Parent.FRIENDS_URL)
local _ = require(script.Parent.Parent.networkingFriendsTypes)

return function(p1)
	-- upvalues: FriendsUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetFriendRecommendationsFromUserId" }, function(Callback, p2)
		-- upvalues: FriendsUrlModule (upval)
		return Callback(FriendsUrlModule):path("v1"):path("users"):id(p2.targetUserId):path("friends"):path("recommendations"):queryArgs({ source = p2.source })
	end)
end