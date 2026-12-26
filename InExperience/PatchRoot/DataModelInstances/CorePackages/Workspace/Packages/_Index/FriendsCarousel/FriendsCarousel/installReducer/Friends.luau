-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local DependenciesModule = require(script:FindFirstAncestor("FriendsCarousel").dependencies)
local RoduxFriends = DependenciesModule.RoduxFriends

return DependenciesModule.convertActions(RoduxFriends.installReducer(), DependenciesModule.friendsActionAdaptor(RoduxFriends), {
	countsByUserId = {},
	byUserId = {},
	requests = { receivedCount = 0, newFriendRequestsCount = 0 },
	recommendations = {},
	friendshipStatus = {},
	friendsRankByUserId = {}
})