-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SetAliasAnalyticsContextModule = require(script.SetAliasAnalyticsContext)

return {
	AnalyticsService = require(script.AnalyticsService),
	Context = SetAliasAnalyticsContextModule,
	connect = require(script.Parent.dependencies).SocialLibraries.Context.getConnect(SetAliasAnalyticsContextModule),
	EventNames = require(script.Enums.EventNames),
	EntryPoints = require(script.Enums.EntryPoints),
	setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
	useAnalytics = require(script.useAnalytics)
}