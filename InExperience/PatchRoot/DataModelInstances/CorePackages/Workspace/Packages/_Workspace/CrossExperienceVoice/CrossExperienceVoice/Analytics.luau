-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("CrossExperienceVoice").Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalyticsModule.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService
local PlaySessionId = game:GetService("RbxAnalyticsService"):GetPlaySessionId()

return {
	Analytics = AnalyticsFactory.setUpAnalyticsFactory({
		eventLists = {
			EventStream = require(script.EventStreamActionList),
			Diag = require(script.DiagActionList),
			Telemetry = require(script.TelemetryActionList)
		},
		analyticsImpl = {
			EventStream = DefaultAnalyticsService.EventStream,
			Diag = DefaultAnalyticsService.Diag,
			Telemetry = DefaultAnalyticsService.Telemetry
		},
		staticInfoForAllEvents = {
			playSessionId = if PlaySessionId == "" then nil else PlaySessionId,
			placeId = if game.PlaceId > 0 then tostring(game.PlaceId) else nil,
			universeId = if game.GameId > 0 then tostring(game.GameId) else nil
		}
	}),
	EventNames = require(script.EventNames)
}