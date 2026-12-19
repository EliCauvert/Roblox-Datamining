local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: Parent (copy)
	return require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture).decode
end)
local SuggestionsFixtureModule = require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchAutocompleteTelemetryModule = require(SearchAutocomplete.Generated.SearchAutocompleteTelemetry)
local SearchConfirmStateStoreModule = require(SearchAutocomplete.Generated.StateStores.SearchConfirmStateStore)
local SduiOpenSearchResultsWithQueryActionModule = require(SearchAutocomplete.Generated.Actions.SduiOpenSearchResultsWithQueryAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil
local T = nil

local function run(ActionParams, AnalyticsData)
	-- upvalues: FnResult (ref), TelemetrySinkCheckModule (copy), SduiOpenSearchResultsWithQueryActionModule (copy)
	local config = {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}
	local config1 = {
		actionType = "OpenSearchResultsWithQuery",
		actionParams = ActionParams
	}
	local config2 = { analyticsData = AnalyticsData }
	TelemetrySinkCheckModule.markInput()
	SduiOpenSearchResultsWithQueryActionModule.handler(config1, config2, config)
	SduiOpenSearchResultsWithQueryActionModule.telemetryHandler(config1, config2, config)
end

local function openedSurfaces()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(List, call.arguments[1].routeParameters.surface)
		end
	end
	return List
end

local function holdSuggestions(p1, List)
	-- upvalues: SuggestionsFixtureModule (copy)
	local List1 = {}
	
	for Position, Search_query in List do
		table.insert(List1, {
			suggestion_type = "SUGGESTION_TYPE_QUERY",
			search_query = Search_query,
			position = Position
		})
	end
	SuggestionsFixtureModule.hold(p1, List1)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy), SuggestionsFixtureModule (copy), T (ref), SearchConfirmStateStoreModule (copy)
	v1 = Callback()
	FnResult = Jest.fn()
	SuggestionsFixtureModule.install(v1)
	T = {}
	
	local function fill(...)
		-- upvalues: T (upval)
		table.insert(T, { ... })
	end
	
	SearchConfirmStateStoreModule.get().setFill(function()
		-- upvalues: fill (copy)
		return fill
	end)
end)
DescribeFunction("OpenSearchResultsWithQuery", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), openedSurfaces (copy), v1 (ref), T (ref), SearchAutocompleteTelemetryModule (copy), SearchConfirmStateStoreModule (copy), holdSuggestions (copy)
	ItFunction("SHOULD report an invalid query or search type and open and send nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), openedSurfaces (upval), v1 (upval)
		run({ searchQuery = "" })
		run({ searchQuery = "obby", searchType = "Catalog" })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "OpenSearchResultsWithQuery",
					message = "Invalid or missing searchQuery",
					propName = "searchQuery"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "OpenSearchResultsWithQuery",
					message = "Invalid, unknown, or unsupported searchType",
					propName = "searchType"
				},
				"Home"
			}
		})
		ExpectFunction((openedSurfaces())).toEqual({})
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD call the SearchConfirm hook for a plain query with no prefix and position 0", function()
		-- upvalues: run (upval), ExpectFunction (upval), T (upval), openedSurfaces (upval)
		run({ searchQuery = "obby" })
		ExpectFunction(T).toEqual({ { "obby", "TopResults", "", 0 } })
		ExpectFunction((openedSurfaces())).toEqual({})
	end)
	ItFunction("SHOULD send the deeplink event with the query and TopResults by default", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), SearchAutocompleteTelemetryModule (upval)
		run({ searchQuery = "obby" })
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(SearchAutocompleteTelemetryModule.openSearchResultsWithQueryDeeplinkConfig().eventName)
		ExpectFunction(v1.recorded.telemetry[1].data.eventContext).toBe("Home")
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual({ kwd = "obby", searchType = "TopResults" })
	end)
	ItFunction("SHOULD log a warning and open nothing WHEN no SearchConfirm hook is set", function()
		-- upvalues: SearchConfirmStateStoreModule (upval), run (upval), ExpectFunction (upval), v1 (upval), openedSurfaces (upval)
		SearchConfirmStateStoreModule.get().setFill(nil)
		run({ searchQuery = "obby" })
		ExpectFunction(#v1.recorded.logs).toBe(1)
		ExpectFunction(v1.recorded.logs[1].level).toBe("Warning")
		ExpectFunction((openedSurfaces())).toEqual({})
	end)
	ItFunction("SHOULD confirm an autocomplete suggestion with its prefix and position WHEN it is still held", function()
		-- upvalues: holdSuggestions (upval), run (upval), ExpectFunction (upval), T (upval), v1 (upval), SearchAutocompleteTelemetryModule (upval)
		holdSuggestions("ob", { "obby", "obby classic" })
		run({
			searchQuery = "obby classic",
			isAutocompleteSuggestion = true
		}, { prefix = "ob", position = 2 })
		ExpectFunction(T).toEqual({ { "obby classic", "TopResults", "ob", 2 } })
		
		for _, value in v1.recorded.telemetry do
			ExpectFunction(value.config.eventName).never.toBe(SearchAutocompleteTelemetryModule.openSearchResultsWithQueryDeeplinkConfig().eventName)
		end
	end)
	ItFunction("SHOULD confirm nothing for a suggestion that is stale or lacks its prefix and position", function()
		-- upvalues: holdSuggestions (upval), run (upval), ExpectFunction (upval), T (upval)
		holdSuggestions("ob", { "obby", "obby classic" })
		local ActionParams = { searchQuery = "obby", isAutocompleteSuggestion = true }
		run(ActionParams)
		run(ActionParams, { prefix = "oby", position = 1 })
		run(ActionParams, { prefix = "ob", position = 3 })
		run(ActionParams, { prefix = "ob", position = 2 })
		ExpectFunction(T).toEqual({})
		run(ActionParams, { prefix = "ob", position = 1 })
		ExpectFunction(T).toEqual({ { "obby", "TopResults", "ob", 1 } })
	end)
end)