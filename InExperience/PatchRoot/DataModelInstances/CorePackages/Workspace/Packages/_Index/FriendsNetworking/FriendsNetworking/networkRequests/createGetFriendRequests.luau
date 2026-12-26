-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("FriendsNetworking").Parent
local FriendsUrlModule = require(script.Parent.Parent.FRIENDS_URL)
local _ = require(script.Parent.Parent.networkingFriendsTypes)
local FFlagAddFriendsSessionId = require(Parent.SharedFlags).FFlagAddFriendsSessionId

return function(p1)
	-- upvalues: FriendsUrlModule (copy), FFlagAddFriendsSessionId (copy)
	return p1.roduxNetworking.GET("GetFriendRequests", function(Callback, p2)
		-- upvalues: FriendsUrlModule (upval), FFlagAddFriendsSessionId (upval)
		return Callback(FriendsUrlModule, { currentUserId = p2.currentUserId }):path("v1"):path("my"):path("friends"):path("requests"):queryArgs({
			uprankUnseen = true,
			fetchMutualFriends = p2.fetchMutualFriends,
			sortOrder = p2.sortOrder,
			limit = p2.limit,
			cursor = p2.cursor,
			sessionId = if FFlagAddFriendsSessionId then p2.sessionId else nil
		})
	end)
end