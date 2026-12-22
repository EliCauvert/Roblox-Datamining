local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FlyoutSidePanelViewModule = require(script.Parent.FlyoutSidePanelView)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1, OnDebugActivated)
	-- upvalues: Callback (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), FlyoutSidePanelViewModule (copy)
	Callback()
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Body = TypedReactModule.createElement(FlyoutSidePanelViewModule, {
			viewModel = {
				isDebugShown = SignalsModule.createComputed(function(_)
					-- upvalues: p1 (copy)
					return p1
				end),
				onDebugActivated = OnDebugActivated
			}
		})
	}))
end

DescribeFunction("FlyoutSidePanelView", function()
	-- upvalues: ItFunction (copy), render (copy), Callback1 (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw the Debug item and report a press", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local Count = 0
		Callback1(render(true, function()
			-- upvalues: Count (ref)
			Count += 1
		end).getByTestId("Debug"))
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD draw nothing while the Debug item is hidden", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render(false, function() end).queryByTestId("Debug")).toBeNil()
	end)
end)