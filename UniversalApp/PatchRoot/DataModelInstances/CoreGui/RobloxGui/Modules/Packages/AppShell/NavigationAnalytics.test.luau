local Parent = script:FindFirstAncestor("AppShell").Parent
local NavigationAnalyticsModule = require(Parent.AppShell.NavigationAnalytics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local NavigationTelemetryModule = require(script.Parent.Generated.NavigationTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
DescribeFunction("NavigationAnalytics", function()
	-- upvalues: ItFunction (copy), Callback (copy), NavigationAnalyticsModule (copy), ExpectFunction (copy), NavigationTelemetryModule (copy), Parent (copy)
	ItFunction("has lua-apps' buttonClick name on EventIngest, unthrottled, with a description and its source", function()
		-- upvalues: Callback (upval), NavigationAnalyticsModule (upval), ExpectFunction (upval), NavigationTelemetryModule (upval)
		local CallbackResult = Callback()
		NavigationAnalyticsModule.logButtonClick("Details", "back")
		local Config = CallbackResult.recorded.telemetry[1].config
		ExpectFunction(Config.eventName).toBe(NavigationTelemetryModule.eventNames.buttonClick)
		ExpectFunction(Config.backends).toEqual({ "EventIngest" })
		ExpectFunction(Config.throttlingPercentage).toBe(10000)
		ExpectFunction((typeof(Config.description))).toBe("string")
		ExpectFunction(Config.lastUpdated).toBeDefined()
	end)
	ItFunction("logs buttonClick with the context and btn, and cstm only when given", function()
		-- upvalues: Callback (upval), Parent (upval), NavigationAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local LegacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		NavigationAnalyticsModule.logButtonClick("Details", "back")
		NavigationAnalyticsModule.logButtonClick("GamepadBumperNavBindingTabForward", "Chat", "Home")
		local Config = CallbackResult.recorded.telemetry[1].config
		ExpectFunction(CallbackResult.recorded.telemetry).toEqual({
			{
				method = "LogEvent",
				config = Config,
				data = {
					eventContext = "Details",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					},
					customFields = { btn = "back" },
					legacyOverrideTargetForEventIngest = LegacyOverrideTargetForEventIngest
				}
			},
			{
				method = "LogEvent",
				config = Config,
				data = {
					eventContext = "GamepadBumperNavBindingTabForward",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					},
					customFields = { btn = "Chat", cstm = "Home" },
					legacyOverrideTargetForEventIngest = LegacyOverrideTargetForEventIngest
				}
			}
		})
	end)
end)