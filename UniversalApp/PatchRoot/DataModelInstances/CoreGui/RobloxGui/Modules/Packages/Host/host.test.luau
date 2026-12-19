local Parent = script:FindFirstAncestor("Host").Parent
local TelemetryServiceAnalyticsModule = require(Parent.Host.TelemetryServiceAnalytics)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
DescribeFunction("getRuntimeHost", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetRuntimeHostFunction (copy), CreateFakeHostModule (copy), SetRuntimeHostFunction (copy)
	ItFunction("errors until a host is set, returns it after, and resets with nil", function()
		-- upvalues: ExpectFunction (upval), GetRuntimeHostFunction (upval), CreateFakeHostModule (upval), SetRuntimeHostFunction (upval)
		ExpectFunction(function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction()
		end).toThrow("no runtime host is set")
		local FakeHostModule = CreateFakeHostModule()
		SetRuntimeHostFunction(FakeHostModule)
		ExpectFunction(GetRuntimeHostFunction()).toBe(FakeHostModule)
		SetRuntimeHostFunction(nil)
		ExpectFunction(function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction()
		end).toThrow("no runtime host is set")
	end)
end)
DescribeFunction("TelemetryServiceAnalytics", function()
	-- upvalues: JestGlobalsModule (copy), ItFunction (copy), TelemetryServiceAnalyticsModule (copy), ExpectFunction (copy)
	local GetServiceFunction = game.GetService
	local List = {}
	
	local function _(Method)
		-- upvalues: List (copy)
		return function(_, ...)
			-- upvalues: List (upval), Method (copy)
			table.insert(List, {
				method = Method,
				count = select("#", ...),
				arguments = { ... }
			})
		end
	end
	
	local Method = "LogEvent"
	
	local function LogEvent(_, ...)
		-- upvalues: List (copy), Method (copy)
		table.insert(List, {
			method = Method,
			count = select("#", ...),
			arguments = { ... }
		})
	end
	
	local Method1 = "LogCounter"
	
	local function LogCounter(_, ...)
		-- upvalues: List (copy), Method1 (copy)
		table.insert(List, {
			method = Method1,
			count = select("#", ...),
			arguments = { ... }
		})
	end
	
	local Method2 = "LogStat"
	local config = {
		LogEvent = LogEvent,
		LogCounter = LogCounter,
		LogStat = function(_, ...)
			-- upvalues: List (copy), Method2 (copy)
			table.insert(List, {
				method = Method2,
				count = select("#", ...),
				arguments = { ... }
			})
		end
	}
	JestGlobalsModule.beforeAll(function()
		-- upvalues: JestGlobalsModule (upval), config (copy), GetServiceFunction (copy)
		JestGlobalsModule.jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
			-- upvalues: config (upval), GetServiceFunction (upval)
			return if p1 == "TelemetryService" then config else GetServiceFunction(game, p1)
		end)
	end)
	JestGlobalsModule.afterAll(function()
		-- upvalues: JestGlobalsModule (upval)
		JestGlobalsModule.jest.restoreAllMocks()
	end)
	JestGlobalsModule.beforeEach(function()
		-- upvalues: List (copy)
		table.clear(List)
	end)
	
	local function telemetryConfig(EventName)
		return {
			description = "d",
			eventName = EventName,
			backends = { "EventIngest" },
			lastUpdated = { 26, 11, 20 }
		}
	end
	
	ItFunction("logEvent forwards config and the caller's data plus app_codebase", function()
		-- upvalues: telemetryConfig (copy), TelemetryServiceAnalyticsModule (upval), ExpectFunction (upval), List (copy)
		local CustomFields = { page = "Home" }
		table.freeze(CustomFields)
		local E = telemetryConfig("e")
		local config = { eventContext = "ctx", customFields = CustomFields }
		TelemetryServiceAnalyticsModule.logEvent(E, config)
		ExpectFunction(List).toEqual({
			{
				method = "LogEvent",
				count = 2,
				arguments = {
					E,
					{
						eventContext = "ctx",
						customFields = { page = "Home", app_codebase = "lua-apps-next" }
					}
				}
			}
		})
		ExpectFunction(List[1].arguments[1]).toBe(E)
		ExpectFunction(CustomFields).toEqual({ page = "Home" })
		ExpectFunction(config).toEqual({ eventContext = "ctx", customFields = CustomFields })
	end)
	ItFunction("logEvent keeps every data key the caller passes next to app_codebase", function()
		-- upvalues: telemetryConfig (copy), TelemetryServiceAnalyticsModule (upval), ExpectFunction (upval), List (copy)
		local All = telemetryConfig("all")
		local StandardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }
		TelemetryServiceAnalyticsModule.logEvent(All, {
			eventContext = "ctx",
			legacyOverrideTargetForEventIngest = "legacyTarget",
			standardizedFields = StandardizedFields,
			customFields = { page = "Home" }
		})
		ExpectFunction(List[1].arguments).toEqual({
			All,
			{
				eventContext = "ctx",
				legacyOverrideTargetForEventIngest = "legacyTarget",
				standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
				customFields = { page = "Home", app_codebase = "lua-apps-next" }
			}
		})
		ExpectFunction(List[1].arguments[2].standardizedFields).toBe(StandardizedFields)
	end)
	ItFunction("logCounter adds the field when the caller passes no data, and keeps the caller's value arity", function()
		-- upvalues: telemetryConfig (copy), TelemetryServiceAnalyticsModule (upval), ExpectFunction (upval), List (copy)
		local C = telemetryConfig("c")
		TelemetryServiceAnalyticsModule.logCounter(C)
		TelemetryServiceAnalyticsModule.logCounter(C, nil, 2)
		ExpectFunction(List[1].count).toBe(2)
		ExpectFunction(List[1].arguments).toEqual({ C, { customFields = { app_codebase = "lua-apps-next" } } })
		ExpectFunction(List[2].count).toBe(3)
		ExpectFunction(List[2].arguments).toEqual({
			C,
			{ customFields = { app_codebase = "lua-apps-next" } },
			2
		})
	end)
	ItFunction("logStat forwards config, data with app_codebase, and value", function()
		-- upvalues: telemetryConfig (copy), TelemetryServiceAnalyticsModule (upval), ExpectFunction (upval), List (copy)
		local S = telemetryConfig("s")
		TelemetryServiceAnalyticsModule.logStat(S, { standardizedFields = {}, customFields = { ms = 3 } }, 5)
		ExpectFunction(List).toEqual({
			{
				method = "LogStat",
				count = 3,
				arguments = {
					S,
					{
						standardizedFields = {},
						customFields = { ms = 3, app_codebase = "lua-apps-next" }
					},
					5
				}
			}
		})
	end)
end)