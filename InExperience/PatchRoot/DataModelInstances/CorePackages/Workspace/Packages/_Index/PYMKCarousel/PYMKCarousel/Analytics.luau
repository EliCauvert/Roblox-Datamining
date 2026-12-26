-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local DependenciesModule = require(script:FindFirstAncestor("PYMKCarousel").dependencies)
local Context = DependenciesModule.SocialLibraries.Context
local PYMKCarouselAnalyticsContextModule = require(script.PYMKCarouselAnalyticsContext)
local GetFFlagPYMKAddFriendsEntryFunction = DependenciesModule.getFFlagPYMKAddFriendsEntry

return {
	setupFireEvent = require(script.setupFireEvent),
	Context = PYMKCarouselAnalyticsContextModule,
	connect = Context.getConnect(PYMKCarouselAnalyticsContextModule),
	with = Context.getWith(PYMKCarouselAnalyticsContextModule),
	EventNames = require(script.EventNames),
	BtnValues = if GetFFlagPYMKAddFriendsEntryFunction() then require(script.BtnValues) else nil,
	useAnalytics = require(script.useAnalytics),
	useUserSeenEvent = require(script.useUserSeenEvent),
	useUserSeenCollectionEvent = require(script.useUserSeenCollectionEvent)
}