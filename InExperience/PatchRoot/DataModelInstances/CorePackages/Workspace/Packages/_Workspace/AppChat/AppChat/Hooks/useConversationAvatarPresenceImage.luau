-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local UseGetPresenceByUserIdFunction = require(AppChat.Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local UserPresenceUtilsModule = require(AppChat.Users.userPresenceUtils)

return function(p1)
	-- upvalues: UseGetPresenceByUserIdFunction (copy), UserPresenceUtilsModule (copy)
	return UserPresenceUtilsModule.getUserDisplayPresence((UseGetPresenceByUserIdFunction(p1))).image
end