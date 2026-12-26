-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsUrlModule = require(script.Parent.Parent.FRIENDS_URL)
local _ = require(script.Parent.Parent.networkingFriendsTypes)

return function(p1)
	-- upvalues: FriendsUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "SearchFriendsByQuery" }, function(Callback, p2, p3)
		-- upvalues: FriendsUrlModule (upval)
		return Callback(FriendsUrlModule):path("v1"):path("users"):id(p2):path("friends"):path("search"):queryArgs({
			query = if p3 then p3.query else nil,
			userSort = if p3 then p3.userSort else nil,
			cursor = if p3 then p3.cursor else nil,
			limit = if p3 then p3.limit else nil
		})
	end)
end