local VerificationUpsellSdui = script:FindFirstAncestor("VerificationUpsellSdui")
local Parent = VerificationUpsellSdui.Parent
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

local function run(OpenFacialAgeEstimation, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	OpenFacialAgeEstimation.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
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

local config = {
	OpenEmailUpsellModal = require(VerificationUpsellSdui.Generated.Actions.SduiOpenEmailUpsellModalAction),
	OpenPhoneUpsellModal = require(VerificationUpsellSdui.Generated.Actions.SduiOpenPhoneUpsellModalAction),
	OpenFacialAgeEstimation = require(VerificationUpsellSdui.Generated.Actions.SduiOpenFacialAgeEstimationAction)
}
DescribeFunction("verification upsell actions", function()
	-- upvalues: ItFunction (copy), run (copy), config (copy), ExpectFunction (copy), FnResult (ref), expectSurface (copy), dialogCalls (copy)
	ItFunction("SHOULD open the email upsell placeholder with or without actionParams", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(config.OpenEmailUpsellModal, "OpenEmailUpsellModal", nil)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("EmailVerificationUpsellOverlay")
	end)
	ItFunction("SHOULD open the phone upsell placeholder", function()
		-- upvalues: run (upval), config (upval), expectSurface (upval)
		run(config.OpenPhoneUpsellModal, "OpenPhoneUpsellModal", {})
		expectSurface("PhoneVerificationUpsellOverlayWrapper")
	end)
	ItFunction("SHOULD open the voice phone upsell placeholder when voiceOptIn is set", function()
		-- upvalues: run (upval), config (upval), expectSurface (upval)
		run(config.OpenPhoneUpsellModal, "OpenPhoneUpsellModal", { voiceOptIn = true })
		expectSurface("VoicePhoneVerificationUpsellOverlayWrapper")
	end)
	ItFunction("SHOULD report a missing actionParams on OpenFacialAgeEstimation and open nothing", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(config.OpenFacialAgeEstimation, "OpenFacialAgeEstimation", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenFacialAgeEstimation",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing source on OpenFacialAgeEstimation and open nothing", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(config.OpenFacialAgeEstimation, "OpenFacialAgeEstimation", {})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the AMP wizard container placeholder for facial age estimation", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(config.OpenFacialAgeEstimation, "OpenFacialAgeEstimation", { source = "Home" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("AmpWizardContainer")
	end)
end)