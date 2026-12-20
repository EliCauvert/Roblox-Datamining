local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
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
local config = {
	name = "Slot",
	viewModel = function(p1)
		return { title = p1.inputs(false).title }
	end
}
DescribeFunction("optional slot View renders", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), config (copy), SignalsReactModule (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), ActFunction (copy)
	ItFunction("SHOULD NOT re-render an open slot's View when a sibling slot opens", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config (upval), SignalsReactModule (upval), TypedReactModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ActFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local OptionalChild = ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: Signal (copy)
			return if Signal(p1 or false) then { title = "A" } else nil
		end)
		local OptionalChild1 = ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: Signal1 (copy)
			return if Signal1(p1 or false) then { title = "B" } else nil
		end)
		local Count = 0
		local Count1 = 0
		
		local function SlotView(p1)
			-- upvalues: SignalsReactModule (upval), TypedReactModule (upval)
			local UseSignalStateResult = SignalsReactModule.useSignalState(p1.slot)
			p1.onRender()
			
			return if UseSignalStateResult then TypedReactModule.createElement("Frame", { Name = UseSignalStateResult.title }) else nil
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(TypedReactModule.Fragment, nil, TypedReactModule.createElement(SlotView, {
			onRender = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			slot = OptionalChild
		}), TypedReactModule.createElement(SlotView, {
			onRender = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
			end,
			slot = OptionalChild1
		})))
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(true)
		end)
		ExpectFunction(Count1).toBeGreaterThan(1)
		ExpectFunction(Count).toBe(1)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end)
		ExpectFunction(Count).toBe(2)
		ViewModelParentModule2()
	end)
end)