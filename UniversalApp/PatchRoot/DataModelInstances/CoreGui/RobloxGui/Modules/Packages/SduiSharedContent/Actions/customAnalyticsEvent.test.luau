local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiCustomAnalyticsEventActionModule = require(SduiSharedContent.Generated.Actions.SduiCustomAnalyticsEventAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function run(ActionParams, p1)
	-- upvalues: SduiCustomAnalyticsEventActionModule (copy)
	SduiCustomAnalyticsEventActionModule.handler({
		actionType = "CustomAnalyticsEvent",
		actionParams = ActionParams
	}, p1 or {}, { appPage = "Games", dependencies = {} })
end

DescribeFunction("CustomAnalyticsEvent", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), v1 (ref), GetPlatformTargetModule (copy)
	ItFunction("SHOULD send nothing without actionParams or a non-empty string eventName", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval)
		run(nil)
		run({ eventName = "" })
		run({ eventName = 7 })
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD send a boolean analytics field as a string and leave the context's analytics data alone", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval)
		local AnalyticsData = { isPersonalized = true }
		run({ eventName = "gamesFilterClick" }, { analyticsData = AnalyticsData })
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({ isPersonalized = "true" })
		ExpectFunction(AnalyticsData.isPersonalized).toBe(true)
	end)
	ItFunction("SHOULD send the named event in the page's context with the scalar fields, eventFields winning", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), GetPlatformTargetModule (upval)
		run({
			eventName = "gamesFilterClick",
			buttonName = "apply",
			filterId = "f1",
			isActive = true,
			skipped = { 1 },
			eventFields = { filterId = "template", position = 2, nested = { 1 } }
		}, {
			ancestorAnalyticsData = { gameSetTypeId = "5", filterId = "ancestor" },
			analyticsData = { sortPos = 1, ignored = function() end }
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe("gamesFilterClick")
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "Games",
			customFields = {
				gameSetTypeId = "5",
				sortPos = 1,
				buttonName = "apply",
				filterId = "template",
				isActive = "true",
				position = 2
			},
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
	end)
end)