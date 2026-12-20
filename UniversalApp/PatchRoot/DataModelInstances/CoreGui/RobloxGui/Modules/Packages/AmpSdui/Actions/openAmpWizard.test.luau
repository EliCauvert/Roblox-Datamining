local AmpSdui = script:FindFirstAncestor("AmpSdui")
local Parent = AmpSdui.Parent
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

local function run(SduiOpenAmpWizardActionModule, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	SduiOpenAmpWizardActionModule.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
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

DescribeFunction("OpenAmpWizard", function()
	-- upvalues: ItFunction (copy), run (copy), AmpSdui (copy), ExpectFunction (copy), FnResult (ref), dialogCalls (copy), expectSurface (copy)
	ItFunction("SHOULD report InvalidActionParams and open nothing without actionParams", function()
		-- upvalues: run (upval), AmpSdui (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(require(AmpSdui.Generated.Actions.SduiOpenAmpWizardAction), "OpenAmpWizard", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", { name = "OpenAmpWizard", message = "Missing actionParams" }, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the PortPlaceholder Dialog for its surface", function()
		-- upvalues: run (upval), AmpSdui (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(require(AmpSdui.Generated.Actions.SduiOpenAmpWizardAction), "OpenAmpWizard", { featureName = "TriggerAgeCheckUpsell" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("AmpWizardContainer")
	end)
end)