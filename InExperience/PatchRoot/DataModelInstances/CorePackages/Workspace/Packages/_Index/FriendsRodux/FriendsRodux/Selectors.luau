-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1)
	return {
		isFriendsWith = require(script.isFriendsWith)(p1),
		getSortedByRankRecommendations = require(script.getSortedByRankRecommendations)(p1),
		selectFriendshipStatusesByUserIds = require(script.selectFriendshipStatusesByUserIds)(p1),
		getRecommendationIdsBySource = require(script.getRecommendationIdsBySource)(p1),
		selectRecommendationsForUserId = require(script.selectRecommendationsForUserId)(p1),
		getSortedByRankRecommendationIds = require(script.getSortedByRankRecommendationIds)(p1)
	}
end