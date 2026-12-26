-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ByUserIdModule = require(script.Parent.Friends.byUserId)
local CountsByUserIdModule = require(script.Parent.Friends.countsByUserId)
local RequestsModule = require(script.Parent.Friends.requests)
local RecommendationsModule = require(script.Parent.Friends.recommendations)
local FriendshipStatusModule = require(script.Parent.Friends.friendshipStatus)
local FriendsRankByUserIdModule = require(script.Parent.Friends.friendsRankByUserId)
local ContactNamesByUserIdModule = require(script.Parent.Friends.contactNamesByUserId)
local Config = {
	countsByUserId = {},
	byUserId = {},
	requests = { receivedCount = 0 },
	recommendations = {},
	friendshipStatus = {},
	friendsRankByUserId = {},
	contactNamesByUserId = {}
}

return function(p1)
	-- upvalues: Config (copy), ByUserIdModule (copy), CountsByUserIdModule (copy), RequestsModule (copy), RecommendationsModule (copy), FriendshipStatusModule (copy), FriendsRankByUserIdModule (copy), ContactNamesByUserIdModule (copy)
	return function(p2, p3)
		-- upvalues: Config (upval), ByUserIdModule (upval), p1 (copy), CountsByUserIdModule (upval), RequestsModule (upval), RecommendationsModule (upval), FriendshipStatusModule (upval), FriendsRankByUserIdModule (upval), ContactNamesByUserIdModule (upval)
		local p4 = p2 or Config
		
		return {
			byUserId = ByUserIdModule(p1)(p4.byUserId, p3),
			countsByUserId = CountsByUserIdModule(p1)(p2, p3),
			requests = RequestsModule(p1)(p4.requests, p3),
			recommendations = RecommendationsModule(p1)(p4.recommendations, p3),
			friendshipStatus = FriendshipStatusModule(p1)(p4.friendshipStatus, p3),
			friendsRankByUserId = FriendsRankByUserIdModule(p1)(p4.friendsRankByUserId, p3),
			contactNamesByUserId = ContactNamesByUserIdModule(p1)(p4.contactNamesByUserId, p3)
		}
	end
end