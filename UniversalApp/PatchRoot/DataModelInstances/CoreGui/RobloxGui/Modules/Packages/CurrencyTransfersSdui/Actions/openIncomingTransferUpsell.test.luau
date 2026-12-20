local CurrencyTransfersSdui = script:FindFirstAncestor("CurrencyTransfersSdui")
local Parent = CurrencyTransfersSdui.Parent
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

local function run(SduiOpenIncomingTransferUpsellActionModule, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	SduiOpenIncomingTransferUpsellActionModule.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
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

local function expectInvalidParams(PropName)
	-- upvalues: ExpectFunction (copy), FnResult (ref)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", ExpectFunction.objectContaining({ name = "OpenIncomingTransferUpsell", propName = PropName }), "Home")
end

local SduiOpenIncomingTransferUpsellActionModule = require(CurrencyTransfersSdui.Generated.Actions.SduiOpenIncomingTransferUpsellAction)
DescribeFunction("OpenIncomingTransferUpsell", function()
	-- upvalues: ItFunction (copy), run (copy), SduiOpenIncomingTransferUpsellActionModule (copy), ExpectFunction (copy), FnResult (ref), dialogCalls (copy), expectInvalidParams (copy), expectSurface (copy)
	ItFunction("SHOULD report a missing actionParams and open nothing", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenIncomingTransferUpsell",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing transferrequestid and open nothing", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), expectInvalidParams (upval), ExpectFunction (upval), dialogCalls (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", { promptType = "t" })
		expectInvalidParams("url")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing promptType and open nothing", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), expectInvalidParams (upval), ExpectFunction (upval), dialogCalls (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", { url = "https://x/?transferrequestid=1" })
		expectInvalidParams("promptType")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the transfer flow placeholder for a transferId", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", { url = "https://x/?transferrequestid=1", promptType = "t" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("TransferRobuxFlow")
	end)
	ItFunction("SHOULD read the transfer from the transferrequestid of a url", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", {
			url = "https://x/y?TransferRequestId=9&a=b",
			promptType = "t"
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("TransferRobuxFlow")
	end)
	ItFunction("SHOULD report a url without a transferrequestid", function()
		-- upvalues: run (upval), SduiOpenIncomingTransferUpsellActionModule (upval), expectInvalidParams (upval), ExpectFunction (upval), dialogCalls (upval)
		run(SduiOpenIncomingTransferUpsellActionModule, "OpenIncomingTransferUpsell", { url = "https://x/y", promptType = "t" })
		expectInvalidParams("url")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
end)