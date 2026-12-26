-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FriendsUrlModule = require(script.Parent.Parent.FRIENDS_URL)
local _ = require(script.Parent.Parent.networkingFriendsTypes)

return function(p1)
	-- upvalues: FriendsUrlModule (copy)
	return p1.roduxNetworking.GET({ Name = "GetFriendsFromUserId" }, function(Callback, p2, p3)
		-- upvalues: FriendsUrlModule (upval)
		return Callback(FriendsUrlModule):path("v1"):path("users"):id(p2):path("friends"):queryArgs({ userSort = p3 and p3.userSort or nil })
	end)
end