local MockAsyncFocus = script:FindFirstAncestor("MockAsyncFocus")
local Parent = MockAsyncFocus.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local MockAsyncFocusDefinitionModule = require(MockAsyncFocus.Generated.MockAsyncFocusDefinition)
local MockAsyncFocusViewModelModule = require(script.Parent.MockAsyncFocusViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function create()
	-- upvalues: Callback (copy), CreatePageFunction (copy), MockAsyncFocusDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), MockAsyncFocusViewModelModule (copy)
	local CallbackResult = Callback()
	local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
		resource = CreatePageFunction({
			definition = MockAsyncFocusDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = MockAsyncFocusViewModelModule
	})
	
	return PageViewModelModule, PageViewModelModule2, CallbackResult
end

DescribeFunction("MockAsyncFocus ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy)
	ItFunction("loaded flips true after 2 s", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3 = create()
		ExpectFunction(CreateResult.loaded()).toBe(false)
		CreateResult3.advance(1.9)
		ExpectFunction(CreateResult.loaded()).toBe(false)
		CreateResult3.advance(0.2)
		ExpectFunction(CreateResult.loaded()).toBe(true)
	end)
	ItFunction("cancels the pending timer when the page disposes", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, CreateResult2, CreateResult3 = create()
		CreateResult2()
		CreateResult3.advance(5)
		ExpectFunction(CreateResult.loaded()).toBe(false)
	end)
end)