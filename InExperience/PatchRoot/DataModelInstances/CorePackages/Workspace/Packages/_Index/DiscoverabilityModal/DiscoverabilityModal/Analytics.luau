-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Context = require(script.Parent.dependencies).SocialLibraries.Context
local DiscoverabilityModalAnalyticsContextModule = require(script.DiscoverabilityModalAnalyticsContext)

return {
	setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
	Context = DiscoverabilityModalAnalyticsContextModule,
	connect = Context.getConnect(DiscoverabilityModalAnalyticsContextModule),
	EventNames = require(script.Enums.EventNames),
	useAnalytics = require(script.useAnalytics),
	EntryPoints = require(script.Enums.EntryPoints),
	AnalyticsService = require(script.AnalyticsService)
}