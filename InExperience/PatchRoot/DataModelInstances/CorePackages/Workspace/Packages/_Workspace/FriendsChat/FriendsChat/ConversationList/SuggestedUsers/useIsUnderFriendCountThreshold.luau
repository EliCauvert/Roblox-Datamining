-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local FriendsHydrationReactModule = require(FriendsChat.Parent.FriendsHydrationReact)
local GetLocalUserIdModule = require(FriendsChat.Utils.getLocalUserId)
local FIntFriendsChatSuggestedUsersFriendCountThresholdModule = require(FriendsChat.Flags.FIntFriendsChatSuggestedUsersFriendCountThreshold)
local UseGetFriendsCountByUserIdFunction = FriendsHydrationReactModule.useGetFriendsCountByUserId

return function(): boolean
	-- upvalues: GetLocalUserIdModule (copy), UseGetFriendsCountByUserIdFunction (copy), FIntFriendsChatSuggestedUsersFriendCountThresholdModule (copy)
	local LocalUserIdModule = GetLocalUserIdModule()
	local UseGetFriendsCountByUserIdResult = UseGetFriendsCountByUserIdFunction(if LocalUserIdModule then tostring(LocalUserIdModule) else nil)
	
	return UseGetFriendsCountByUserIdResult ~= nil and UseGetFriendsCountByUserIdResult < FIntFriendsChatSuggestedUsersFriendCountThresholdModule
end