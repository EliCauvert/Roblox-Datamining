local SearchResultsPage = script:FindFirstAncestor("SearchResultsPage")
local Parent = SearchResultsPage.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local CreateScopeModule = require(Parent.PageRuntime.createScope)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchResultsPageViewModelModule = require(SearchResultsPage.SearchResultsPageViewModel)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function mount()
	-- upvalues: SearchResultsPageViewModelModule (copy), CreateScopeModule (copy)
	local v1 = nil
	SearchResultsPageViewModelModule({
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
		whileAttached = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end
	})
	
	return function()
		-- upvalues: CreateScopeModule (upval), v1 (ref)
		local ScopeModule, ScopeModule2 = CreateScopeModule()
		assert(v1, "whileAttached registered")(ScopeModule)
		ScopeModule2()
	end
end

DescribeFunction("SearchResultsPage tab shown", function()
	-- upvalues: ItFunction (copy), Callback (copy), SessionsModule (copy), mount (copy), ExpectFunction (copy)
	ItFunction("SHOULD give the session the Top tab's own uuid when it is shown after another tab", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), ExpectFunction (upval)
		Callback()
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("g")
		SessionsModule.OmniSearch.metadata.searchType.set("Games")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("games-uuid")
		mount()()
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("TopResults")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe("top-uuid")
	end)
	ItFunction("SHOULD give the Auto search's session the Top tab it opens on", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), ExpectFunction (upval)
		Callback()
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("g")
		SessionsModule.OmniSearch.metadata.searchType.set("Auto")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("container")
		mount()()
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("TopResults")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe("top-uuid")
	end)
	ItFunction("SHOULD create the session again with NavBack when Back shows an older search's Top tab", function()
		-- upvalues: Callback (upval), SessionsModule (upval), mount (upval), ExpectFunction (upval)
		Callback()
		SessionsModule.OmniSearch.set()
		SessionsModule.OmniSearch.metadata.omniSearchUuid.set("newer")
		SessionsModule.OmniSearch.metadata.searchType.set("Games")
		SessionsModule.OmniSearch.metadata.searchTabUuid.set("games-uuid")
		mount()()
		ExpectFunction(SessionsModule.OmniSearch.metadata.omniSearchUuid.get()).toBe("g")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchType.get()).toBe("TopResults")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchTabUuid.get()).toBe("top-uuid")
		ExpectFunction(SessionsModule.OmniSearch.metadata.searchSourceEvent.get()).toBe("NavBack")
	end)
end)