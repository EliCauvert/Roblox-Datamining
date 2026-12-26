-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local GetRecommendationContextualInfoDisplayModule = require(SocialCommon.Utils.getRecommendationContextualInfoDisplay)
local FFlagShowClassmatesOnPYMKModule = require(Parent.SharedFlags.FFlagShowClassmatesOnPYMK)

return function(Recommendation)
	-- upvalues: UseLocalizationFunction (copy), FFlagShowClassmatesOnPYMKModule (copy), GetRecommendationContextualInfoDisplayModule (copy)
	return GetRecommendationContextualInfoDisplayModule({
		recommendation = Recommendation,
		localized = UseLocalizationFunction({
			singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
			frequents = "Feature.Friends.Label.Frequent",
			connectionRequests = "Feature.Friends.Label.FriendRequest",
			contacts = "Feature.Friends.Description.FromContacts",
			mutualConnections = {
				"Feature.Friends.Label.MutualFriendsTitle",
				numConnections = Recommendation.mutualFriendsCount
			},
			classmates = if FFlagShowClassmatesOnPYMKModule then "Feature.Schools.Label.Classmates" else nil
		})
	})
end