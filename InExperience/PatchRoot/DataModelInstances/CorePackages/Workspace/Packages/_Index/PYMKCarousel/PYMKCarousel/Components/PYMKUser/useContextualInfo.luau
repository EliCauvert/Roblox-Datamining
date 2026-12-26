-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local React = require(Parent.dependencies).React
local UseLocalizationFunction = require(Parent1.Localization).Hooks.useLocalization
local GetRecommendationContextualInfoDisplayFunction = require(Parent1.SocialCommon).Utils.getRecommendationContextualInfoDisplay
local FFlagShowClassmatesOnPYMKModule = require(Parent1.SharedFlags.FFlagShowClassmatesOnPYMK)
local FFlagProfilePlatformSeededPymk = require(Parent1.SharedFlags).FFlagProfilePlatformSeededPymk
local _ = require(Parent1.UserList)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), FFlagShowClassmatesOnPYMKModule (copy), FFlagProfilePlatformSeededPymk (copy), React (copy), GetRecommendationContextualInfoDisplayFunction (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		singularMutualConnection = "Feature.Friends.Label.OneMutual",
		frequents = "Feature.Friends.Label.Frequent",
		connectionRequests = "Feature.Friends.Label.Request",
		contacts = "Feature.Friends.Description.FromContacts",
		mutualConnections = {
			"Feature.Friends.Label.MultipleMutuals",
			numConnections = p1.recommendation.mutualFriendsCount
		},
		classmates = if FFlagShowClassmatesOnPYMKModule then "Feature.Schools.Label.Classmates" else nil,
		friendOfSeed = if FFlagProfilePlatformSeededPymk and p1.seedUserDisplayName then {
			"Feature.Friends.Label.FriendOfUser",
			displayName = p1.seedUserDisplayName
		} else nil
	})
	
	return React.useMemo(function()
		-- upvalues: p1 (copy), GetRecommendationContextualInfoDisplayFunction (upval), UseLocalizationResult (copy)
		return GetRecommendationContextualInfoDisplayFunction({
			recommendation = {
				contextType = p1.recommendation.contextType,
				mutualFriendsList = p1.recommendation.mutualFriendsList,
				mutualFriendsCount = p1.recommendation.mutualFriendsCount,
				hasIncomingFriendRequest = p1.hasIncomingFriendRequest
			},
			localized = UseLocalizationResult
		})
	end, {
		UseLocalizationResult,
		p1.recommendation.contextType,
		p1.recommendation.mutualFriendsList,
		p1.recommendation.mutualFriendsCount,
		p1.hasIncomingFriendRequest
	})
end