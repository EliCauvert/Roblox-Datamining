local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local LoadTimer = {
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
	-- upvalues: List (copy), LoadTimer (copy), PromiseModule (copy)
	table.insert(List, {
		"refreshFromApi",
		p1.configKey,
		p1.cause,
		p1.loadTimer == LoadTimer,
		p1.input
	})
	
	return PromiseModule.resolve({ isOk = true })
end)
Jest.mock(Parent.SduiPage.sduiLoadTimer, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy), LoadTimer (copy)
	local Copy = table.clone((Jest.requireActual(Parent.SduiPage.sduiLoadTimer)))
	
	function Copy.create(p1)
		-- upvalues: List (upval), LoadTimer (upval)
		table.insert(List, { "createLoadTimer", p1 })
		
		return LoadTimer
	end
	
	return Copy
end)
Jest.mock(Parent.SduiPage.refreshSduiPageFromApi, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local SduiRefreshHomeActionModule = require(DiscoverySdui.Generated.Actions.SduiRefreshHomeAction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
BeforeEachFunction(function()
	-- upvalues: List (copy), FnResult1 (copy), FnResult (ref), Jest (copy)
	table.clear(List)
	FnResult1:mockClear()
	FnResult = Jest.fn()
end)

local function _(Promise)
	Promise:await()
end

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiRefreshHomeActionModule (copy)
	return (SduiRefreshHomeActionModule.handler({ actionType = "RefreshHome", actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}))
end

DescribeFunction("RefreshHome", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), List (copy), FnResult (ref), FnResult1 (copy), LoadTimer (copy), PromiseModule (copy)
	ItFunction("SHOULD refresh Home on a refresh timer with no input when no requestIntent is sent", function()
		-- upvalues: run (upval), ExpectFunction (upval), List (upval), FnResult (upval)
		run(nil):await()
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "Home" },
			{ "start", "refresh" },
			{
				"refreshFromApi",
				"Home",
				"refresh",
				true,
				nil
			},
			{ "logRefreshComplete" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD send a string requestIntent as the request input", function()
		-- upvalues: run (upval), ExpectFunction (upval), List (upval), FnResult (upval)
		run({ requestIntent = "reengage" }):await()
		ExpectFunction(List[3]).toEqual({
			"refreshFromApi",
			"Home",
			"refresh",
			true,
			{ requestIntent = "reengage" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report InvalidActionParams and refresh without an intent for an empty or non-string requestIntent", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		run({ requestIntent = "" }):await()
		run({ requestIntent = 5 }):await()
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshHome",
					message = "Invalid requestIntent: ",
					propName = "requestIntent"
				},
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshHome",
					message = "Invalid requestIntent: 5",
					propName = "requestIntent"
				},
				"Home"
			}
		})
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult1).never.toHaveBeenCalledWith(ExpectFunction.objectContaining({ input = ExpectFunction.anything() }))
	end)
	ItFunction("SHOULD return a promise that settles with the refresh, after its completion is logged, resolved or rejected", function()
		-- upvalues: List (upval), FnResult1 (upval), LoadTimer (upval), PromiseModule (upval), run (upval), ExpectFunction (upval)
		local t = {}
		
		for _, value in { "resolve", "reject" } do
			table.clear(List)
			FnResult1.mockImplementationOnce(function(p1)
				-- upvalues: List (upval), LoadTimer (upval), PromiseModule (upval), t (copy), value (copy)
				table.insert(List, {
					"refreshFromApi",
					p1.configKey,
					p1.cause,
					p1.loadTimer == LoadTimer,
					p1.input
				})
				
				return PromiseModule.new(function(p2, p3)
					-- upvalues: t (upval), value (upval)
					t[1] = if value == "resolve" then p2 else p3
				end)
			end)
			local RunResult = run(nil)
			ExpectFunction(List).toEqual({
				{ "createLoadTimer", "Home" },
				{ "start", "refresh" },
				{
					"refreshFromApi",
					"Home",
					"refresh",
					true,
					nil
				}
			})
			t[1](if value == "resolve" then { isOk = true } else "failed")
			RunResult:await()
			ExpectFunction(List[4]).toEqual({ "logRefreshComplete" })
			ExpectFunction(#List).toBe(4)
		end
	end)
end)