local PurchasePromptSdui = script:FindFirstAncestor("PurchasePromptSdui")
local Parent = PurchasePromptSdui.Parent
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

local function run(SduiOpenPurchasePromptActionModule, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	SduiOpenPurchasePromptActionModule.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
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

DescribeFunction("OpenPurchasePrompt", function()
	-- upvalues: ItFunction (copy), run (copy), PurchasePromptSdui (copy), ExpectFunction (copy), FnResult (ref), dialogCalls (copy), expectSurface (copy)
	ItFunction("SHOULD report InvalidActionParams and open nothing without actionParams", function()
		-- upvalues: run (upval), PurchasePromptSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(PurchasePromptSdui.Generated.Actions.SduiOpenPurchasePromptAction), "OpenPurchasePrompt", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenPurchasePrompt",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for its surface", function()
		-- upvalues: run (upval), PurchasePromptSdui (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(require(PurchasePromptSdui.Generated.Actions.SduiOpenPurchasePromptAction), "OpenPurchasePrompt", { productPayload = {} })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("UnifiedProductPurchaseModal")
	end)
	ItFunction("SHOULD report a missing productPayload and open nothing", function()
		-- upvalues: run (upval), PurchasePromptSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(PurchasePromptSdui.Generated.Actions.SduiOpenPurchasePromptAction), "OpenPurchasePrompt", {})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
end)