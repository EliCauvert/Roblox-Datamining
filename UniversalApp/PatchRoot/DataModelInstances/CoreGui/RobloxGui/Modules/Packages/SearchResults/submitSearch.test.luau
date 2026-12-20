local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local SearchTelemetryModule = require(Parent.SearchHeaderWidget.Generated.SearchTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchResultsExperimentsModule = require(SearchResults.Generated.SearchResultsExperiments)
local SearchTabRoutesModule = require(SearchResults.searchTabRoutes)
local SubmitSearchModule = require(SearchResults.submitSearch)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local Layer = SearchResultsExperimentsModule.SearchResultsPageUX.layer

local function _()
	-- upvalues: v1 (ref)
	return v1.recorded.navigations
end

local function searchEvents()
	-- upvalues: v1 (ref), SearchTelemetryModule (copy)
	local List = {}
	
	for _, value in v1.recorded.telemetry do
		if value.config.eventName == SearchTelemetryModule.eventNames.search then
			table.insert(List, value)
		end
	end
	return List
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), SessionsModule (copy)
	v1 = Callback()
	SessionsModule.OmniSearch.remove()
end)
DescribeFunction("submitSearch", function()
	-- upvalues: ItFunction (copy), SubmitSearchModule (copy), ExpectFunction (copy), v1 (ref), SessionsModule (copy), searchEvents (copy), SearchTabRoutesModule (copy), Layer (copy)
	ItFunction("SHOULD open the results container once with the route parameters and the subtab of the type", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval), SessionsModule (upval)
		SubmitSearchModule("cats", "Games")
		ExpectFunction(#v1.recorded.navigations).toBe(1)
		local Navigation = v1.recorded.navigations[1]
		ExpectFunction(Navigation.method).toBe("navigate")
		ExpectFunction(Navigation.route).toBe("SearchResultsContainer")
		local RouteParameters = Navigation.routeParameters
		ExpectFunction(RouteParameters.searchKeyword).toBe("cats")
		ExpectFunction(RouteParameters.searchType).toBe("Games")
		ExpectFunction(RouteParameters.subtab).toBe("SearchGamesPage")
		ExpectFunction((type(RouteParameters.searchUuid))).toBe("string")
		ExpectFunction(RouteParameters.searchUuid).never.toBe("")
		ExpectFunction(RouteParameters.globalSessionId).toBe(SessionsModule.OmniSearch.metadata.omniSearchUuid.get())
		ExpectFunction(RouteParameters.searchUuid).never.toBe(RouteParameters.globalSessionId)
	end)
	ItFunction("SHOULD mint one uuid per results tab and give the opened tab the submitted searchUuid", function()
		-- upvalues: SubmitSearchModule (upval), v1 (upval), ExpectFunction (upval)
		SubmitSearchModule("cats", "Games")
		SubmitSearchModule("cats", "Players")
		SubmitSearchModule("cats", "Auto")
		local RouteParameters = v1.recorded.navigations[1].routeParameters
		local RouteParameters1 = v1.recorded.navigations[2].routeParameters
		local RouteParameters2 = v1.recorded.navigations[3].routeParameters
		ExpectFunction(RouteParameters.gamesSearchUuid).toBe(RouteParameters.searchUuid)
		ExpectFunction(RouteParameters1.playersSearchUuid).toBe(RouteParameters1.searchUuid)
		ExpectFunction(RouteParameters2.topResultsSearchUuid).toBe(RouteParameters2.searchUuid)
		
		for _, value in { RouteParameters, RouteParameters1, RouteParameters2 } do
			local list = {
				value.topResultsSearchUuid,
				value.gamesSearchUuid,
				value.playersSearchUuid
			}
			ExpectFunction(list[1]).toBeTruthy()
			ExpectFunction(list[2]).toBeTruthy()
			ExpectFunction(list[3]).toBeTruthy()
			ExpectFunction(list[1]).never.toBe(list[2])
			ExpectFunction(list[1]).never.toBe(list[3])
			ExpectFunction(list[2]).never.toBe(list[3])
		end
	end)
	ItFunction("SHOULD give each search its own uuids", function()
		-- upvalues: SubmitSearchModule (upval), v1 (upval), ExpectFunction (upval)
		SubmitSearchModule("cats", "Games")
		SubmitSearchModule("cats", "Games")
		local RouteParameters = v1.recorded.navigations[1].routeParameters
		local RouteParameters1 = v1.recorded.navigations[2].routeParameters
		ExpectFunction(RouteParameters.searchUuid).never.toBe(RouteParameters1.searchUuid)
		ExpectFunction(RouteParameters.globalSessionId).never.toBe(RouteParameters1.globalSessionId)
	end)
	ItFunction("SHOULD turn an Auto search from a suggestion into Games and keep a typed Auto search", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval)
		SubmitSearchModule("cats", "Auto", "ca", 1)
		SubmitSearchModule("dogs", "Auto", "", 0)
		ExpectFunction(v1.recorded.navigations[1].routeParameters.searchType).toBe("Games")
		ExpectFunction(v1.recorded.navigations[2].routeParameters.searchType).toBe("Auto")
	end)
	ItFunction("SHOULD cut the keyword to 1950 bytes on a character boundary", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval)
		SubmitSearchModule(string.rep("a", 2000), "Games")
		SubmitSearchModule("a" .. string.rep("é", 1000), "Games")
		ExpectFunction(#v1.recorded.navigations[1].routeParameters.searchKeyword).toBe(1950)
		local SearchKeyword = v1.recorded.navigations[2].routeParameters.searchKeyword
		ExpectFunction(#SearchKeyword).toBe(1949)
		ExpectFunction((utf8.len(SearchKeyword))).toBe(975)
	end)
	ItFunction("SHOULD keep a keyword at the limit and an empty keyword, and still open the results", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval)
		SubmitSearchModule(string.rep("a", 1950), "Games")
		SubmitSearchModule("", "Games")
		ExpectFunction(#v1.recorded.navigations[1].routeParameters.searchKeyword).toBe(1950)
		ExpectFunction(v1.recorded.navigations[2].routeParameters.searchKeyword).toBe("")
	end)
	ItFunction("SHOULD open nothing for a search type that has no results tab", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval), SessionsModule (upval), searchEvents (upval)
		SubmitSearchModule("cats", "Catalog")
		SubmitSearchModule("cats", "Groups")
		SubmitSearchModule("cats", "Library")
		ExpectFunction(v1.recorded.navigations).toEqual({})
		ExpectFunction(SessionsModule.OmniSearch.exists()).toBe(false)
		ExpectFunction((searchEvents())).toEqual({})
		ExpectFunction(v1.recorded.exposures).toEqual({})
		ExpectFunction(#v1.recorded.logs).toBe(3)
		ExpectFunction(v1.recorded.logs[1].level).toBe("Warning")
	end)
	ItFunction("SHOULD end the autocomplete session and start the OmniSearch session with the search's metadata", function()
		-- upvalues: SessionsModule (upval), SubmitSearchModule (upval), v1 (upval), ExpectFunction (upval)
		SessionsModule.GameSearchAutocomplete.set()
		SubmitSearchModule("cats", "Players")
		local RouteParameters = v1.recorded.navigations[1].routeParameters
		ExpectFunction(SessionsModule.GameSearchAutocomplete.exists()).toBe(false)
		ExpectFunction(SessionsModule.OmniSearch.exists()).toBe(true)
		ExpectFunction(SessionsModule.OmniSearch.metadata.omniSearchUuid.get()).toBe(RouteParameters.globalSessionId)
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchKeyword.get()).toBe("cats")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("Players")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe(RouteParameters.searchUuid)
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchSourceEvent.get()).toBe("ConfirmSearch")
	end)
	ItFunction("SHOULD open the container on the view of the search type", function()
		-- upvalues: SearchTabRoutesModule (upval), SubmitSearchModule (upval), v1 (upval), ExpectFunction (upval)
		for i, value in SearchTabRoutesModule do
			SubmitSearchModule("cats", i)
			local Navigation = v1.recorded.navigations[#v1.recorded.navigations]
			ExpectFunction(Navigation.routeParameters.searchType).toBe(i)
			ExpectFunction(Navigation.routeParameters.subtab).toBe(value)
		end
		SubmitSearchModule("cats", "Auto", "ca", 1)
		ExpectFunction(v1.recorded.navigations[#v1.recorded.navigations].routeParameters.subtab).toBe(SearchTabRoutesModule.Games)
	end)
	ItFunction("SHOULD send the search event before the autocomplete session ends, as lua-apps does", function()
		-- upvalues: SessionsModule (upval), v1 (upval), SubmitSearchModule (upval), ExpectFunction (upval)
		SessionsModule.GameSearchAutocomplete.set()
		local ExistsResults = {}
		local LogEventFunction = v1.analytics.logEvent
		
		function v1.analytics.logEvent(p1, p2)
			-- upvalues: ExistsResults (copy), SessionsModule (upval), LogEventFunction (copy)
			table.insert(ExistsResults, SessionsModule.GameSearchAutocomplete.exists())
			LogEventFunction(p1, p2)
		end
		
		SubmitSearchModule("cats", "Games")
		ExpectFunction(ExistsResults).toEqual({ true })
		ExpectFunction(SessionsModule.GameSearchAutocomplete.exists()).toBe(false)
	end)
	ItFunction("SHOULD send the search event with the page it was sent from, and none for an Auto search", function()
		-- upvalues: v1 (upval), SubmitSearchModule (upval), searchEvents (upval), ExpectFunction (upval)
		v1.navigation.navigate("Home")
		SubmitSearchModule("cats", "Games")
		SubmitSearchModule("dogs", "Auto")
		local SearchEventsResult = searchEvents()
		ExpectFunction(#SearchEventsResult).toBe(1)
		ExpectFunction(SearchEventsResult[1].data.eventContext).toBe("Games")
		ExpectFunction(SearchEventsResult[1].data.customFields.act).toBe("search")
		ExpectFunction(SearchEventsResult[1].data.customFields.kwd).toBe("cats")
		ExpectFunction(SearchEventsResult[1].data.customFields.isAutoSearchType).toBe(false)
		ExpectFunction(SearchEventsResult[1].data.customFields.currentPage).toBe("Home")
	end)
	ItFunction("SHOULD log the results experiment's exposure for each search", function()
		-- upvalues: SubmitSearchModule (upval), ExpectFunction (upval), v1 (upval), Layer (upval)
		SubmitSearchModule("cats", "Games")
		SubmitSearchModule("dogs", "Auto")
		ExpectFunction(v1.recorded.exposures).toEqual({
			{ kind = "user", layer = Layer },
			{ kind = "user", layer = Layer }
		})
	end)
end)