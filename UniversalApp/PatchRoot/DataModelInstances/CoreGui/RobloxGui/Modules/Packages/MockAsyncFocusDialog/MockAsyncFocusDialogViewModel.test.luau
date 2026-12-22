local MockAsyncFocusDialog = script:FindFirstAncestor("MockAsyncFocusDialog")
local Parent = MockAsyncFocusDialog.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local MockAsyncFocusDialogDefinitionModule = require(MockAsyncFocusDialog.Generated.MockAsyncFocusDialogDefinition)
local MockAsyncFocusDialogViewModelModule = require(script.Parent.MockAsyncFocusDialogViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function create()
	-- upvalues: Callback (copy), CreatePageFunction (copy), MockAsyncFocusDialogDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), MockAsyncFocusDialogViewModelModule (copy)
	local CallbackResult = Callback()
	local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
		resource = CreatePageFunction({
			definition = MockAsyncFocusDialogDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = MockAsyncFocusDialogViewModelModule
	})
	
	return PageViewModelModule, PageViewModelModule2, CallbackResult
end

DescribeFunction("MockAsyncFocusDialog ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy)
	ItFunction("actionReady flips true after 2 s", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3 = create()
		ExpectFunction(CreateResult.actionReady()).toBe(false)
		CreateResult3.advance(1.9)
		ExpectFunction(CreateResult.actionReady()).toBe(false)
		CreateResult3.advance(0.2)
		ExpectFunction(CreateResult.actionReady()).toBe(true)
	end)
	ItFunction("cancels the pending timer when the page disposes", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, CreateResult3 = create()
		CreateResult2()
		CreateResult3.advance(5)
		ExpectFunction(CreateResult.actionReady()).toBe(false)
	end)
end)