-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local _ = FriendsCarousel.Parent
local Context = require(FriendsCarousel.dependencies).SocialLibraries.Context
local FriendsCarouselAnalyticsContextModule = require(script.FriendsCarouselAnalyticsContext)

return {
	EventNames = require(script.EventNames),
	Analytics = require(script.AnalyticsSetup),
	setupFireEvent = require(script.setupFireEvent),
	Context = FriendsCarouselAnalyticsContextModule,
	connect = Context.getConnect(FriendsCarouselAnalyticsContextModule),
	with = Context.getWith(FriendsCarouselAnalyticsContextModule),
	useAnalytics = require(script.useAnalytics)
}