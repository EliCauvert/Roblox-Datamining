local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.mock(Parent.TetheredPopover.Components.TetheredPopover, function()
	-- upvalues: Parent (copy)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return {
		react = function()
			-- upvalues: TypedReactModule (copy)
			return function(p1)
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(600, 900)
				}, p1.renderContent(function() end))
			end
		end
	}
end)
local PopForcePickerViewModule = require(script.Parent.PopForcePickerView)
local PopForcePickerSampleModule = require(Parent.Dev.GamePlayButtonDev.PopForcePickerSample)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: Callback (copy), PopForcePickerSampleModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), PopForcePickerViewModule (copy), WaitForLayoutModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	local PopForcePickerSampleModuleResult = PopForcePickerSampleModule()
	local List = {}
	
	for i = 1, p1 do
		table.insert(List, { popCode = `P{i}`, rttMs = i })
	end
	function PopForcePickerSampleModuleResult.rows()
		-- upvalues: List (copy)
		return List
	end
	
	function PopForcePickerSampleModuleResult.maxHeight(): number
		return 200
	end
	
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		View = TypedReactModule.createElement(PopForcePickerViewModule, { viewModel = PopForcePickerSampleModuleResult })
	}))
	WaitForLayoutModule(RenderResult.container)
	
	return (RenderResult.getByTestId("pop-picker-menu"))
end

DescribeFunction("PopForcePickerView menu height", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy)
	ItFunction("SHOULD stop at the cap when the rows are taller than it", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render(30).AbsoluteSize.Y).toBe(200)
	end)
	ItFunction("SHOULD hug its rows under the cap", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		local RenderResult = render(0)
		ExpectFunction(RenderResult.AbsoluteSize.Y).toBeGreaterThan(0)
		ExpectFunction(RenderResult.AbsoluteSize.Y).toBeLessThan(200)
	end)
end)