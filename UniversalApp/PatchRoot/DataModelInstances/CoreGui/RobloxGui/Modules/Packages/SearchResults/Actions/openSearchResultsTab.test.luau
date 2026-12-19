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
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	})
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

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
end)
DescribeFunction("OpenSearchResultsTab", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), openedSurfaces (copy)
	ItFunction("SHOULD report an unknown search type or source event and open nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), openedSurfaces (upval)
		run({ searchType = "Videos" })
		run({ searchType = "Games", sourceEvent = "Swipe" })
		ExpectFunction(#FnResult.mock.calls).toBe(2)
		ExpectFunction(FnResult.mock.calls[1][2].propName).toBe("searchType")
		ExpectFunction(FnResult.mock.calls[2][2].propName).toBe("sourceEvent")
		ExpectFunction((openedSurfaces())).toEqual({})
	end)
	ItFunction("SHOULD open the search page placeholder for a valid tab, with or without a source event", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), openedSurfaces (upval)
		run({ searchType = "Games" })
		run({ searchType = "Players", sourceEvent = "TabSwitch" })
		ExpectFunction(FnResult.mock.calls).toEqual({})
		ExpectFunction((openedSurfaces())).toEqual({ "SearchPage", "SearchPage" })
	end)
end)