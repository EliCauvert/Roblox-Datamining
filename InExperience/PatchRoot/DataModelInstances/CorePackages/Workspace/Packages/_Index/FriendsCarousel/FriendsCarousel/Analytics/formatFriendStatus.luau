-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local FriendStatuses = require(Parent.dependencies).SocialLuaAnalytics.Analytics.Enums.FriendStatuses
local _ = require(Parent.Common.LocalTypes)

return function(p1)
	-- upvalues: FriendStatuses (copy)
	return if p1.isFriendWithUser then FriendStatuses.Friends elseif p1.hasPendingFriendRequest then FriendStatuses.RequestSent elseif p1.hasIncomingFriendRequest then FriendStatuses.RequestReceived else FriendStatuses.NotFriends
end