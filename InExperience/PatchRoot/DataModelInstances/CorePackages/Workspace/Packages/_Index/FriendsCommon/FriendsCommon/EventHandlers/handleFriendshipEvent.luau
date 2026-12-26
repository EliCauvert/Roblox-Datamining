-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local FFlagFriendsStoresRealtimeListener = require(Parent.SharedFlags).FFlagFriendsStoresRealtimeListener
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()

return function(p1)
	-- upvalues: FFlagFriendsStoresRealtimeListener (copy), GetResult (copy)
	if p1.friendshipUpdate.removedUserId then
		if not FFlagFriendsStoresRealtimeListener then
			GetResult.UpdateIsFriendsWith(p1.friendshipUpdate.removedUserId, false)
			GetResult.UpdateFriendshipStatus(p1.friendshipUpdate.removedUserId, Enum.FriendStatus.NotFriend)
		end
	elseif p1.friendshipUpdate.addedUserId then
		GetResult.RefetchOnlineFriends()
		
		if not FFlagFriendsStoresRealtimeListener then
			GetResult.UpdateIsFriendsWith(p1.friendshipUpdate.addedUserId, true)
			GetResult.UpdateFriendshipStatus(p1.friendshipUpdate.addedUserId, Enum.FriendStatus.Friend)
		end
	end
end