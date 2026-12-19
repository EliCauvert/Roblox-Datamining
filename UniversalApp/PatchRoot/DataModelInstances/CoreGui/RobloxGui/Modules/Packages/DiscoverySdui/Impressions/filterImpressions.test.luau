local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local FilterImpressionsTelemetryModule = require(Parent.GameFilters.Generated.FilterImpressionsTelemetry)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GoldenSurfaceImpressionsModule = require(Parent.Dev.GameTileDev.Generated.GoldenSurfaceImpressions)
local GoldenSurfaceModule = require(Parent.Dev.ImpressionsDev.goldenSurface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FilterImpressionsModule = require(DiscoverySdui.Impressions.filterImpressions)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil

local function sduiContext()
	-- upvalues: FnResult (ref)
	return {
		appPage = "Games",
		dependencies = { logger = { reportError = FnResult } }
	}
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
end)
local config = {
	collectionId = 12345,
	gameSetTargetId = 99,
	collectionPosition = 3
}
local list = {
	{
		id = "a",
		filterId = "region",
		selectedOptionId = "us",
		selectedOptionContextTag = "New"
	},
	{ id = "b", selectedOptionId = "all" },
	{ id = "c" }
}
DescribeFunction("filterImpressions", function()
	-- upvalues: ItFunction (copy), FilterImpressionsModule (copy), sduiContext (copy), list (copy), config (copy), ExpectFunction (copy), v1 (ref), FilterImpressionsTelemetryModule (copy), GetPlatformTargetModule (copy), FnResult (ref), GoldenSurfaceImpressionsModule (copy), GoldenSurfaceModule (copy)
	ItFunction("SHOULD send one filterImpressions event with the impressed pills' fields", function()
		-- upvalues: FilterImpressionsModule (upval), sduiContext (upval), list (upval), config (upval), ExpectFunction (upval), v1 (upval), FilterImpressionsTelemetryModule (upval), GetPlatformTargetModule (upval), FnResult (upval)
		FilterImpressionsModule.handle(sduiContext(), { 1, 2 }, list, config, nil, nil)
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(FilterImpressionsTelemetryModule.eventNames.filterImpressions)
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "Games",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = {
				absPositions = "1,2",
				filterIds = "region,b",
				selectedOptionIds = "us,all",
				selectedOptionContextTags = "New,0",
				gameSetTypeId = "12345",
				gameSetTargetId = 99,
				sortPos = 3
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report FailedToLogFilterImpressions without collection data and for a missing item", function()
		-- upvalues: FilterImpressionsModule (upval), sduiContext (upval), list (upval), config (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		FilterImpressionsModule.handle(sduiContext(), { 1 }, list, nil, nil, nil)
		FilterImpressionsModule.handle(sduiContext(), { 1, 9 }, list, config, nil, nil)
		ExpectFunction(FnResult.mock.calls[1]).toEqual({
			"FailedToLogFilterImpressions",
			{
				name = "SduiFilterImpressionsHandler",
				message = "Missing collectionAnalyticsData"
			},
			"Games"
		})
		ExpectFunction(FnResult.mock.calls[2]).toEqual({
			"FailedToLogFilterImpressions",
			{
				name = "SduiFilterImpressionsHandler",
				message = "Missing itemData at index 9"
			},
			"Games"
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
	end)
	ItFunction("SHOULD send nothing without impressions", function()
		-- upvalues: FilterImpressionsModule (upval), sduiContext (upval), list (upval), config (upval), ExpectFunction (upval), v1 (upval)
		FilterImpressionsModule.handle(sduiContext(), {}, list, config, nil, nil)
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD send what lua-apps' handler sends through eventIngest (golden filter-handler)", function()
		-- upvalues: GoldenSurfaceImpressionsModule (upval), GoldenSurfaceModule (upval), FilterImpressionsModule (upval), sduiContext (upval), v1 (upval), ExpectFunction (upval)
		local FilterHandler = GoldenSurfaceImpressionsModule["filter-handler"]
		local GoldenEventIngestResultEntry = GoldenSurfaceModule.goldenEventIngest(FilterHandler)[1]
		FilterImpressionsModule.handle(sduiContext(), FilterHandler.input.indexes, FilterHandler.input.datas, FilterHandler.input.collection, nil, nil)
		local RecordedEventsResult = GoldenSurfaceModule.recordedEvents(v1)
		ExpectFunction(#RecordedEventsResult).toBe(1)
		ExpectFunction(RecordedEventsResult[1].eventName).toBe(GoldenEventIngestResultEntry.eventName)
		ExpectFunction(RecordedEventsResult[1].eventContext).toBe(GoldenEventIngestResultEntry.eventContext)
		ExpectFunction(RecordedEventsResult[1].customFields).toEqual(GoldenEventIngestResultEntry.eventParameters)
	end)
	ItFunction("SHOULD send when the item data has no entry 1 (lua-apps' length check drops that send)", function()
		-- upvalues: FilterImpressionsModule (upval), sduiContext (upval), config (upval), ExpectFunction (upval), v1 (upval)
		FilterImpressionsModule.handle(sduiContext(), { 2 }, { [2] = { id = "b" } }, config, nil, nil)
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].data.customFields.absPositions).toBe("2")
	end)
end)