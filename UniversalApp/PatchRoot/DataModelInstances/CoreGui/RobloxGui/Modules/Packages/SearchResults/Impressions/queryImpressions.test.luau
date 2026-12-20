local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)
local QueryImpressionsModule = require(SearchResults.Impressions.queryImpressions)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil

local function run(p1, p2, p3)
	-- upvalues: FnResult (ref), QueryImpressionsModule (copy)
	QueryImpressionsModule.handle({
		appPage = "SearchPage",
		dependencies = { logger = { reportError = FnResult } }
	}, p1, p2, p3)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
end)
DescribeFunction("queryImpressions", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), v1 (ref), SearchResultsTelemetryModule (copy), FnResult (ref)
	ItFunction("SHOULD send one event with comma-joined positions and texts and the collection's fields", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), SearchResultsTelemetryModule (upval)
		run({ 1, 3 }, {
			{ queryText = "obby" },
			{ queryText = "tycoon" },
			{ queryText = "horror" }
		}, {
			collectionPosition = 2,
			collectionId = 77,
			collectionComponentType = "Chip"
		})
		run({ 1 }, { { queryText = "obby" } }, { collectionPosition = 1, collectionId = "a" })
		ExpectFunction(#v1.recorded.telemetry).toBe(2)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(SearchResultsTelemetryModule.queryImpressionsConfig().eventName)
		ExpectFunction(v1.recorded.telemetry[1].data.eventContext).toBe("SearchPage")
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({
			absPositions = "1,3",
			queryTexts = "obby,horror",
			sortPos = 2,
			sortId = "77",
			componentType = "Chip"
		})
		ExpectFunction(v1.recorded.telemetry[2].data.customFields.componentType).toBe("Pill")
	end)
	ItFunction("SHOULD report missing collection data or an item, and send nothing without impressions", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run({ 1 }, { { queryText = "obby" } }, nil)
		run({ 2 }, { { queryText = "obby" } }, { collectionPosition = 1, collectionId = 1 })
		run({}, { { queryText = "obby" } }, { collectionPosition = 1, collectionId = 1 })
		ExpectFunction(#FnResult.mock.calls).toBe(2)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe("FailedToLogQueryImpressions")
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
end)