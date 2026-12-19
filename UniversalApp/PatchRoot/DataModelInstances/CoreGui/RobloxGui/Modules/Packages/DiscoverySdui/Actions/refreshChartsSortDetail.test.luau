local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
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
local Config = nil
local Flag = false
local Flag1 = true
local FnResult = nil
local List1 = {}
local FnResult1 = Jest.fn(function(p1)
	-- upvalues: List (copy), config (copy), PromiseModule (copy), Config (ref)
	table.insert(List, {
		"refreshFromApi",
		p1.configKey,
		p1.cause,
		p1.loadTimer == config
	})
	
	return PromiseModule.resolve(Config)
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
Jest.mock(Parent.SduiPage.getSduiRouteInfo, function()
	-- upvalues: Flag1 (ref)
	return function()
		-- upvalues: Flag1 (upval)
		return if Flag1 then { route = { surfaceKey = "ChartsSortDetail" } } else nil
	end
end)
Jest.mock(Parent.SduiPage.isInFlight, function()
	-- upvalues: Flag (ref)
	return function()
		-- upvalues: Flag (upval)
		return Flag
	end
end)
Jest.mock(Parent.SduiPage.refreshSduiPageFromApi, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local SduiRefreshChartsSortDetailActionModule = require(DiscoverySdui.Generated.Actions.SduiRefreshChartsSortDetailAction)
local ChartsScopeFieldsModule = require(DiscoverySdui.Charts.chartsScopeFields)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: List (copy), List1 (copy), Flag (ref), Flag1 (ref), Config (ref), FnResult (ref), Jest (copy)
	table.clear(List)
	table.clear(List1)
	Flag = false
	Flag1 = true
	Config = { isOk = true }
	FnResult = Jest.fn()
end)

local function run(ActionParams, ConfigKey)
	-- upvalues: FnResult (ref), SduiRefreshChartsSortDetailActionModule (copy)
	return SduiRefreshChartsSortDetailActionModule.handler({
		actionType = "RefreshChartsSortDetail",
		actionParams = ActionParams
	}, {}, {
		appPage = "Games",
		configKey = ConfigKey,
		dependencies = { logger = { reportError = FnResult } }
	})
end

local function _(p1)
	-- upvalues: GetSduiClientPageScopeModule (copy), List1 (copy)
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(p1)
	table.insert(List1, SduiClientPageScopeModule)
	
	return SduiClientPageScopeModule
end

DescribeFunction("RefreshChartsSortDetail", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), List (copy), Flag1 (ref), Flag (ref), GetSduiClientPageScopeModule (copy), List1 (copy), ChartsScopeFieldsModule (copy), FnResult1 (copy), Config (ref)
	ItFunction("SHOULD report InvalidActionParams and refresh nothing without a configKey or selectedOption", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), List (upval)
		run({ selectedOption = "horror" }, nil)
		run({ configKey = "ChartsSortDetail-top" }, "")
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshChartsSortDetail",
					message = "Invalid or missing configKey: nil",
					propName = "configKey"
				},
				"Games"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshChartsSortDetail",
					message = "Invalid or missing selectedOption: nil",
					propName = "selectedOption"
				},
				"Games"
			}
		})
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD return nil before the timer starts when no SDUI page is behind the context", function()
		-- upvalues: Flag1 (upval), ExpectFunction (upval), run (upval), List (upval)
		Flag1 = false
		ExpectFunction(run({ selectedOption = "horror" }, "ChartsSortDetail-none")).toBeNil()
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD decline while a send is in flight", function()
		-- upvalues: Flag (upval), ExpectFunction (upval), run (upval), GetSduiClientPageScopeModule (upval), List1 (upval), ChartsScopeFieldsModule (upval), FnResult1 (upval)
		Flag = true
		ExpectFunction(run({ selectedOption = "horror" }, "ChartsSortDetail-busy")).toBeNil()
		local ChartsSortDetailBusy = GetSduiClientPageScopeModule("ChartsSortDetail-busy")
		table.insert(List1, ChartsSortDetailBusy)
		ExpectFunction(ChartsSortDetailBusy.get(ChartsScopeFieldsModule.DesiredGenre)).toBeNil()
		ExpectFunction(FnResult1).never.toHaveBeenCalledWith(ExpectFunction.objectContaining({ configKey = "ChartsSortDetail-busy" }))
	end)
	ItFunction("SHOULD refresh the live page key on a refresh timer and promote the genre on success", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), List1 (upval), run (upval), ExpectFunction (upval), List (upval), ChartsScopeFieldsModule (upval)
		table.insert(List1, (GetSduiClientPageScopeModule("ChartsSortDetail-ok?d=1")))
		run({
			selectedOption = "horror",
			configKey = "ChartsSortDetail-{sortId}"
		}, "ChartsSortDetail-ok?d=1"):await()
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "ChartsSortDetail" },
			{ "start", "refresh" },
			{ "refreshFromApi", "ChartsSortDetail-ok?d=1", nil, true },
			{ "logRefreshComplete" }
		})
		local ChartsSortDetailOkD1 = GetSduiClientPageScopeModule("ChartsSortDetail-ok?d=1")
		table.insert(List1, ChartsSortDetailOkD1)
		ExpectFunction(ChartsSortDetailOkD1.get(ChartsScopeFieldsModule.DesiredGenre)).toBe("horror")
		local ChartsSortDetailOkD11 = GetSduiClientPageScopeModule("ChartsSortDetail-ok?d=1")
		table.insert(List1, ChartsSortDetailOkD11)
		ExpectFunction(ChartsSortDetailOkD11.get(ChartsScopeFieldsModule.SafeGenre)).toBe("horror")
	end)
	ItFunction("SHOULD realign the desired genre to the safe one and reject on a failure or no live page", function()
		-- upvalues: Config (upval), GetSduiClientPageScopeModule (upval), List1 (upval), ChartsScopeFieldsModule (upval), run (upval), ExpectFunction (upval)
		for _, value in {
			{
				key = "ChartsSortDetail-failed",
				failure = { isOk = false }
			},
			{ key = "ChartsSortDetail-gone", failure = nil }
		} do
			Config = value.failure
			local Key = value.key
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(Key)
			table.insert(List1, SduiClientPageScopeModule)
			SduiClientPageScopeModule.set(ChartsScopeFieldsModule.SafeGenre, "roleplay")
			ExpectFunction((run({ selectedOption = "horror" }, Key):await())).toBe(false)
			local SduiClientPageScopeModule1 = GetSduiClientPageScopeModule(Key)
			table.insert(List1, SduiClientPageScopeModule1)
			ExpectFunction(SduiClientPageScopeModule1.get(ChartsScopeFieldsModule.DesiredGenre)).toBe("roleplay")
			local SduiClientPageScopeModule2 = GetSduiClientPageScopeModule(Key)
			table.insert(List1, SduiClientPageScopeModule2)
			ExpectFunction(SduiClientPageScopeModule2.get(ChartsScopeFieldsModule.SafeGenre)).toBe("roleplay")
		end
	end)
end)