-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local EventIngestService = game:GetService("EventIngestService")
local SocialLuaAnalyticsModule = require(script:FindFirstAncestor("ProfileShareLinks").Parent.SocialLuaAnalytics)

return SocialLuaAnalyticsModule.Analytics.AnalyticsFactory.setUpAnalyticsFactory({
	eventLists = {
		EventStream = require(script.Parent.EventStreamActionList),
		Telemetry = require(script.Parent.TelemetryActionList)
	},
	analyticsImpl = {
		EventStream = {
			sendEventDeferred = require(script.Parent.setupSendEventDeferred)(EventIngestService),
			setRBXEventStream = require(script.Parent.setupSetRbxEventStream)(EventIngestService)
		},
		Telemetry = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService.Telemetry
	}
})