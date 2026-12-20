local Parent = script:FindFirstAncestor("GameFilters").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FilterImpressionsAnalyticsModule = require(script.Parent.FilterImpressionsAnalytics)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("filterImpressions golden", function()
	-- upvalues: ItFunction (copy), GoldenSurfaceImpressionsModule (copy), GoldenSurfaceModule (copy), FilterImpressionsAnalyticsModule (copy), v1 (ref), ExpectFunction (copy)
	ItFunction("SHOULD send the plain sender's event with lua-apps' name, context and fields", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GoldenSurfaceModule (upval), FilterImpressionsAnalyticsModule (upval), v1 (upval), ExpectFunction (upval)
		local FilterPlainSender = GoldenSurfaceImpressionsModule["filter-plain-sender"]
		local GoldenEventIngestResultEntry = GoldenSurfaceModule.goldenEventIngest(FilterPlainSender)[1]
		FilterImpressionsAnalyticsModule.logFilterImpressions(GoldenEventIngestResultEntry.eventContext, FilterPlainSender.calls[1].params)
		local RecordedEventsResult = GoldenSurfaceModule.recordedEvents(v1)
		ExpectFunction(#RecordedEventsResult).toBe(1)
		ExpectFunction(RecordedEventsResult[1].eventName).toBe(GoldenEventIngestResultEntry.eventName)
		ExpectFunction(RecordedEventsResult[1].eventContext).toBe(GoldenEventIngestResultEntry.eventContext)
		ExpectFunction(RecordedEventsResult[1].customFields).toEqual(GoldenEventIngestResultEntry.eventParameters)
		ExpectFunction(v1.recorded.telemetry[1].config.backends).toEqual({ "EventIngest" })
	end)
	ItFunction("SHOULD still send for a context without an interface, as lua-apps does", function()
		-- upvalues: FilterImpressionsAnalyticsModule (upval), GoldenSurfaceImpressionsModule (upval), ExpectFunction (upval), GoldenSurfaceModule (upval), v1 (upval)
		FilterImpressionsAnalyticsModule.logFilterImpressions("Elsewhere", GoldenSurfaceImpressionsModule["filter-plain-sender"].calls[1].params)
		ExpectFunction(#GoldenSurfaceModule.recordedEvents(v1)).toBe(1)
		ExpectFunction(#v1.takeReportedErrors()).toBe(1)
	end)
end)