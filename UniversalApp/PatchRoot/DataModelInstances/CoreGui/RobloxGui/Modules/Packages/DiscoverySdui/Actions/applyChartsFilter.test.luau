local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local PromiseModule = require(Parent.Promise)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local config = {
	start = function(p1)
		-- upvalues: List (copy)
		table.insert(List, { "start", p1 })
	end,
	logRefreshComplete = function()
		-- upvalues: List (copy)
		table.insert(List, { "logRefreshComplete" })
	end
}
local FnResult = nil
local FnResult1 = Jest.fn(function(p1)
	-- upvalues: List (copy), config (copy), PromiseModule (copy)
	table.insert(List, {
		"refreshFromApi",
		p1.configKey,
		p1.cause,
		p1.loadTimer == config
	})
	
	return PromiseModule.resolve()
end)
Jest.mock(Parent.SduiPage.sduiLoadTimer, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy), config (copy)
	local Copy = table.clone((Jest.requireActual(Parent.SduiPage.sduiLoadTimer)))
	
	function Copy.create(p1)
		-- upvalues: List (upval), config (upval)
		table.insert(List, { "createLoadTimer", p1 })
		
		return config
	end
	
	return Copy
end)
Jest.mock(Parent.SduiPage.refreshSduiPageFromApi, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local SduiApplyChartsFilterActionModule = require(DiscoverySdui.Generated.Actions.SduiApplyChartsFilterAction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: List (copy), FnResult1 (copy), FnResult (ref), Jest (copy)
	table.clear(List)
	FnResult1.mockClear()
	FnResult = Jest.fn()
end)

local function run(ActionParams, ConfigKey)
	-- upvalues: FnResult (ref), SduiApplyChartsFilterActionModule (copy)
	SduiApplyChartsFilterActionModule.handler({
		actionType = "ApplyChartsFilter",
		actionParams = ActionParams
	}, {}, {
		appPage = "Games",
		configKey = ConfigKey,
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("ApplyChartsFilter", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), FnResult1 (copy), GetSduiClientPageScopeModule (copy), GcProbeModule (copy), List (copy)
	ItFunction("SHOULD report InvalidActionParams and fetch nothing without actionParams or a configKey", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		run(nil, "ChartsPage")
		run({ filterSelections = { device = "phone" } }, nil)
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "ApplyChartsFilter",
					message = "Missing actionParams"
				},
				"Games"
			},
			{
				"InvalidActionParams",
				{
					name = "ApplyChartsFilter",
					message = "Missing sduiContext.configKey; filter selections cannot be persisted in client page scope"
				},
				"Games"
			}
		})
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD persist the selections, time the filter refetch and fetch the page again on that timer", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), run (upval), GcProbeModule (upval), ExpectFunction (upval), List (upval), FnResult (upval)
		local FilterSelections = { device = "phone", country = "us" }
		local ChartsPageUnderTest = GetSduiClientPageScopeModule("ChartsPageUnderTest")
		run({ filterSelections = FilterSelections }, "ChartsPageUnderTest")
		GcProbeModule.collect()
		ExpectFunction(ChartsPageUnderTest.get("filterSelections")).toEqual(FilterSelections)
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "ChartsPageUnderTest" },
			{ "start", "filter_refetch" },
			{ "refreshFromApi", "ChartsPageUnderTest", "refresh", true },
			{ "logRefreshComplete" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
end)