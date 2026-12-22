local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DefineComponentModule = require(Parent.PageRuntime.defineComponent)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Count = 0

local function viewModel(p1)
	return {
		label = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).label
		end
	}
end

local function FixtureView(p1)
	-- upvalues: Count (ref), UseViewModelModule (copy), TypedReactModule (copy)
	Count += 1
	
	return TypedReactModule.createElement("Frame", nil, {
		Label = TypedReactModule.createElement("TextLabel", {
			Text = UseViewModelModule(p1.viewModel)(p1.viewModel.label)
		}),
		Footer = p1.footer
	})
end

local function loadFixtureView()
	-- upvalues: FixtureView (copy)
	return FixtureView
end

local Fixture = DefineComponentModule({ name = "Fixture" }, {
	viewModel = viewModel,
	extensions = {},
	view = { react = loadFixtureView }
})

local function rendersOnParentRerender(Fixture): number
	-- upvalues: Callback (copy), Count (ref), CreateViewModelParentModule (copy), SignalsModule (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy)
	Callback()
	Count = 0
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Child = ViewModelParentModule.createChild(Fixture.definition, (SignalsModule.createSignal({ label = "A" })))
	
	local function v18(_) end
	
	ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: TypedReactModule (upval), v18 (ref), Fixture (copy), Child (copy)
		local UseStateResult, UseStateResult2 = TypedReactModule.useState(0)
		v18 = UseStateResult2
		
		return TypedReactModule.createElement("Frame", { Name = `tick{UseStateResult}` }, {
			Child = TypedReactModule.createElement(Fixture.react(), { viewModel = Child(false) })
		})
	end))
	ActFunction(function()
		-- upvalues: v18 (ref)
		v18(1)
	end)
	ViewModelParentModule2()
	
	return Count
end

DescribeFunction("a defineComponent module's View", function()
	-- upvalues: ItFunction (copy), Callback (copy), Count (ref), SignalsModule (copy), CreateViewModelParentModule (copy), Fixture (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), ActFunction (copy), FixtureView (copy), DefineComponentModule (copy), viewModel (copy), loadFixtureView (copy), rendersOnParentRerender (copy)
	ItFunction("binds the parent-created ViewModel, draws its slots and skips a re-render with the same inputs", function()
		-- upvalues: Callback (upval), Count (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Fixture (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ActFunction (upval)
		Callback()
		Count = 0
		local Signal, Signal2 = SignalsModule.createSignal({ label = "A" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Child = ViewModelParentModule.createChild(Fixture.definition, Signal)
		
		local function v26(_) end
		
		local function Parent(p1)
			-- upvalues: TypedReactModule (upval), v26 (ref), Fixture (upval), Child (copy)
			local UseStateResult, UseStateResult2 = TypedReactModule.useState(0)
			v26 = UseStateResult2
			
			return TypedReactModule.createElement("Frame", { Name = `tick{UseStateResult}` }, {
				Child = TypedReactModule.createElement(Fixture.react(), { viewModel = Child(false), footer = p1.footer })
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(Parent, {
			footer = TypedReactModule.createElement("TextLabel", { Text = "Footer" })
		}))
		ExpectFunction(RenderResult.queryByText("A")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Footer")).never.toBeNil()
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: v26 (ref)
			v26(1)
		end)
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ label = "B" })
		end)
		ExpectFunction(RenderResult.queryByText("B")).never.toBeNil()
		ExpectFunction(Count).toBe(2)
		RenderResult.rerender(TypedReactModule.createElement(Parent, {
			footer = TypedReactModule.createElement("TextLabel", { Text = "Other" })
		}))
		ExpectFunction(RenderResult.queryByText("Other")).never.toBeNil()
		ExpectFunction(Count).toBe(3)
		ViewModelParentModule2()
	end)
	ItFunction("keeps one memoized View per module", function()
		-- upvalues: ExpectFunction (upval), Fixture (upval), FixtureView (upval)
		ExpectFunction(Fixture.react()).toBe(Fixture.react())
		ExpectFunction(Fixture.react()).never.toBe(FixtureView)
	end)
	ItFunction("re-renders with its parent when the View opts out with a reason", function()
		-- upvalues: DefineComponentModule (upval), viewModel (upval), loadFixtureView (upval), ExpectFunction (upval), FixtureView (upval), rendersOnParentRerender (upval), Fixture (upval)
		local Fixture1 = DefineComponentModule({ name = "Fixture" }, {
			viewModel = viewModel,
			extensions = {},
			view = {
				react = loadFixtureView,
				memo = { none = "rendered only inside a memoized parent View" }
			}
		})
		ExpectFunction(Fixture1.react()).toBe(FixtureView)
		ExpectFunction((rendersOnParentRerender(Fixture1))).toBe(2)
		ExpectFunction((rendersOnParentRerender(Fixture))).toBe(1)
	end)
	ItFunction("stays memoized when the opt-out's reason is empty", function()
		-- upvalues: DefineComponentModule (upval), viewModel (upval), loadFixtureView (upval), ExpectFunction (upval), FixtureView (upval), rendersOnParentRerender (upval)
		local Fixture = DefineComponentModule({ name = "Fixture" }, {
			viewModel = viewModel,
			extensions = {},
			view = { react = loadFixtureView, memo = { none = "" } }
		})
		ExpectFunction(Fixture.react()).never.toBe(FixtureView)
		ExpectFunction((rendersOnParentRerender(Fixture))).toBe(1)
	end)
end)