local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local FFlagFriendsStoresRealtimeListener = require(Parent.SharedFlags).FFlagFriendsStoresRealtimeListener
local GetResult = require(Parent.DataHydration).Friends.FriendsStore.get()

return function(p1)
	-- upvalues: FFlagFriendsStoresRealtimeListener (copy), GetResult (copy)
	if p1.friendshipUpdate.removedUserId then
		if not FFlagFriendsStoresRealtimeListener then
			GetResult.UpdateIsFriendsWith(p1.friendshipUpdate.removedUserId, false)
			GetResult.UpdateFriendshipStatus(p1.friendshipUpdate.removedUserId, Enum.FriendStatus.NotFriend)
			
			return
		end
	elseif p1.friendshipUpdate.addedUserId then
		GetResult.RefetchOnlineFriends()
		
		if not FFlagFriendsStoresRealtimeListener then
			GetResult.UpdateIsFriendsWith(p1.friendshipUpdate.addedUserId, true)
			GetResult.UpdateFriendshipStatus(p1.friendshipUpdate.addedUserId, Enum.FriendStatus.Friend)
		end
	end
end