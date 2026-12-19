local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local Parent = SearchAutocomplete.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: Parent (copy)
	return require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture).decode
end)
local SuggestionsFixtureModule = require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local SearchAutocompleteRequestsModule = require(SearchAutocomplete.Generated.SearchAutocompleteRequests)
local SearchAutocompleteTelemetryModule = require(SearchAutocomplete.Generated.SearchAutocompleteTelemetry)
local SearchQueryStateStoreModule = require(Parent.SearchHeaderWidget.Generated.StateStores.SearchQueryStateStore)
local CreateAutocompleteFetchMemoryModule = require(SearchAutocomplete.createAutocompleteFetchMemory)
local StartAutocompleteFetchModule = require(SearchAutocomplete.startAutocompleteFetch)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local config = {
	search_query = "obby",
	suggestion_type = "SUGGESTION_TYPE_QUERY"
}

local function createScope()
	-- upvalues: SignalsModule (copy), List (copy)
	local List1 = {}
	local config = {
		effect = function(p1)
			-- upvalues: List1 (copy), SignalsModule (upval)
			table.insert(List1, SignalsModule.createEffect(p1))
		end,
		onDispose = function(p1)
			-- upvalues: List1 (copy)
			table.insert(List1, p1)
		end
	}
	
	local function finish()
		-- upvalues: List1 (copy)
		for i = #List1, 1, -1 do
			List1[i]()
		end
		table.clear(List1)
	end
	
	table.insert(List, finish)
	
	return config, finish
end

local Definitions = SearchAutocompleteRequestsModule.definitions
local Text = string.gsub(assert(string.match(Definitions.SearchAutocomplete.path, "^(.*){prefix}$"), "path ends in {prefix}"), "%p", "%%%0") .. "([^/]*)$"

local function autocompleteRequests(p1)
	-- upvalues: Text (copy)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "transport" then
			local Match: string? = string.match(call.arguments[1].url, Text)
			
			if Match ~= nil then
				table.insert(List, Match)
			end
		end
	end
	return List
end

local function templateRequestCount(p2): number
	-- upvalues: Definitions (copy)
	local Count = 0
	
	for _, call in p2.calls do
		if call.hostInterface == "transport" and string.find(call.arguments[1].url, Definitions.GetSduiTemplates.path, 1, true) then
			Count += 1
		end
	end
	return Count
end

local function autocompleteEvents(p3)
	-- upvalues: SearchAutocompleteTelemetryModule (copy)
	local List = {}
	
	for _, value in p3.recorded.telemetry do
		if value.config.eventName == SearchAutocompleteTelemetryModule.eventNames.searchAutocomplete then
			table.insert(List, assert(value.data, "event has data").customFields)
		end
	end
	return List
end

local function _()
	-- upvalues: SearchQueryStateStoreModule (copy)
	local GetResult = SearchQueryStateStoreModule.get()
	GetResult.setFocusCount(GetResult.getFocusCount(false) + 1)
end

DescribeFunction("startAutocompleteFetch", function()
	-- upvalues: CreateAutocompleteFetchMemoryModule (copy), Callback (copy), SuggestionsFixtureModule (copy), config (copy), createScope (copy), StartAutocompleteFetchModule (copy), ItFunction (copy), HostFlagsModule (copy), SearchQueryStateStoreModule (copy), ExpectFunction (copy), autocompleteRequests (copy), autocompleteEvents (copy), templateRequestCount (copy), CountNodesModule (copy)
	local function open()
		-- upvalues: CreateAutocompleteFetchMemoryModule (upval), Callback (upval), SuggestionsFixtureModule (upval), config (upval), createScope (upval), StartAutocompleteFetchModule (upval)
		local AutocompleteFetchMemoryModule = CreateAutocompleteFetchMemoryModule()
		local CallbackResult = Callback()
		SuggestionsFixtureModule.install(CallbackResult)
		SuggestionsFixtureModule.hold("warm", { config })
		CallbackResult.navigation.navigate("SearchLandingPage")
		local Scope, Scope2 = createScope()
		StartAutocompleteFetchModule(Scope, "Games", AutocompleteFetchMemoryModule)
		
		return CallbackResult, Scope2, AutocompleteFetchMemoryModule
	end
	
	ItFunction("SHOULD fetch the autocomplete only after the debounce flag", function()
		-- upvalues: open (copy), HostFlagsModule (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult = open()
		local FIntLuaAppSearchAutocompleteDebounceMsRatio = HostFlagsModule().FIntLuaAppSearchAutocompleteDebounceMs / 1000
		SearchQueryStateStoreModule.get().setPrefix("ob")
		OpenResult.advance(FIntLuaAppSearchAutocompleteDebounceMsRatio - 0.001)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).toBeNil()
		OpenResult.advance(0.002)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).toBe(2)
		OpenResult.takeReportedErrors()
	end)
	ItFunction("SHOULD drop the fetch of a prefix that is no longer current", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult = open()
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setPrefix("ob")
		OpenResult.advance(0.06)
		GetResult.setPrefix("obb")
		OpenResult.advance(0.06)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).toBeNil()
		OpenResult.advance(0.06)
		local AutocompleteRequestsResult = autocompleteRequests(OpenResult)
		ExpectFunction(table.find(AutocompleteRequestsResult, "ob")).toBeNil()
		ExpectFunction(table.find(AutocompleteRequestsResult, "obb")).never.toBeNil()
		OpenResult.takeReportedErrors()
	end)
	ItFunction("SHOULD cancel the debounce timer when the scope ends", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult, OpenResult2 = open()
		SearchQueryStateStoreModule.get().setPrefix("ob")
		OpenResult2()
		OpenResult.advance(1)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).toBeNil()
	end)
	ItFunction("SHOULD cancel the debounce timer when the prefix empties", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult = open()
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setPrefix("ob")
		GetResult.setPrefix("")
		OpenResult.advance(1)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).toBeNil()
	end)
	ItFunction("SHOULD report a cached key's autocomplete event immediately and not fetch it again", function()
		-- upvalues: open (copy), SuggestionsFixtureModule (upval), config (upval), SearchQueryStateStoreModule (upval), autocompleteEvents (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult = open()
		SuggestionsFixtureModule.hold("ob", { config })
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setFocusCount(GetResult.getFocusCount(false) + 1)
		SearchQueryStateStoreModule.get().setPrefix("ob")
		local AutocompleteEventsResult = autocompleteEvents(OpenResult)
		ExpectFunction(#AutocompleteEventsResult).toBe(1)
		ExpectFunction(AutocompleteEventsResult[1].kwd).toBe("ob")
		ExpectFunction(AutocompleteEventsResult[1].fromLocalCache).toBe(true)
		local Count = #autocompleteRequests(OpenResult)
		OpenResult.advance(1)
		ExpectFunction(#autocompleteRequests(OpenResult)).toBe(Count)
	end)
	ItFunction("SHOULD NOT report a cached key's event before the field was focused", function()
		-- upvalues: open (copy), SuggestionsFixtureModule (upval), config (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteEvents (upval)
		local OpenResult = open()
		SuggestionsFixtureModule.hold("ob", { config })
		SearchQueryStateStoreModule.get().setPrefix("ob")
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(0)
	end)
	ItFunction("SHOULD report one autocomplete event per distinct prefix", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), SuggestionsFixtureModule (upval), config (upval), ExpectFunction (upval), autocompleteEvents (upval)
		local OpenResult = open()
		local GetResult = SearchQueryStateStoreModule.get()
		SuggestionsFixtureModule.hold("ob", { config })
		SuggestionsFixtureModule.hold("obb", { config })
		local GetResult1 = SearchQueryStateStoreModule.get()
		GetResult1.setFocusCount(GetResult1.getFocusCount(false) + 1)
		GetResult.setPrefix("ob")
		GetResult.setPrefix("ob")
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(1)
		GetResult.setPrefix("obb")
		local AutocompleteEventsResult = autocompleteEvents(OpenResult)
		ExpectFunction(#AutocompleteEventsResult).toBe(2)
		ExpectFunction(AutocompleteEventsResult[2].kwd).toBe("obb")
	end)
	ItFunction("SHOULD prewarm the autocomplete templates when the field gains focus", function()
		-- upvalues: Callback (upval), SuggestionsFixtureModule (upval), createScope (upval), StartAutocompleteFetchModule (upval), CreateAutocompleteFetchMemoryModule (upval), ExpectFunction (upval), templateRequestCount (upval), SearchQueryStateStoreModule (upval)
		local CallbackResult = Callback()
		SuggestionsFixtureModule.install(CallbackResult)
		CallbackResult.navigation.navigate("SearchLandingPage")
		StartAutocompleteFetchModule(createScope(), "Games", CreateAutocompleteFetchMemoryModule())
		ExpectFunction((templateRequestCount(CallbackResult))).toBe(0)
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setFocusCount(GetResult.getFocusCount(false) + 1)
		ExpectFunction((templateRequestCount(CallbackResult))).toBeGreaterThan(0)
		CallbackResult.takeReportedErrors()
	end)
	ItFunction("SHOULD cost one timer and no new reactive node per keystroke, and one fetch after the debounce", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), CountNodesModule (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult = open()
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setPrefix("o")
		local Count = 0
		local DelayFunction = OpenResult.clock.delay
		
		function OpenResult.clock.delay(...)
			-- upvalues: Count (ref), DelayFunction (copy)
			Count += 1
			
			return DelayFunction(...)
		end
		
		ExpectFunction((CountNodesModule(function()
			-- upvalues: GetResult (copy)
			GetResult.setPrefix("ob")
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(Count).toBe(1)
		OpenResult.advance(1)
		local AutocompleteRequestsResult = autocompleteRequests(OpenResult)
		ExpectFunction(#AutocompleteRequestsResult).toBe(2)
		ExpectFunction(AutocompleteRequestsResult[2]).toBe("ob")
		OpenResult.takeReportedErrors()
	end)
	ItFunction("SHOULD report an uncached prefix's event when its fetch answers", function()
		-- upvalues: open (copy), SuggestionsFixtureModule (upval), config (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteEvents (upval)
		local OpenResult = open()
		SuggestionsFixtureModule.answer("ob", { config })
		SearchQueryStateStoreModule.get().setPrefix("ob")
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(0)
		OpenResult.advance(1)
		local AutocompleteEventsResult = autocompleteEvents(OpenResult)
		ExpectFunction(#AutocompleteEventsResult).toBe(1)
		ExpectFunction(AutocompleteEventsResult[1].kwd).toBe("ob")
		ExpectFunction(AutocompleteEventsResult[1].fromLocalCache).toBe(false)
	end)
	ItFunction("SHOULD send no event for a prefix typed over or cut off by the scope ending", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), SuggestionsFixtureModule (upval), config (upval), HostFlagsModule (upval), ExpectFunction (upval), autocompleteEvents (upval)
		local OpenResult, OpenResult2 = open()
		local GetResult = SearchQueryStateStoreModule.get()
		SuggestionsFixtureModule.answer("ob", { config })
		SuggestionsFixtureModule.answer("obb", { config })
		GetResult.setPrefix("ob")
		OpenResult.advance(HostFlagsModule().FIntLuaAppSearchAutocompleteDebounceMs / 1000 - 0.01)
		GetResult.setPrefix("obb")
		OpenResult2()
		OpenResult.advance(1)
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(0)
	end)
	ItFunction("SHOULD NOT repeat an event or the prewarm when the scope restarts in the same open", function()
		-- upvalues: open (copy), SuggestionsFixtureModule (upval), config (upval), SearchQueryStateStoreModule (upval), ExpectFunction (upval), autocompleteEvents (upval), templateRequestCount (upval), createScope (upval), StartAutocompleteFetchModule (upval)
		local OpenResult, OpenResult2, OpenResult3 = open()
		SuggestionsFixtureModule.hold("ob", { config })
		local GetResult = SearchQueryStateStoreModule.get()
		GetResult.setFocusCount(GetResult.getFocusCount(false) + 1)
		SearchQueryStateStoreModule.get().setPrefix("ob")
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(1)
		OpenResult2()
		local TemplateRequestCountResult = templateRequestCount(OpenResult)
		StartAutocompleteFetchModule(createScope(), "Games", OpenResult3)
		OpenResult.advance(1)
		ExpectFunction(#autocompleteEvents(OpenResult)).toBe(1)
		ExpectFunction((templateRequestCount(OpenResult))).toBe(TemplateRequestCountResult)
	end)
	ItFunction("SHOULD fetch a prefix whose debounce was cut off once the scope restarts", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), StartAutocompleteFetchModule (upval), createScope (upval), ExpectFunction (upval), autocompleteRequests (upval)
		local OpenResult, OpenResult2, OpenResult3 = open()
		SearchQueryStateStoreModule.get().setPrefix("ob")
		OpenResult2()
		StartAutocompleteFetchModule(createScope(), "Games", OpenResult3)
		OpenResult.advance(1)
		ExpectFunction(table.find(autocompleteRequests(OpenResult), "ob")).never.toBeNil()
		OpenResult.takeReportedErrors()
	end)
	ItFunction("SHOULD cost no new reactive node per keystroke while the field is focused", function()
		-- upvalues: open (copy), SearchQueryStateStoreModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		local OpenResult = open()
		local GetResult = SearchQueryStateStoreModule.get()
		local GetResult1 = SearchQueryStateStoreModule.get()
		GetResult1.setFocusCount(GetResult1.getFocusCount(false) + 1)
		GetResult.setPrefix("o")
		ExpectFunction((CountNodesModule(function()
			-- upvalues: GetResult (copy)
			GetResult.setPrefix("ob")
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		OpenResult.advance(1)
		OpenResult.takeReportedErrors()
	end)
end)