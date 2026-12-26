-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("FriendsCarousel").Parent.SocialLuaAnalytics)
local DefaultAnalyticsService = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService

return SocialLuaAnalyticsModule.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
	eventLists = {
		EventStream = require(script.Parent.EventStreamActionList),
		Diag = require(script.Parent.DiagActionList)
	},
	analyticsImpl = {
		EventStream = DefaultAnalyticsService.EventStream,
		Diag = DefaultAnalyticsService.Diag
	}
})