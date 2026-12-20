local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiOpenChartsSortDetailActionModule = require(DiscoverySdui.Generated.Actions.SduiOpenChartsSortDetailAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
end)

local function run(AppPage, ActionParams)
	-- upvalues: FnResult (ref), SduiOpenChartsSortDetailActionModule (copy)
	SduiOpenChartsSortDetailActionModule.handler({
		actionType = "OpenChartsSortDetail",
		actionParams = ActionParams
	}, {}, {
		appPage = AppPage,
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("OpenChartsSortDetail", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), v1 (ref)
	ItFunction("SHOULD report InvalidActionParams and open nothing without actionParams or a sortId", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run("Games", nil)
		run("Games", { sortId = "" })
		run("Home", { secondarySortId = 2 })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "OpenChartsSortDetail",
					message = "Missing actionParams"
				},
				"Games"
			},
			{
				"InvalidActionParams",
				{
					name = "OpenChartsSortDetail",
					message = "Missing sortId"
				},
				"Games"
			},
			{
				"InvalidActionParams",
				{
					name = "OpenChartsSortDetail",
					message = "Missing sortId"
				},
				"Home"
			}
		})
		ExpectFunction(v1.recorded.navigations).toEqual({})
	end)
	ItFunction("SHOULD open GamesList with the sort and the opener's appPage", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), FnResult (upval)
		run("Games", { sortId = "top-trending" })
		run("Home", { sortId = "up-and-coming" })
		ExpectFunction(v1.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "GamesList",
				routeParameters = {
					sortId = "top-trending",
					sortKind = "charts",
					pageContext = "Games"
				}
			},
			{
				method = "navigate",
				route = "GamesList",
				routeParameters = {
					sortId = "up-and-coming",
					sortKind = "charts",
					pageContext = "Home"
				}
			}
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD open a Search Landing sort with its own tree parent and the landing's pageContext", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval)
		run("SearchLandingPage", { sortId = "trending-searches" })
		ExpectFunction(v1.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "GamesList",
				routeParameters = {
					sortId = "trending-searches",
					sortKind = "search-landing",
					pageContext = "SearchLandingPage"
				}
			}
		})
	end)
end)