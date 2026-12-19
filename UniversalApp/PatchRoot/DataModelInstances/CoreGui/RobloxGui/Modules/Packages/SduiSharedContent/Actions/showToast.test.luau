local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local SduiShowToastActionModule = require(SduiSharedContent.Generated.Actions.SduiShowToastAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback()
	FnResult = Jest.fn()
end)

local function snackbars()
	-- upvalues: v1 (ref)
	local Arguments = {}
	
	for _, call in v1.calls do
		if call.method == "showSnackbar" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

local function run(ActionParams)
	-- upvalues: FnResult (ref), SduiShowToastActionModule (copy)
	SduiShowToastActionModule.handler({ actionType = "ShowToast", actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("ShowToast", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), snackbars (copy), Jest (copy), GetSduiActionHandlerRegistryModule (copy)
	ItFunction("SHOULD report InvalidActionParams and show nothing without a toastMessage", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), snackbars (upval)
		run(nil)
		run({})
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{ name = "ShowToast", message = "Missing actionParams" },
				"Home"
			},
			{
				"InvalidActionParams",
				{
					name = "ShowToast",
					message = "Missing actionParam: toastMessage",
					propName = "toastMessage"
				},
				"Home"
			}
		})
		ExpectFunction((snackbars())).toEqual({})
	end)
	ItFunction("SHOULD show the message as an already-localized Snackbar", function()
		-- upvalues: run (upval), ExpectFunction (upval), snackbars (upval), FnResult (upval)
		run({ toastMessage = "Saved" })
		ExpectFunction((snackbars())).toEqual({ { title = "Saved", isLocalized = true } })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report the dismissPrompt branch as not registered when no DismissPrompt handler is registered", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval)
		run({ toastMessage = "Saved", dismissPrompt = true })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"FailedToExecuteAction",
				{
					name = "ShowToast",
					message = "DismissPrompt handler is not registered",
					propName = "dismissPrompt"
				},
				"Home"
			}
		})
	end)
	ItFunction("SHOULD run the registered DismissPrompt handler with the prompt type and id when dismissPrompt is true", function()
		-- upvalues: Jest (upval), GetSduiActionHandlerRegistryModule (upval), run (upval), ExpectFunction (upval), FnResult (upval)
		local FnResult1 = Jest.fn()
		GetSduiActionHandlerRegistryModule().register("DismissPrompt", { handler = FnResult1 })
		run({
			toastMessage = "Saved",
			dismissPrompt = true,
			promptType = "Banner",
			promptId = "p1"
		})
		ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1.mock.calls[1][1]).toEqual({
			actionType = "DismissPrompt",
			actionParams = { promptType = "Banner", promptId = "p1" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD NOT run the DismissPrompt handler when dismissPrompt is absent", function()
		-- upvalues: Jest (upval), GetSduiActionHandlerRegistryModule (upval), run (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		GetSduiActionHandlerRegistryModule().register("DismissPrompt", { handler = FnResult })
		run({ toastMessage = "Saved", promptType = "Banner" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
end)