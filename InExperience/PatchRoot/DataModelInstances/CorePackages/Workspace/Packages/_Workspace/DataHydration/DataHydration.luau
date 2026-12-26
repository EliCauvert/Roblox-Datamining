-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local DataHydrationTypesModule = require(script.DataHydrationTypes)
local SharedFlagsModule = require(script.Parent.SharedFlags)
local FFlagSduiLeaderboardComponent = SharedFlagsModule.FFlagSduiLeaderboardComponent
local FFlagSduiBuyRobuxHydration = SharedFlagsModule.FFlagSduiBuyRobuxHydration
local LeaderboardStatsModule = require(script.LeaderboardStats)
local BuyRobuxModule = require(script.BuyRobux)

return {
	["jest.config"] = script["jest.config"],
	createDataResolver = require(script.createDataResolver),
	createDataCache = require(script.createDataCache),
	createMutationLayer = require(script.createMutationLayer),
	DataHydrationTypes = DataHydrationTypesModule,
	DataHydrationUtils = require(script.DataHydrationUtils),
	DataStatus = DataHydrationTypesModule.DataStatus,
	Badges = require(script.Badges),
	Game = require(script.Game),
	Creator = require(script.Creator),
	MediaAsset = require(script.MediaAsset),
	MarketplaceCatalogCategory = require(script.MarketplaceCatalogCategory),
	MarketplaceCatalogSort = require(script.MarketplaceCatalogSort),
	SocialLink = require(script.SocialLink),
	ExperienceEvents = require(script.ExperienceEvents),
	TrustedConnections = require(script.TrustedConnections),
	Profile = require(script.Profile),
	Presence = require(script.Presence),
	Friends = require(script.Friends),
	MarketplaceAsset = require(script.MarketplaceAsset),
	MarketplaceBundle = require(script.MarketplaceBundle),
	MarketplaceLook = require(script.MarketplaceLook),
	MarketplaceItemFavorite = require(script.MarketplaceItemFavorite),
	CollectibleItem = require(script.CollectibleItem),
	Song = require(script.Song),
	UserSettings = require(script.UserSettings),
	UserProfile = require(script.UserProfile),
	Group = require(script.Group),
	NotificationBadge = require(script.NotificationBadge),
	LeaderboardStats = if FFlagSduiLeaderboardComponent then LeaderboardStatsModule else nil,
	BuyRobux = if FFlagSduiBuyRobuxHydration then BuyRobuxModule else nil
}