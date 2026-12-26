-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local FriendsRequestsModule = require(Parent.DataHydration.FriendsRequests)
local FFlagAddFriendsPageKeepAcceptedRequest = require(Parent.SharedFlags).FFlagAddFriendsPageKeepAcceptedRequest

return function(p1)
	-- upvalues: FFlagAddFriendsPageKeepAcceptedRequest (copy), FriendsRequestsModule (copy)
	if not FFlagAddFriendsPageKeepAcceptedRequest then
		FriendsRequestsModule.FriendsRequestsStore.get().removeFriendRequestByUserId(p1)
	end
end