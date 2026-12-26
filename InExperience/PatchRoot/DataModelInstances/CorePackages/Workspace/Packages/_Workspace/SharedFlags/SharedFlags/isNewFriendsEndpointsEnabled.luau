-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("SharedFlags").Parent
local Players = game:GetService("Players")
local ThrottleUserIdFunction = require(Parent.AppCommonLib).ThrottleUserId

return function()
	-- upvalues: ThrottleUserIdFunction (copy), Players (copy)
	return ThrottleUserIdFunction(game:DefineFastInt("LuaChatUseNewFriendsEndpointsV2", 0), Players.LocalPlayer.UserId)
end