-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Players = game:GetService("Players")
local NetworkingFriendsModule = require(script:FindFirstAncestor("AppChat").Http.NetworkingFriends)

return function()
	-- upvalues: Players (copy), NetworkingFriendsModule (copy)
	return function(p1)
		-- upvalues: Players (upval), NetworkingFriendsModule (upval)
		if not Players.LocalPlayer then return end
		return p1:dispatch(NetworkingFriendsModule.GetFriendsCountFromUserId.API(Players.LocalPlayer.UserId))
	end
end