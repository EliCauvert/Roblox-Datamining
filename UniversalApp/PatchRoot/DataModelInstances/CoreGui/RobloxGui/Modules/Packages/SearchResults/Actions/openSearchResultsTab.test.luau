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
local SduiOpenSearchResultsTabActionModule = require(SearchResults.Generated.Actions.SduiOpenSearchResultsTabAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiOpenSearchResultsTabActionModule (copy)
	SduiOpenSearchResultsTabActionModule.handler({
		actionType = "OpenSearchResultsTab",
		actionParams = ActionParams
	}, {}, {
		appPage = "SearchPage",
		dependencies = { logger = { reportError = FnResult } }
	})
end

local function _(p1)
	-- upvalues: v1 (ref)
	v1.navigation.navigate(p1)
	table.clear(v1.recorded.navigations)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
	v1.navigation.navigate("SearchPage")
	table.clear(v1.recorded.navigations)
end)
DescribeFunction("OpenSearchResultsTab", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), v1 (ref)
	ItFunction("SHOULD report an unknown search type or source event and open nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run({ searchType = "Videos" })
		run({ searchType = "Games", sourceEvent = "Swipe" })
		ExpectFunction(#FnResult.mock.calls).toBe(2)
		ExpectFunction(FnResult.mock.calls[1][2].propName).toBe("searchType")
		ExpectFunction(FnResult.mock.calls[2][2].propName).toBe("sourceEvent")
		ExpectFunction(v1.recorded.navigations).toEqual({})
	end)
	ItFunction("SHOULD switch to the tab's page once with no route parameters, with or without a source event", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run({ searchType = "Games" })
		run({ searchType = "Players", sourceEvent = "TabSwitch" })
		run({ searchType = "TopResults" })
		run({ searchType = "Auto" })
		ExpectFunction(FnResult.mock.calls).toEqual({})
		local List = {}
		
		for _, navigation in v1.recorded.navigations do
			ExpectFunction(navigation.method).toBe("navigate")
			table.insert(List, navigation.route)
		end
		ExpectFunction(List).toEqual({
			"SearchGamesPage",
			"SearchPeoplePage",
			"SearchPage",
			"SearchPage"
		})
		
		for _, navigation1 in v1.recorded.navigations do
			ExpectFunction(navigation1.routeParameters).toBe(nil)
		end
	end)
	ItFunction("SHOULD open nothing when no results view is active", function()
		-- upvalues: v1 (upval), run (upval), ExpectFunction (upval), FnResult (upval)
		v1.navigation.navigate("Home")
		table.clear(v1.recorded.navigations)
		run({ searchType = "Games" })
		ExpectFunction(FnResult.mock.calls).toEqual({})
		ExpectFunction(v1.recorded.navigations).toEqual({})
		ExpectFunction(#v1.recorded.logs).toBe(1)
	end)
	ItFunction("SHOULD open nothing for a search type with no tab", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run({ searchType = "Catalog" })
		run({ searchType = "Library" })
		run({ searchType = "Groups" })
		ExpectFunction(FnResult.mock.calls).toEqual({})
		ExpectFunction(v1.recorded.navigations).toEqual({})
		ExpectFunction(#v1.recorded.logs).toBe(3)
	end)
end)