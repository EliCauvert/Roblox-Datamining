local MockNonDismissibleDialog = script:FindFirstAncestor("MockNonDismissibleDialog")
local Parent = MockNonDismissibleDialog.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local SignalsModule = require(Parent.Signals)
local MockNonDismissibleDialogDefinitionModule = require(MockNonDismissibleDialog.Generated.MockNonDismissibleDialogDefinition)
local MockNonDismissibleDialogViewModelModule = require(script.Parent.MockNonDismissibleDialogViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function create(Attached)
	-- upvalues: Callback (copy), CreatePageFunction (copy), MockNonDismissibleDialogDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), MockNonDismissibleDialogViewModelModule (copy)
	local CallbackResult = Callback()
	local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
		resource = CreatePageFunction({
			definition = MockNonDismissibleDialogDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = MockNonDismissibleDialogViewModelModule,
		attached = Attached
	})
	
	return PageViewModelModule, PageViewModelModule2, CallbackResult
end

DescribeFunction("MockNonDismissibleDialog ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("navigates to another root once, 2 s after onSwitchTab", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3 = create()
		CreateResult.onSwitchTab()
		CreateResult3.advance(1.9)
		ExpectFunction(CreateResult3.recorded.navigations).toEqual({})
		CreateResult3.advance(0.2)
		ExpectFunction(CreateResult3.recorded.navigations).toEqual({ { method = "navigate", route = "MockRootDetail" } })
		CreateResult3.advance(10)
		ExpectFunction(#CreateResult3.recorded.navigations).toBe(1)
	end)
	ItFunction("cancels the pending navigate when the page disposes", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, CreateResult3 = create()
		CreateResult.onSwitchTab()
		CreateResult2()
		CreateResult3.advance(5)
		ExpectFunction(CreateResult3.recorded.navigations).toEqual({})
	end)
	ItFunction("does not replay a finished switch when the page reattaches", function()
		-- upvalues: SignalsModule (upval), create (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local CreateResult, _, CreateResult3 = create(Signal)
		CreateResult.onSwitchTab()
		CreateResult3.advance(2.1)
		Signal2(false)
		Signal2(true)
		CreateResult3.advance(5)
		ExpectFunction(#CreateResult3.recorded.navigations).toBe(1)
	end)
end)