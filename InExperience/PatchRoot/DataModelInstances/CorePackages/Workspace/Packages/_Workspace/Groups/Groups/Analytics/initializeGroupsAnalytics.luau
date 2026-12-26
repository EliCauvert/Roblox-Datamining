-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("Groups").Parent.SocialLuaAnalytics)

return SocialLuaAnalyticsModule.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
	eventLists = {
		EventStream = require(script.Parent.EventStreamActionList)
	},
	analyticsImpl = {
		EventStream = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService.EventStream
	}
})