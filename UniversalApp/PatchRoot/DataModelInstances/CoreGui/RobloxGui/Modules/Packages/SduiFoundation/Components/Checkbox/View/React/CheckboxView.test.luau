local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CheckboxModule = require(Components.Checkbox)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local Callback1 = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: CreateViewModelParentModule (copy), CheckboxModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(CheckboxModule.react(), {
			viewModel = CreateViewModelParentModule({ rootKey = "app" }).createChild(CheckboxModule.definition, (SignalsModule.createSignal(p1)))(false)
		})
	}))
end

DescribeFunction("CheckboxView", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), Jest (copy), Callback1 (copy)
	ItFunction("SHOULD draw the label and hint", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render({ label = "Notify me", hint = "Weekly" })
		ExpectFunction(RenderResult.queryByText("Notify me")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Weekly")).never.toBeNil()
	end)
	ItFunction("SHOULD run the action with the new state as the isChecked override on each press", function()
		-- upvalues: Jest (upval), render (upval), Callback1 (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		local RenderResult = render({ label = "A", isChecked = false, onActivated = FnResult })
		Callback1(RenderResult.getByText("A"))
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(nil, nil, { isChecked = true })
		Callback1(RenderResult.getByText("A"))
		ExpectFunction(FnResult).toHaveBeenLastCalledWith(nil, nil, { isChecked = false })
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
	end)
	ItFunction("SHOULD start from the template's isChecked, so one press unchecks it", function()
		-- upvalues: Jest (upval), render (upval), Callback1 (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		Callback1(render({ label = "A", isChecked = true, onActivated = FnResult }).getByText("A"))
		ExpectFunction(FnResult).toHaveBeenCalledWith(nil, nil, { isChecked = false })
	end)
end)