-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FriendsUrlModule = require(script.Parent.Parent.FRIENDS_URL)
local _ = require(script.Parent.Parent.networkingFriendsTypes)

return function(p1)
	-- upvalues: FriendsUrlModule (copy)
	return p1.roduxNetworking.POST({ Name = "ValidateFriendRequestNickname" }, function(Callback, p2)
		-- upvalues: FriendsUrlModule (upval)
		return Callback(FriendsUrlModule, { currentUserId = p2.currentUserId }):path("v1"):path("my"):path("friends"):path("validate-nickname"):body({ senderNickname = p2.senderNickname })
	end)
end