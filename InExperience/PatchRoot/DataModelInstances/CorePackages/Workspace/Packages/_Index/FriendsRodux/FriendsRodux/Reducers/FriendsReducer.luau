-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ByUserIdModule = require(script.Parent.Friends.byUserId)
local CountsByUserIdModule = require(script.Parent.Friends.countsByUserId)
local RequestsModule = require(script.Parent.Friends.requests)
local RecommendationsModule = require(script.Parent.Friends.recommendations)
local FollowingsModule = require(script.Parent.Friends.followings)
local FriendshipStatusModule = require(script.Parent.Friends.friendshipStatus)
local FriendsRankByUserIdModule = require(script.Parent.Friends.friendsRankByUserId)
local ContactNamesByUserIdModule = require(script.Parent.Friends.contactNamesByUserId)
local Config = {
	countsByUserId = {},
	byUserId = {},
	requests = { receivedCount = 0, newFriendRequestsCount = 0 },
	recommendations = {},
	followings = {},
	friendshipStatus = {},
	friendsRankByUserId = {},
	contactNamesByUserId = {}
}

return function(p1)
	-- upvalues: ByUserIdModule (copy), CountsByUserIdModule (copy), RequestsModule (copy), RecommendationsModule (copy), FollowingsModule (copy), FriendshipStatusModule (copy), FriendsRankByUserIdModule (copy), ContactNamesByUserIdModule (copy), Config (copy)
	local ByUserIdModuleResult = ByUserIdModule(p1)
	local CountsByUserIdModuleResult = CountsByUserIdModule(p1)
	local RequestsModuleResult = RequestsModule(p1)
	local RecommendationsModuleResult = RecommendationsModule(p1)
	local FollowingsModuleResult = FollowingsModule(p1)
	local FriendshipStatusModuleResult = FriendshipStatusModule(p1)
	local FriendsRankByUserIdModuleResult = FriendsRankByUserIdModule(p1)
	local ContactNamesByUserIdModuleResult = ContactNamesByUserIdModule(p1)
	
	return function(p2, p3)
		-- upvalues: Config (upval), ByUserIdModuleResult (copy), CountsByUserIdModuleResult (copy), RequestsModuleResult (copy), RecommendationsModuleResult (copy), FollowingsModuleResult (copy), FriendshipStatusModuleResult (copy), FriendsRankByUserIdModuleResult (copy), ContactNamesByUserIdModuleResult (copy)
		local p4 = p2 or Config
		
		return {
			byUserId = ByUserIdModuleResult(p4.byUserId, p3),
			countsByUserId = CountsByUserIdModuleResult(p4.countsByUserId, p3),
			requests = RequestsModuleResult(p4.requests, p3),
			recommendations = RecommendationsModuleResult(p4.recommendations, p3),
			followings = FollowingsModuleResult(p4.followings, p3),
			friendshipStatus = FriendshipStatusModuleResult(p4.friendshipStatus, p3),
			friendsRankByUserId = FriendsRankByUserIdModuleResult(p4.friendsRankByUserId, p3),
			contactNamesByUserId = ContactNamesByUserIdModuleResult(p4.contactNamesByUserId, p3)
		}
	end
end