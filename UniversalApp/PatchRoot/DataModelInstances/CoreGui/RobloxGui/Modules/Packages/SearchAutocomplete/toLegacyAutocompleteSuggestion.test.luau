local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DiscoveryEventErrorTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.DiscoveryEventErrorTelemetry)
local EntryType = require(SearchAutocomplete.suggestionEventStrings).EntryType
local ToLegacyAutocompleteSuggestionModule = require(SearchAutocomplete.toLegacyAutocompleteSuggestion)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil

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

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("toLegacyAutocompleteSuggestion", function()
	-- upvalues: ItFunction (copy), ToLegacyAutocompleteSuggestionModule (copy), ExpectFunction (copy), EntryType (copy), v1 (ref), DiscoveryEventErrorTelemetryModule (copy)
	ItFunction("SHOULD map rich, query and trending rows, falling back to the query for a missing title", function()
		-- upvalues: ToLegacyAutocompleteSuggestionModule (upval), ExpectFunction (upval), EntryType (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction((ToLegacyAutocompleteSuggestionModule({
			prefix = "sta",
			algorithm_name = "ranking-v1",
			suggestions = {
				{
					search_query = "star games",
					suggestion_type = "SUGGESTION_TYPE_QUERY",
					position = 1
				},
				{
					search_query = "star quest",
					suggestion_type = "SUGGESTION_TYPE_RICH",
					canonical_title = "Star Quest",
					universe_id = "123",
					position = 2
				},
				{
					search_query = "star obby",
					suggestion_type = "SUGGESTION_TYPE_TRENDING_QUERY",
					position = 3
				},
				{
					search_query = "station",
					suggestion_type = "SUGGESTION_TYPE_RICH",
					universe_id = "456",
					position = 4
				}
			}
		}))).toEqual({
			prefix = "sta",
			algorithmName = "ranking-v1",
			entries = {
				{
					searchQuery = "star games",
					position = 1,
					type = EntryType.Keyword
				},
				{
					searchQuery = "star quest",
					canonicalTitle = "Star Quest",
					universeId = "123",
					position = 2,
					type = EntryType.Rich
				},
				{
					searchQuery = "star obby",
					position = 3,
					type = EntryType.Keyword
				},
				{
					searchQuery = "station",
					canonicalTitle = "station",
					universeId = "456",
					position = 4,
					type = EntryType.Rich
				}
			}
		})
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD keep an empty ranked list as an empty suggestion and stay silent for nil input", function()
		-- upvalues: ExpectFunction (upval), ToLegacyAutocompleteSuggestionModule (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction(ToLegacyAutocompleteSuggestionModule({ prefix = "sta", algorithm_name = "v1", suggestions = {} })).toEqual({ prefix = "sta", algorithmName = "v1", entries = {} })
		ExpectFunction(ToLegacyAutocompleteSuggestionModule(nil)).toBeNil()
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD return nil and report an error for an unsupported suggestion type", function()
		-- upvalues: ToLegacyAutocompleteSuggestionModule (upval), ExpectFunction (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction((ToLegacyAutocompleteSuggestionModule({
			prefix = "ob",
			suggestions = {
				{
					search_query = "obby",
					suggestion_type = "SUGGESTION_TYPE_UNKNOWN"
				}
			}
		}))).toBeNil()
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD return nil and report an error for a row without a search query", function()
		-- upvalues: ToLegacyAutocompleteSuggestionModule (upval), ExpectFunction (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction((ToLegacyAutocompleteSuggestionModule({
			prefix = "ob",
			suggestions = { { suggestion_type = "SUGGESTION_TYPE_QUERY" } }
		}))).toBeNil()
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD return nil and report one error for a missing or non-string prefix", function()
		-- upvalues: ExpectFunction (upval), ToLegacyAutocompleteSuggestionModule (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction(ToLegacyAutocompleteSuggestionModule({ suggestions = {} })).toBeNil()
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		ExpectFunction(ToLegacyAutocompleteSuggestionModule({ prefix = 5, suggestions = {} })).toBeNil()
		local Count1 = 0
		
		for _, value1 in v1.recorded.telemetry do
			if value1.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(2)
	end)
	ItFunction("SHOULD return nil and report one error for missing or non-table suggestions", function()
		-- upvalues: ExpectFunction (upval), ToLegacyAutocompleteSuggestionModule (upval), v1 (upval), DiscoveryEventErrorTelemetryModule (upval)
		ExpectFunction(ToLegacyAutocompleteSuggestionModule({ prefix = "ob" })).toBeNil()
		local Count = 0
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		ExpectFunction(ToLegacyAutocompleteSuggestionModule({ prefix = "ob", suggestions = "obby" })).toBeNil()
		local Count1 = 0
		
		for _, value1 in v1.recorded.telemetry do
			if value1.config.eventName == DiscoveryEventErrorTelemetryModule.eventNames.DiscoveryEventErrorLogger_ErrorDetails then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(2)
	end)
end)