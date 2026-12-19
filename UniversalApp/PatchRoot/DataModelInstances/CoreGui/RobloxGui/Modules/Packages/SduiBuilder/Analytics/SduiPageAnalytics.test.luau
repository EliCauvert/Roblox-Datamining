local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiPageAnalyticsModule = require(SduiBuilder.Analytics.SduiPageAnalytics)
local SduiPageTelemetryModule = require(script.Parent.Parent.Generated.SduiPageTelemetry)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("SduiPageAnalytics.sendLoadTimerEvent", function()
	-- upvalues: ItFunction (copy), Callback (copy), SduiPageAnalyticsModule (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy)
	ItFunction("SHOULD send the caller's details table as the event's customFields, uncopied", function()
		-- upvalues: Callback (upval), SduiPageAnalyticsModule (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
		local CallbackResult = Callback()
		local config = {
			totalDurationMs = 12,
			pageKey = "Home",
			startSource = "Launch",
			route = "Home"
		}
		SduiPageAnalyticsModule.sendLoadTimerEvent(config)
		ExpectFunction(#CallbackResult.recorded.telemetry).toBe(1)
		local TelemetryEntry = CallbackResult.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiPageTelemetryModule.eventNames.Sdui_PageLoadTimer)
		ExpectFunction((rawequal(TelemetryEntry.data.customFields, config))).toBe(true)
	end)
end)