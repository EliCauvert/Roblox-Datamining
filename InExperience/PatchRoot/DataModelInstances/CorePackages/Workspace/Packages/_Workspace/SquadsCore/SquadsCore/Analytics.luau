-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("SquadsCore").Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalyticsModule.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService
local PlaySessionId = game:GetService("RbxAnalyticsService"):GetPlaySessionId()

return {
	Analytics = AnalyticsFactory.setUpAnalyticsFactory({
		eventLists = {
			Diag = nil,
			EventStream = require(script.EventStreamActionList)
		},
		analyticsImpl = {
			Diag = nil,
			EventStream = DefaultAnalyticsService.EventStream
		},
		staticInfoForAllEvents = {
			playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
			placeId = if game.PlaceId > 0 then tostring(game.PlaceId) else nil,
			universeId = if game.GameId > 0 then tostring(game.GameId) else nil,
			placeInstanceId = if game.JobId == "" then nil else tostring(game.JobId)
		}
	}),
	EventNames = require(script.EventNames),
	logInExpCoplayTelemetry = require(script.logInExpCoplayTelemetry)
}