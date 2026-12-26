-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local GetConnectionsPlayedStoreModule = require(script.ConnectionsPlayed.getConnectionsPlayedStore)
local CreateConnectionsPlayedStoreModule = require(script.ConnectionsPlayed.createConnectionsPlayedStore)
local GamePassModule = require(script.GamePass)
local CreateGamePassStore = GamePassModule.createGamePassStore
local GetGamePassStore = GamePassModule.getGamePassStore
local GameDeveloperProductModule = require(script.GameDeveloperProduct)
local CreateGameDeveloperProductStore = GameDeveloperProductModule.createGameDeveloperProductStore
local GetGameDeveloperProductStore = GameDeveloperProductModule.getGameDeveloperProductStore
local GameSubscriptionModule = require(script.GameSubscription)
local CreateGameSubscriptionStore = GameSubscriptionModule.createGameSubscriptionStore
local GetGameSubscriptionStore = GameSubscriptionModule.getGameSubscriptionStore
local _ = require(script.Followings.FollowingsStoreTypes)
local _ = require(script.Votes.VotesStoreTypes)
local _ = require(script.Favorites.FavoritesStoreTypes)
local _ = require(script.AgeRecommendations.AgeRecommendationStoreTypes)
local _ = require(script.GameInfo.GameInfoStoreTypes)
local _ = require(script.GameIcon.GameIconStoreTypes)
local _ = require(script.Playability.PlayabilityStoreTypes)
local _ = require(script.GameMedia.GameMediaStoreTypes)
local _ = require(script.Votes.UserVoteFeedbackMetadataStoreTypes)
local _ = require(script.GamePass.GamePassStoreTypes)
local _ = require(script.GameDeveloperProduct.GameDeveloperProductStoreTypes)
local _ = require(script.GameSubscription.GameSubscriptionStoreTypes)
local _ = require(script.GamePassVote.GamePassVoteStoreTypes)
local FFlagLuaAppDataHydrationConnectionsPlayedStore = require(Parent.SharedFlags).FFlagLuaAppDataHydrationConnectionsPlayedStore
local FFlagSduiToggleGamePassVote = require(Parent.SharedFlags).FFlagSduiToggleGamePassVote

return {
	createGamePassStore = CreateGamePassStore,
	getGamePassStore = GetGamePassStore,
	createGamePassVoteStore = if FFlagSduiToggleGamePassVote then require(script.GamePassVote.createGamePassVoteStore) else nil,
	getGamePassVoteStore = if FFlagSduiToggleGamePassVote then require(script.GamePassVote.getGamePassVoteStore) else nil,
	createGameDeveloperProductStore = CreateGameDeveloperProductStore,
	getGameDeveloperProductStore = GetGameDeveloperProductStore,
	createGameSubscriptionStore = CreateGameSubscriptionStore,
	getGameSubscriptionStore = GetGameSubscriptionStore,
	createFavoritesStore = require(script.Favorites.createFavoritesStore),
	createAgeRecommendationStore = require(script.AgeRecommendations.createAgeRecommendationStore),
	createFollowingsStore = require(script.Followings.createFollowingsStore),
	createGameInfoStore = require(script.GameInfo.createGameInfoStore),
	createPlayabilityStore = require(script.Playability.createPlayabilityStore),
	createVotesStore = require(script.Votes.createVotesStore),
	createUserVoteFeedbackMetadataStore = require(script.Votes.createUserVoteFeedbackMetadataStore),
	createConnectionsPlayedStore = if FFlagLuaAppDataHydrationConnectionsPlayedStore then CreateConnectionsPlayedStoreModule else nil,
	getFavoritesStore = require(script.Favorites.getFavoritesStore),
	getAgeRecommendationStore = require(script.AgeRecommendations.getAgeRecommendationStore),
	getFollowingsStore = require(script.Followings.getFollowingsStore),
	getGameInfoStore = require(script.GameInfo.getGameInfoStore),
	getPlayabilityStore = require(script.Playability.getPlayabilityStore),
	getVotesStore = require(script.Votes.getVotesStore),
	getUserVoteFeedbackMetadataStore = require(script.Votes.getUserVoteFeedbackMetadataStore),
	VotesUtils = require(script.Votes.VotesUtils),
	AgeRecommendationUtils = require(script.AgeRecommendations.AgeRecommendationUtils),
	getConnectionsPlayedStore = if FFlagLuaAppDataHydrationConnectionsPlayedStore then GetConnectionsPlayedStoreModule else nil,
	createGameMediaStore = require(script.GameMedia.createGameMediaStore),
	getGameMediaStore = require(script.GameMedia.getGameMediaStore),
	createGameIconStore = require(script.GameIcon.createGameIconStore),
	getGameIconStore = require(script.GameIcon.getGameIconStore),
	GameIconSize = require(script.GameIcon.GameIconSize)
}