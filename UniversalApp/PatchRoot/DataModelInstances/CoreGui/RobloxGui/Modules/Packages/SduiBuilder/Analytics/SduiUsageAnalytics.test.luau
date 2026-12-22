local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SduiUsageTelemetryModule = require(script.Parent.Parent.Generated.SduiUsageTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiUsageAnalyticsModule = require(SduiBuilder.Analytics.SduiUsageAnalytics)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("SduiUsageAnalytics", function()
	-- upvalues: ItFunction (copy), SduiUsageAnalyticsModule (copy), ExpectFunction (copy), v1 (ref), SduiUsageTelemetryModule (copy)
	ItFunction("SHOULD log sdui_type_usage with sorted comma-joined component and action types", function()
		-- upvalues: SduiUsageAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), SduiUsageTelemetryModule (upval)
		SduiUsageAnalyticsModule.sendTypeUsageEvent({
			page = "Home",
			version = "v2",
			componentTypes = { Text = true, Button = true },
			actionTypes = { Link = true }
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.method).toBe("LogEvent")
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiUsageTelemetryModule.eventNames.sdui_type_usage)
		ExpectFunction(TelemetryEntry.data.customFields).toEqual({
			page = "Home",
			version = "v2",
			components = "Button,Text",
			actions = "Link"
		})
	end)
	ItFunction("SHOULD log sdui_param_usage with sorted comma-joined props and action params", function()
		-- upvalues: SduiUsageAnalyticsModule (upval), ExpectFunction (upval), v1 (upval), SduiUsageTelemetryModule (upval)
		SduiUsageAnalyticsModule.sendParameterUsageEvent({
			page = "Home",
			version = "v2",
			props = { ["Text.text"] = true, ["Button.label"] = true },
			actionParameters = {}
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SduiUsageTelemetryModule.eventNames.sdui_param_usage)
		ExpectFunction(TelemetryEntry.data.customFields).toEqual({
			page = "Home",
			version = "v2",
			props = "Button.label,Text.text",
			actionParams = ""
		})
	end)
end)