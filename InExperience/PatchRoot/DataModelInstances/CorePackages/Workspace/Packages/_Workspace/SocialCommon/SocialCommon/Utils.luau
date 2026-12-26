-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	getMutualFriendsText = require(script.getMutualFriendsText),
	getRecommendationContextualInfoDisplay = require(script.getRecommendationContextualInfoDisplay),
	getRecommendationContextualInfoType = require(script.getRecommendationContextualInfoType),
	convertLuaAppUserToSocialUser = require(script.convertLuaAppUserToSocialUser),
	convertUserPresenceTypeToString = require(script.convertUserPresenceTypeToString),
	convertToFoundationPresenceEnum = require(script.convertToFoundationPresenceEnum),
	InputUtilities = require(script.InputUtilities),
	isPresenceInGame = require(script.isPresenceInGame),
	toSubjectPresence = require(script.toSubjectPresence),
	simpleUrlDecode = require(script.simpleUrlDecode),
	buildApiSiteUrl = require(script.buildApiSiteUrl),
	userIdExists = require(script.userIdExists),
	hydrateEmptyIdsHelper = require(script.hydrateEmptyIdsHelper),
	ImpressionCacheImpl = require(script.ImpressionCacheImpl),
	getDeepValue = require(script.getDeepValue)
}