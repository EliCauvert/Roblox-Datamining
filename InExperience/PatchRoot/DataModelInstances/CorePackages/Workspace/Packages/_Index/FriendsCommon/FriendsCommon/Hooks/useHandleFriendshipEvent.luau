-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FriendsCommon = script:FindFirstAncestor("FriendsCommon")
local Parent = FriendsCommon.Parent
local ReactModule = require(Parent.React)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local HandleFriendshipEventModule = require(FriendsCommon.EventHandlers.handleFriendshipEvent)

return function()
	-- upvalues: UseLocalUserIdFunction (copy), ReactModule (copy), HandleFriendshipEventModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	
	return (ReactModule.useCallback(function(FriendshipUpdate)
		-- upvalues: HandleFriendshipEventModule (upval), UseLocalUserIdResult (copy)
		HandleFriendshipEventModule({
			localUserId = UseLocalUserIdResult,
			friendshipUpdate = FriendshipUpdate
		})
	end, {}))
end