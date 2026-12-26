-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Queries = require(script:FindFirstAncestor("UserProfiles").Parent.ApolloLocalState).queries

return {
	userProfilesCombinedNameByUserIds = Queries.userProfilesCombinedNameByUserIds,
	userProfilesCombinedNameAndAliasByUserIds = Queries.userProfilesCombinedNameAndAliasByUserIds,
	userProfilesCombinedNameAndUsernameByUserIds = Queries.userProfilesCombinedNameAndUsernameByUserIds,
	userProfilesBasicNamesByUserIds = Queries.userProfilesBasicNamesByUserIds,
	userProfilesAllNamesByUserIds = Queries.userProfilesAllNamesByUserIds,
	userProfilesDisplayNameAndUsernameByUserIds = Queries.userProfilesDisplayNameAndUsernameByUserIds,
	userProfilesDisplayUserPlatformNamesByUserIds = Queries.userProfilesDisplayUserPlatformNamesByUserIds,
	userProfilesInExperienceNamesByUserIds = Queries.userProfilesInExperienceNamesByUserIds,
	userProfilesCombinedAndPlatformByUserIds = Queries.userProfilesCombinedAndPlatformByUserIds,
	userProfilesPlatformNamesByUserIds = Queries.userProfilesPlatformNamesByUserIds,
	userProfilesPlatformProfileIdsByUserIds = Queries.userProfilesPlatformProfileIdsByUserIds,
	userProfilesCombinedNameUsernameAndIsVerifiedByUserIds = Queries.userProfilesCombinedNameUsernameAndIsVerifiedByUserIds,
	userProfilesFriendsLandingQueryByUserIds = Queries.userProfilesFriendsLandingQueryByUserIds
}