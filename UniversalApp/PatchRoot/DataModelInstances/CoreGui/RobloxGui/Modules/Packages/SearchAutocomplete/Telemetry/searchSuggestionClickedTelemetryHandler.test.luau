local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: Parent (copy)
	return require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture).decode
end)
local SuggestionsFixtureModule = require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DiscoveryEventErrorTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.DiscoveryEventErrorTelemetry)
local SearchAutocompleteTelemetryModule = require(SearchAutocomplete.Generated.SearchAutocompleteTelemetry)
local SearchConfirmStateStoreModule = require(SearchAutocomplete.Generated.StateStores.SearchConfirmStateStore)
local SearchSuggestionClickedTelemetryHandlerModule = require(SearchAutocomplete.Telemetry.searchSuggestionClickedTelemetryHandler)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local v1 = nil

local function run(AnalyticsData, ConfigKey)
	-- upvalues: Jest (copy), TelemetrySinkCheckModule (copy), SearchSuggestionClickedTelemetryHandlerModule (copy)
	local FnResult = Jest.fn()
	local config = {
		appPage = "Home",
		configKey = ConfigKey,
		dependencies = { logger = { reportError = FnResult } }
	}
	local config1 = { analyticsData = AnalyticsData }
	TelemetrySinkCheckModule.markInput()
	SearchSuggestionClickedTelemetryHandlerModule(nil, config1, config)
	
	return FnResult
end

local function _(): number
	-- upvalues: v1 (ref), DiscoveryEventErrorTelemetryModule (copy)
	local Count = 0
	
	for _, value in v1.recorded.telemetry do
		if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
			Count += 1
		end
	end
	return Count
end

local function sentClicks()
	-- upvalues: v1 (ref), SearchAutocompleteTelemetryModule (copy)
	local List = {}
	
	for _, value in v1.recorded.telemetry do
		if value.config.eventName == SearchAutocompleteTelemetryModule.eventNames.searchSuggestionClicked then
			table.insert(List, value)
		end
	end
	return List
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), SuggestionsFixtureModule (copy), SearchConfirmStateStoreModule (copy)
	v1 = Callback()
	SuggestionsFixtureModule.install(v1)
	SearchConfirmStateStoreModule.get().setFill(function()
		return function() end
	end)
end)
local config = {
	search_query = "obby classic",
	suggestion_type = "SUGGESTION_TYPE_RICH",
	canonical_title = "Obby Classic"
}
local config1 = {
	search_query = "obby",
	suggestion_type = "SUGGESTION_TYPE_QUERY"
}
DescribeFunction("SearchSuggestionClicked", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), run (copy), SuggestionsFixtureModule (copy), config1 (copy), config (copy), sentClicks (copy), GetLocalizationStoreFunction (copy), SearchConfirmStateStoreModule (copy), v1 (ref), DiscoveryEventErrorTelemetryModule (copy)
	ItFunction("SHOULD report InvalidActionParams for a missing field", function()
		-- upvalues: ExpectFunction (upval), run (upval)
		ExpectFunction(run({ prefix = "ob", searchQuery = "obby" }, "SearchAutocomplete-en-us-ob").mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "SearchSuggestionClickedTelemetryHandler",
					message = "Expected string configKey, prefix and searchQuery and numeric position"
				},
				"Home"
			}
		})
		ExpectFunction(#run({ prefix = "ob", searchQuery = "obby", position = 1 }, nil).mock.calls).toBe(1)
	end)
	ItFunction("SHOULD report nothing for a complete suggestion", function()
		-- upvalues: ExpectFunction (upval), run (upval)
		ExpectFunction(#run({ prefix = "ob", searchQuery = "obby", position = 1 }, "SearchAutocomplete-en-us-ob").mock.calls).toBe(0)
	end)
	ItFunction("SHOULD send searchSuggestionClicked for a click on a suggestion still held for its prefix", function()
		-- upvalues: SuggestionsFixtureModule (upval), config1 (upval), config (upval), run (upval), sentClicks (upval), ExpectFunction (upval), GetLocalizationStoreFunction (upval)
		SuggestionsFixtureModule.hold("ob", { config1, config })
		run({
			prefix = "ob",
			searchQuery = "obby classic",
			position = 2
		}, "SearchAutocomplete-en-us-ob")
		local SentClicksResult = sentClicks()
		ExpectFunction(#SentClicksResult).toBe(1)
		ExpectFunction(SentClicksResult[1].data.eventContext).toBe("GameSearch")
		ExpectFunction(SentClicksResult[1].data.customFields).toEqual({
			kwd = "ob",
			searchType = "Games",
			suggestions = "obby|kwd,Obby Classic|rich",
			suggestionPosition = 2,
			suggestionClicked = "Obby Classic",
			suggestionType = "rich",
			maxResults = 2,
			locale = GetLocalizationStoreFunction().getLocaleId(false)
		})
	end)
	ItFunction("SHOULD send nothing for a stale click, and a fresh click after it still sends", function()
		-- upvalues: SuggestionsFixtureModule (upval), config1 (upval), config (upval), run (upval), ExpectFunction (upval), sentClicks (upval)
		SuggestionsFixtureModule.hold("ob", { config1, config })
		run({ prefix = "oby", searchQuery = "obby", position = 1 }, "SearchAutocomplete-en-us-ob")
		run({ prefix = "ob", searchQuery = "obby", position = 3 }, "SearchAutocomplete-en-us-ob")
		run({
			prefix = "ob",
			searchQuery = "obby classic",
			position = 1
		}, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(0)
		run({ prefix = "ob", searchQuery = "obby", position = 1 }, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(1)
	end)
	ItFunction("SHOULD send nothing while no page hosts the autocomplete, for another surface's key or for an empty keyword", function()
		-- upvalues: SuggestionsFixtureModule (upval), config1 (upval), config (upval), run (upval), SearchConfirmStateStoreModule (upval), ExpectFunction (upval), sentClicks (upval)
		SuggestionsFixtureModule.hold("ob", { config1, config })
		SuggestionsFixtureModule.hold("", { config1 })
		local AnalyticsData = { prefix = "ob", searchQuery = "obby", position = 1 }
		run(AnalyticsData, "Charts-en-us-ob")
		run({ prefix = "", searchQuery = "obby", position = 1 }, "SearchAutocomplete-en-us-")
		SearchConfirmStateStoreModule.get().setFill(nil)
		run(AnalyticsData, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(0)
		SearchConfirmStateStoreModule.get().setFill(function()
			return function() end
		end)
		run(AnalyticsData, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(1)
	end)
	ItFunction("SHOULD send nothing for a fresh click on data that cannot be converted", function()
		-- upvalues: SuggestionsFixtureModule (upval), run (upval), ExpectFunction (upval), sentClicks (upval)
		SuggestionsFixtureModule.hold("bad", {
			{
				search_query = "x",
				suggestion_type = "SUGGESTION_TYPE_UNKNOWN"
			}
		})
		run({ prefix = "bad", searchQuery = "x", position = 1 }, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(0)
	end)
	ItFunction("SHOULD report nothing for a stale click on a list that cannot be converted", function()
		-- upvalues: SuggestionsFixtureModule (upval), run (upval), ExpectFunction (upval), sentClicks (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		SuggestionsFixtureModule.hold("bad", {
			{
				search_query = "x",
				suggestion_type = "SUGGESTION_TYPE_UNKNOWN"
			}
		})
		run({ prefix = "bad", searchQuery = "y", position = 1 }, "SearchAutocomplete-en-us-ob")
		ExpectFunction(#sentClicks()).toBe(0)
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
	end)
end)