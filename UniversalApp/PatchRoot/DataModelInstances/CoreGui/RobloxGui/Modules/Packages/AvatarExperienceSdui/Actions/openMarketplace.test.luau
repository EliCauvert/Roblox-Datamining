local AvatarExperienceSdui = script:FindFirstAncestor("AvatarExperienceSdui")
local Parent = AvatarExperienceSdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)

local function run(SduiOpenMarketplaceActionModule, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	SduiOpenMarketplaceActionModule.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = {
			logger = { reportError = FnResult, reportCounter = Jest.fn() }
		}
	})
end

local function dialogCalls()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(List, call)
		end
	end
	return List
end

local function expectSurface(Surface)
	-- upvalues: dialogCalls (copy), ExpectFunction (copy)
	local DialogCallsResult = dialogCalls()
	ExpectFunction(#DialogCallsResult).toBe(1)
	ExpectFunction(DialogCallsResult[1].arguments[1].route).toBe("PortPlaceholder")
	ExpectFunction(DialogCallsResult[1].arguments[1].routeParameters).toEqual({ surface = Surface })
end

DescribeFunction("OpenMarketplace", function()
	-- upvalues: ItFunction (copy), run (copy), AvatarExperienceSdui (copy), ExpectFunction (copy), FnResult (ref), expectSurface (copy)
	ItFunction("SHOULD open the Avatar catalog placeholder", function()
		-- upvalues: run (upval), AvatarExperienceSdui (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(require(AvatarExperienceSdui.Generated.Actions.SduiOpenMarketplaceAction), "OpenMarketplace", nil)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("Catalog")
	end)
end)