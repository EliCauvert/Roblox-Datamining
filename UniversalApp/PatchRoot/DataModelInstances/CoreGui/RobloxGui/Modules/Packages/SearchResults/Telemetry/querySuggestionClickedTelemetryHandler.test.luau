local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)
local QuerySuggestionClickedTelemetryHandlerModule = require(SearchResults.Telemetry.querySuggestionClickedTelemetryHandler)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil

local function run(ActionParams, AnalyticsData)
	-- upvalues: TelemetrySinkCheckModule (copy), QuerySuggestionClickedTelemetryHandlerModule (copy)
	local config = { appPage = "SearchPage" }
	local config1 = {
		actionType = "OpenSearchResultsWithQuery",
		actionParams = ActionParams
	}
	local config2 = { analyticsData = AnalyticsData }
	TelemetrySinkCheckModule.markInput()
	QuerySuggestionClickedTelemetryHandlerModule(config1, config2, config)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("QuerySuggestionClicked", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), v1 (ref), SearchResultsTelemetryModule (copy)
	ItFunction("SHOULD send the click with the analytics' query text and positions", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), SearchResultsTelemetryModule (upval)
		run({ searchQuery = "from action" }, {
			queryText = "obby",
			itemPosition = 3,
			collectionPosition = "2",
			collectionId = 9
		})
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(SearchResultsTelemetryModule.querySuggestionClickedConfig().eventName)
		ExpectFunction(v1.recorded.telemetry[1].data.eventContext).toBe("SearchPage")
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({
			pos = 3,
			sortPos = 2,
			sortId = "9",
			queryText = "obby",
			componentType = "Pill"
		})
	end)
	ItFunction("SHOULD fall back to the action's searchQuery and send nothing without any", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval)
		run({ searchQuery = "obby" }, nil)
		ExpectFunction(v1.recorded.telemetry[1].data.customFields.queryText).toBe("obby")
		run({}, nil)
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
	end)
end)