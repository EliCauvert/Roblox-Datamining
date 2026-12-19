local SduiVerticalFeed = script:FindFirstAncestor("SduiVerticalFeed")
local Parent = SduiVerticalFeed.Parent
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
local FnResult1 = Jest.fn(function()
	-- upvalues: List (copy), PromiseModule (copy)
	table.insert(List, { "refreshFromApi" })
	
	return PromiseModule.resolve()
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
local SduiRefreshFromApiActionModule = require(SduiVerticalFeed.Generated.Actions.SduiRefreshFromApiAction)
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

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiRefreshFromApiActionModule (copy)
	return SduiRefreshFromApiActionModule.handler({
		actionType = "RefreshFromApi",
		actionParams = ActionParams
	}, {}, {
		appPage = "Charts",
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("RefreshFromApi", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), FnResult1 (copy), LoadTimer (copy), List (copy), PromiseModule (copy)
	ItFunction("SHOULD report InvalidActionParams and refresh nothing without actionParams, configKey or surfaceKey", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		run(nil)
		run({ surfaceKey = "Charts" })
		run({ configKey = "ChartsKey", surfaceKey = 7 })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{
					name = "RefreshFromApi",
					message = "Missing actionParams"
				},
				"Charts"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshFromApi",
					message = "Invalid or missing configKey: nil",
					propName = "configKey"
				},
				"Charts"
			},
			{
				"InvalidActionParams",
				{
					name = "RefreshFromApi",
					message = "Invalid or missing surfaceKey: 7",
					propName = "surfaceKey"
				},
				"Charts"
			}
		})
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD refresh the configKey's page under a refresh timer and log its completion when it settles", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult1 (upval), LoadTimer (upval), List (upval), FnResult (upval)
		run({ configKey = "ChartsKey", surfaceKey = "Charts" })
		ExpectFunction(FnResult1).toHaveBeenCalledWith({ configKey = "ChartsKey", loadTimer = LoadTimer })
		ExpectFunction(List).toEqual({
			{ "createLoadTimer", "Charts" },
			{ "start", "refresh" },
			{ "refreshFromApi" },
			{ "logRefreshComplete" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD return the settle promise from the registered handler, pending until the page settles", function()
		-- upvalues: FnResult1 (upval), PromiseModule (upval), run (upval), ExpectFunction (upval)
		local function v12() end
		
		FnResult1.mockImplementationOnce(function()
			-- upvalues: PromiseModule (upval), v12 (ref)
			return PromiseModule.new(function(p1)
				-- upvalues: v12 (upval)
				v12 = p1
			end)
		end)
		local RunResult = run({ configKey = "ChartsKey", surfaceKey = "Charts" })
		ExpectFunction(PromiseModule.is(RunResult)).toBe(true)
		ExpectFunction(RunResult:getStatus()).toBe(PromiseModule.Status.Started)
		v12()
		ExpectFunction(RunResult:getStatus()).toBe(PromiseModule.Status.Resolved)
	end)
end)