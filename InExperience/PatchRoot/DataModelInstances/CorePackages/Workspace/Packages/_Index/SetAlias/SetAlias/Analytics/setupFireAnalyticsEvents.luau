-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialLuaAnalytics = require(script.Parent.Parent.dependencies).SocialLuaAnalytics
local TelemetryActionListModule = require(script.Parent.TelemetryActionList)
local DiagActionListModule = require(script.Parent.DiagActionList)
local EventStreamActionListModule = require(script.Parent.EventStreamActionList)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory

return function(p1)
	-- upvalues: AnalyticsFactory (copy), EventStreamActionListModule (copy), DiagActionListModule (copy), TelemetryActionListModule (copy)
	return AnalyticsFactory.setUpAnalyticsFactory({
		eventLists = {
			EventStream = EventStreamActionListModule,
			Diag = DiagActionListModule,
			Telemetry = TelemetryActionListModule
		},
		analyticsImpl = p1.analytics
	})(p1).fireAnalyticsEvent
end