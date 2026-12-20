local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local FreezeFunction = require(Parent.SduiBuilder.sduiContextRouteInfo).freeze
local SduiDismissDialogActionModule = require(SduiSharedContent.Generated.Actions.SduiDismissDialogAction)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)

local function run(ActionParams, Enabled)
	-- upvalues: FnResult (ref), FreezeFunction (copy), SduiDismissDialogActionModule (copy)
	SduiDismissDialogActionModule.handler({ actionParams = ActionParams }, {}, FreezeFunction({
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	}, {
		route = { appPage = "Home" },
		pageData = {},
		entry = if Enabled == false then nil else { key = "entry-7", name = "SduiDialogRoute" }
	}), nil)
end

local function navigationCalls(Method)
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.hostInterface == "navigation" and call.method == Method then
			table.insert(List, call)
		end
	end
	return List
end

DescribeFunction("DismissDialog", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), navigationCalls (copy)
	ItFunction("SHOULD report a missing actionParams and close nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), navigationCalls (upval)
		run(nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", { name = "DismissDialog", message = "Missing actionParams" }, "Home")
		ExpectFunction(#navigationCalls("dismiss")).toBe(0)
	end)
	ItFunction("SHOULD close its own route entry as the owner, never Back, whatever the dialogType", function()
		-- upvalues: run (upval), navigationCalls (upval), ExpectFunction (upval), FnResult (upval)
		run({ dialogType = "centralOverlay" })
		local Dismiss = navigationCalls("dismiss")
		ExpectFunction(#Dismiss).toBe(1)
		ExpectFunction(Dismiss[1].arguments[1]).toBe("entry-7")
		ExpectFunction(#navigationCalls("goBack")).toBe(0)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD close its own route entry for a dialogType other than centralOverlay", function()
		-- upvalues: run (upval), ExpectFunction (upval), navigationCalls (upval)
		run({ dialogType = "other" })
		run({})
		ExpectFunction(#navigationCalls("dismiss")).toBe(2)
	end)
	ItFunction("SHOULD close nothing when the context has no entry", function()
		-- upvalues: run (upval), ExpectFunction (upval), navigationCalls (upval)
		run({ dialogType = "centralOverlay" }, false)
		ExpectFunction(#navigationCalls("dismiss")).toBe(0)
	end)
end)