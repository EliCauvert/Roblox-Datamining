-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("LegacyFriendsRodux").Parent
local Players = game:GetService("Players")
local Url = require(Parent.Http).Url
local IsNewFriendsEndpointsEnabledFunction = require(Parent.SharedFlags).isNewFriendsEndpointsEnabled

return function(Callback)
	-- upvalues: Url (copy), Players (copy), IsNewFriendsEndpointsEnabledFunction (copy)
	local Formatted = string.format("%s/user/get-friendship-count?%s", Url.API_URL, (tostring(Players.LocalPlayer.UserId)))
	
	if IsNewFriendsEndpointsEnabledFunction() then
		Formatted = string.format("%s/my/friends/count", Url.FRIEND_URL)
	end
	return Callback(Formatted, "GET")
end