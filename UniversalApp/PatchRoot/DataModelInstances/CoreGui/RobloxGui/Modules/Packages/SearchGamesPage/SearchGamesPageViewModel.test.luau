local SearchGamesPage = script:FindFirstAncestor("SearchGamesPage")
local Parent = SearchGamesPage.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SearchTelemetryModule = require(Parent.SearchHeaderWidget.Generated.SearchTelemetry)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local CreateScopeModule = require(Parent.PageRuntime.createScope)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchGamesPageViewModelModule = require(SearchGamesPage.SearchGamesPageViewModel)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function searchEvents(p1)
	-- upvalues: SearchTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == SearchTelemetryModule.eventNames.search then
			table.insert(List, value)
		end
	end
	return List
end

local function _(p2)
	function p2.navigation.currentRoute(): string
		return "SearchGamesPage"
	end
	
	function p2.navigation.analyticsRouteNames()
		return { "Home", "SearchPage" }
	end
end

local function mount()
	-- upvalues: SearchGamesPageViewModelModule (copy), CreateScopeModule (copy)
	local v1 = nil
	SearchGamesPageViewModelModule({
		routeParameters = function()
			return {
				searchKeyword = "cats",
				searchUuid = "container",
				topResultsSearchUuid = "top-uuid",
				gamesSearchUuid = "games-uuid",
				playersSearchUuid = "players-uuid",
				globalSessionId = "g"
			}
		end,
		whileAttached = function(p2)
			-- upvalues: v1 (ref)
			v1 = p2
		end
	})
	
	return function()
		-- upvalues: CreateScopeModule (upval), v1 (ref)
		local ScopeModule, ScopeModule2 = CreateScopeModule()
		assert(v1, "whileAttached registered")(ScopeModule)
		ScopeModule2()
	end
end

DescribeFunction("SearchGamesPage tab shown", function()
	-- upvalues: ItFunction (copy), Callback (copy), SessionsModule (copy), mount (copy), ExpectFunction (copy), searchEvents (copy)
	ItFunction("SHOULD give the session the Games tab's own uuid when it is shown after another tab", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), ExpectFunction (upval)
		Callback()
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("g")
		SessionsModule.OmniSearch.metadata.searchType.set("TopResults")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("top-uuid")
		mount()()
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("Games")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe("games-uuid")
	end)
	ItFunction("SHOULD send one search event with currentPage SearchPage when shown after another tab", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), searchEvents (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		
		function CallbackResult.navigation.currentRoute(): string
			return "SearchGamesPage"
		end
		
		function CallbackResult.navigation.analyticsRouteNames()
			return { "Home", "SearchPage" }
		end
		
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("g")
		SessionsModule.OmniSearch.metadata.searchType.set("TopResults")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("top-uuid")
		mount()()
		local SearchEventsResult = searchEvents(CallbackResult)
		ExpectFunction(#SearchEventsResult).toBe(1)
		ExpectFunction(SearchEventsResult[1].data.eventContext).toBe("Games")
		ExpectFunction(SearchEventsResult[1].data.customFields.currentPage).toBe("SearchPage")
	end)
	ItFunction("SHOULD create the session again with NavBack when Back shows an older search's Games tab", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), ExpectFunction (upval), searchEvents (upval)
		local CallbackResult = Callback()
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("newer")
		SessionsModule.OmniSearch.metadata.searchType.set("TopResults")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("top-uuid")
		mount()()
		ExpectFunction(SessionsModule.OmniSearch.metadata.omniSearchUuid.get()).toBe("g")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("Games")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe("games-uuid")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchSourceEvent.get()).toBe("NavBack")
		ExpectFunction(#searchEvents(CallbackResult)).toBe(0)
	end)
end)