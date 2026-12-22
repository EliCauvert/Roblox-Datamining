local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local SearchHeaderWidgetViewModelModule = require(Components.SearchHeaderWidget.SearchHeaderWidgetViewModel)
local SearchTelemetryModule = require(Components.Parent.Generated.SearchTelemetry)
local SearchHeaderWidgetExperimentsModule = require(Components.Parent.Generated.SearchHeaderWidgetExperiments)
local SearchQueryStateStoreModule = require(Components.Parent.Generated.StateStores.SearchQueryStateStore)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Effects = {}

local function _()
	-- upvalues: Effects (copy), SignalsModule (copy)
	return {
		effect = function(p1)
			-- upvalues: Effects (upval), SignalsModule (upval)
			table.insert(Effects, SignalsModule.createEffect(p1))
		end
	}
end

AfterEachFunction(function()
	-- upvalues: Effects (copy)
	for i = #Effects, 1, -1 do
		Effects[i]()
	end
	table.clear(Effects)
end)

local _ = function(FFlagLuaAppSduiSearchAutocompleteIxpEnabled)
	-- upvalues: DefaultHostFlagsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLuaAppSduiSearchAutocompleteIxpEnabled = FFlagLuaAppSduiSearchAutocompleteIxpEnabled
	
	return DefaultHostFlagsModuleResult
end

local function prefixOf()
	-- upvalues: SearchQueryStateStoreModule (copy)
	return SearchQueryStateStoreModule.get().getPrefix(false)
end

local function eventsNamed(p1, SearchTextTrim)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == SearchTextTrim then
			table.insert(List, assert(value.data, "event has data").customFields)
		end
	end
	return List
end

local function makeContext(p2)
	-- upvalues: Effects (copy), SignalsModule (copy)
	return {
		effect = function(p3)
			-- upvalues: Effects (upval), SignalsModule (upval)
			table.insert(Effects, SignalsModule.createEffect(p3))
		end,
		scope = {
			effect = function(p3)
				-- upvalues: Effects (upval), SignalsModule (upval)
				table.insert(Effects, SignalsModule.createEffect(p3))
			end
		},
		whileAttached = function(Callback: (any) -> ())
			-- upvalues: Effects (upval), SignalsModule (upval)
			Callback({
				effect = function(p3)
					-- upvalues: Effects (upval), SignalsModule (upval)
					table.insert(Effects, SignalsModule.createEffect(p3))
				end
			})
		end,
		inputs = function()
			-- upvalues: p2 (copy)
			return {
				form = function()
					-- upvalues: p2 (upval)
					return p2
				end
			}
		end,
		input = {
			form = function()
				-- upvalues: p2 (copy)
				return function()
					-- upvalues: p2 (upval)
					return p2
				end
			end
		}
	}
end

DescribeFunction("SearchHeaderWidget ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), SearchHeaderWidgetViewModelModule (copy), makeContext (copy), ExpectFunction (copy), NavigationTelemetryModule (copy), DefaultHostFlagsModule (copy), SearchTelemetryModule (copy), DescribeFunction (copy), prefixOf (copy), HostFlagsModule (copy), SearchQueryStateStoreModule (copy), eventsNamed (copy), SearchHeaderWidgetExperimentsModule (copy), CountNodesModule (copy)
	ItFunction("logs the click for the live page and navigates to SearchLandingPage", function()
		-- upvalues: Callback (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), NavigationTelemetryModule (upval)
		local CallbackResult = Callback()
		CallbackResult.navigation.navigate("Home")
		SearchHeaderWidgetViewModelModule((makeContext("icon"))).onActivated()
		local TelemetryEntry = CallbackResult.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(NavigationTelemetryModule.eventNames.buttonClick)
		local ClickHasData = assert(TelemetryEntry.data, "click has data")
		ExpectFunction(ClickHasData.eventContext).toBe("Home")
		ExpectFunction(ClickHasData.customFields).toEqual({ btn = "search" })
		ExpectFunction(CallbackResult.recorded.navigations[2]).toEqual({
			method = "navigate",
			route = "SearchLandingPage",
			routeParameters = { initialSearchText = "", searchType = "Games" }
		})
	end)
	ItFunction("opens the layer on focus", function()
		-- upvalues: Callback (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local SearchHeaderWidgetViewModelModuleResult = SearchHeaderWidgetViewModelModule((makeContext("inline")))
		ExpectFunction(SearchHeaderWidgetViewModelModuleResult.isWide(false)).toBe(true)
		SearchHeaderWidgetViewModelModuleResult.onFocusGained()
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "SearchLandingPage",
				routeParameters = { initialSearchText = "", searchType = "Games" }
			}
		})
	end)
	ItFunction("SHOULD start empty when the layer reopens by navigation after text was typed", function()
		-- upvalues: Callback (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.navigation.navigate("Home")
		local SearchHeaderWidgetViewModelModuleResult = SearchHeaderWidgetViewModelModule((makeContext("inline")))
		CallbackResult.navigation.navigate("SearchLandingPage")
		SearchHeaderWidgetViewModelModuleResult.onTextChanged("cat")
		CallbackResult.navigation.navigate("Home")
		CallbackResult.navigation.navigate("SearchLandingPage")
		ExpectFunction(SearchHeaderWidgetViewModelModuleResult.text(false)).toBe("")
	end)
	ItFunction("logs open on focus and searchClear on clear, and clears the text when the layer closes", function()
		-- upvalues: Callback (upval), DefaultHostFlagsModule (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval), ExpectFunction (upval), SearchTelemetryModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLuaAppSduiSearchAutocompleteIxpEnabled = false
		local CallbackResult = Callback({ flags = DefaultHostFlagsModuleResult })
		CallbackResult.navigation.navigate("Home")
		local SearchHeaderWidgetViewModelModuleResult = SearchHeaderWidgetViewModelModule((makeContext("inline")))
		SearchHeaderWidgetViewModelModuleResult.onFocused()
		ExpectFunction(#CallbackResult.recorded.exposures).toBe(2)
		CallbackResult.navigation.navigate("SearchLandingPage")
		SearchHeaderWidgetViewModelModuleResult.onTextChanged("cat")
		ExpectFunction(SearchHeaderWidgetViewModelModuleResult.text(false)).toBe("cat")
		SearchHeaderWidgetViewModelModuleResult.onTextChanged("")
		SearchHeaderWidgetViewModelModuleResult.onTextChanged("dog")
		local List = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			table.insert(List, {
				name = value.config.eventName,
				fields = assert(assert(value.data, "event has data").customFields, "event has customFields")
			})
		end
		ExpectFunction(List[1].fields.act).toBe("open")
		local v1 = nil
		
		for _, value1 in List do
			if value1.name == SearchTelemetryModule.eventNames.searchClear then
				v1 = value1
			end
		end
		ExpectFunction(assert(v1, "searchClear logged").fields.kwd).toBe("cat")
		ExpectFunction(v1.fields.searchType).toBe("Games")
		CallbackResult.navigation.navigate("Home")
		ExpectFunction(SearchHeaderWidgetViewModelModuleResult.text(false)).toBe("")
	end)
	DescribeFunction("autocomplete prefix", function()
		-- upvalues: Callback (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval), ItFunction (upval), ExpectFunction (upval), prefixOf (upval), HostFlagsModule (upval), SearchQueryStateStoreModule (upval), eventsNamed (upval), SearchTelemetryModule (upval), DefaultHostFlagsModule (upval), SearchHeaderWidgetExperimentsModule (upval), CountNodesModule (upval)
		local function openField(Flags)
			-- upvalues: Callback (upval), SearchHeaderWidgetViewModelModule (upval), makeContext (upval)
			local CallbackResult = Callback(if Flags then { flags = Flags } else nil)
			CallbackResult.navigation.navigate("SearchLandingPage")
			
			return CallbackResult, SearchHeaderWidgetViewModelModule((makeContext("inline")))
		end
		
		ItFunction("SHOULD write the lowercased prefix without U+FFFC, with whitespace collapsed and trimmed, to the SearchQuery store", function()
			-- upvalues: openField (copy), ExpectFunction (upval), prefixOf (upval)
			local _, OpenFieldResult2 = openField()
			OpenFieldResult2.onTextChanged("  Cat￼   DOG \t Run  ")
			ExpectFunction(prefixOf()).toBe("cat dog run")
		end)
		ItFunction("SHOULD keep the old prefix when the new one is longer than the max length flag", function()
			-- upvalues: openField (copy), HostFlagsModule (upval), ExpectFunction (upval), prefixOf (upval)
			local _, OpenFieldResult2 = openField()
			local FIntLuaAppAutocompleteSearchTextMaxLen: number = HostFlagsModule().FIntLuaAppAutocompleteSearchTextMaxLen
			OpenFieldResult2.onTextChanged(string.rep("a", FIntLuaAppAutocompleteSearchTextMaxLen))
			ExpectFunction(prefixOf()).toBe(string.rep("a", FIntLuaAppAutocompleteSearchTextMaxLen))
			OpenFieldResult2.onTextChanged(string.rep("a", FIntLuaAppAutocompleteSearchTextMaxLen + 1))
			ExpectFunction(prefixOf()).toBe(string.rep("a", FIntLuaAppAutocompleteSearchTextMaxLen))
		end)
		ItFunction("SHOULD flag raw text in the SearchQuery store even when it has no prefix", function()
			-- upvalues: openField (copy), SearchQueryStateStoreModule (upval), ExpectFunction (upval), prefixOf (upval), HostFlagsModule (upval)
			local _, OpenFieldResult2 = openField()
			local GetResult = SearchQueryStateStoreModule.get()
			ExpectFunction(GetResult.getHasText(false)).toBe(false)
			OpenFieldResult2.onTextChanged("   ")
			ExpectFunction(GetResult.getHasText(false)).toBe(true)
			ExpectFunction(prefixOf()).toBe("")
			OpenFieldResult2.onTextChanged(string.rep("a", HostFlagsModule().FIntLuaAppAutocompleteSearchTextMaxLen + 1))
			ExpectFunction(GetResult.getHasText(false)).toBe(true)
			ExpectFunction(prefixOf()).toBe("")
			OpenFieldResult2.onTextChanged("")
			ExpectFunction(GetResult.getHasText(false)).toBe(false)
		end)
		ItFunction("SHOULD log searchTextTrim when the focused text gets shorter", function()
			-- upvalues: openField (copy), eventsNamed (upval), SearchTelemetryModule (upval), ExpectFunction (upval)
			local OpenFieldResult, OpenFieldResult2 = openField()
			OpenFieldResult2.onFocused()
			OpenFieldResult2.onTextChanged("cat")
			OpenFieldResult2.onTextChanged("ca")
			local EventsNamedResult = eventsNamed(OpenFieldResult, SearchTelemetryModule.eventNames.searchTextTrim)
			ExpectFunction(#EventsNamedResult).toBe(1)
			ExpectFunction(EventsNamedResult[1].kwd).toBe("cat")
			ExpectFunction(EventsNamedResult[1].resultingKwd).toBe("ca")
			ExpectFunction(EventsNamedResult[1].searchType).toBe("Games")
		end)
		ItFunction("SHOULD NOT log searchTextTrim when the field is not focused or the text grew", function()
			-- upvalues: openField (copy), ExpectFunction (upval), eventsNamed (upval), SearchTelemetryModule (upval)
			local OpenFieldResult, OpenFieldResult2 = openField()
			OpenFieldResult2.onTextChanged("cat")
			OpenFieldResult2.onTextChanged("ca")
			OpenFieldResult2.onFocused()
			OpenFieldResult2.onTextChanged("cap")
			ExpectFunction(#eventsNamed(OpenFieldResult, SearchTelemetryModule.eventNames.searchTextTrim)).toBe(0)
		end)
		ItFunction("SHOULD expose the autocomplete layer once per open when the flag is on", function()
			-- upvalues: openField (copy), DefaultHostFlagsModule (upval), SearchHeaderWidgetExperimentsModule (upval), ExpectFunction (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagLuaAppSduiSearchAutocompleteIxpEnabled = true
			local OpenFieldResult, OpenFieldResult2 = openField(DefaultHostFlagsModuleResult)
			
			local function _(): number
				-- upvalues: OpenFieldResult (copy), SearchHeaderWidgetExperimentsModule (upval)
				local Count = 0
				
				for _, exposure in OpenFieldResult.recorded.exposures do
					if exposure.layer == SearchHeaderWidgetExperimentsModule.AutocompleteSdui.layer then
						Count += 1
					end
				end
				return Count
			end
			
			OpenFieldResult2.onFocused()
			OpenFieldResult2.onFocused()
			local Count = 0
			
			for _, exposure in OpenFieldResult.recorded.exposures do
				if exposure.layer == SearchHeaderWidgetExperimentsModule.AutocompleteSdui.layer then
					Count += 1
				end
			end
			ExpectFunction(Count).toBe(1)
			OpenFieldResult.navigation.navigate("Home")
			OpenFieldResult.navigation.navigate("SearchLandingPage")
			OpenFieldResult2.onFocused()
			local Count1 = 0
			
			for _, exposure1 in OpenFieldResult.recorded.exposures do
				if exposure1.layer == SearchHeaderWidgetExperimentsModule.AutocompleteSdui.layer then
					Count1 += 1
				end
			end
			ExpectFunction(Count1).toBe(2)
		end)
		ItFunction("SHOULD NOT expose the autocomplete layer when the flag is off", function()
			-- upvalues: openField (copy), DefaultHostFlagsModule (upval), ExpectFunction (upval), SearchHeaderWidgetExperimentsModule (upval)
			local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
			DefaultHostFlagsModuleResult.FFlagLuaAppSduiSearchAutocompleteIxpEnabled = false
			local OpenFieldResult, OpenFieldResult2 = openField(DefaultHostFlagsModuleResult)
			OpenFieldResult2.onFocused()
			
			for _, exposure in OpenFieldResult.recorded.exposures do
				ExpectFunction(exposure.layer).never.toBe(SearchHeaderWidgetExperimentsModule.AutocompleteSdui.layer)
			end
		end)
		ItFunction("SHOULD count each focus in the SearchQuery store and reset the count and the prefix when the layer closes", function()
			-- upvalues: openField (copy), SearchQueryStateStoreModule (upval), ExpectFunction (upval), prefixOf (upval)
			local OpenFieldResult, OpenFieldResult2 = openField()
			local GetResult = SearchQueryStateStoreModule.get()
			ExpectFunction(GetResult.getFocusCount(false)).toBe(0)
			OpenFieldResult2.onFocused()
			OpenFieldResult2.onFocused()
			ExpectFunction(GetResult.getFocusCount(false)).toBe(2)
			OpenFieldResult2.onTextChanged("ob")
			ExpectFunction(GetResult.getHasText(false)).toBe(true)
			OpenFieldResult.navigation.navigate("Home")
			ExpectFunction(GetResult.getFocusCount(false)).toBe(0)
			ExpectFunction(prefixOf()).toBe("")
			ExpectFunction(GetResult.getHasText(false)).toBe(false)
		end)
		ItFunction("SHOULD create no reactive node per keystroke", function()
			-- upvalues: openField (copy), CountNodesModule (upval), ExpectFunction (upval)
			local _, OpenFieldResult2 = openField()
			OpenFieldResult2.onTextChanged("o")
			ExpectFunction((CountNodesModule(function()
				-- upvalues: OpenFieldResult2 (copy)
				OpenFieldResult2.onTextChanged("ob")
			end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
		end)
	end)
end)