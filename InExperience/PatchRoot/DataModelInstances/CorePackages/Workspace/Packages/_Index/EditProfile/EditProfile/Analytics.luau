-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("EditProfile").Parent
local EditProfileAnalyticsContextModule = require(script.EditProfileAnalyticsContext)

return {
	AnalyticsService = require(script.AnalyticsService),
	Context = EditProfileAnalyticsContextModule,
	connect = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Context.getConnect(EditProfileAnalyticsContextModule),
	EventNames = require(script.Enums.EventNames),
	setupFireAnalyticsEvents = require(script.setupFireAnalyticsEvents),
	useAnalytics = require(script.useAnalytics),
	AnalyticsServiceV2 = require(script.AnalyticsServiceV2)
}