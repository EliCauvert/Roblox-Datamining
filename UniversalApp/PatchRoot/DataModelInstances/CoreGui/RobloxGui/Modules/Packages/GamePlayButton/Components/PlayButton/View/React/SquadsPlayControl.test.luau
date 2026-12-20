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
local SquadsPlayControlModule = require(script.Parent.SquadsPlayControl)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function heightAt(Size)
	-- upvalues: Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SquadsPlayControlModule (copy), WaitForLayoutModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Control = TypedReactModule.createElement(SquadsPlayControlModule, {
			text = "Join with Party",
			isDisabled = false,
			isMenuDisabled = false,
			isCompact = false,
			size = Size,
			onActivated = function() end,
			onMenuActivated = function() end
		})
	}))
	WaitForLayoutModule(RenderResult.container)
	local Y = RenderResult.container:FindFirstChild("Main", true).AbsoluteSize.Y
	ReactTestingLibraryModule.cleanup()
	
	return Y
end

DescribeFunction("SquadsPlayControl", function()
	-- upvalues: ItFunction (copy), heightAt (copy), FoundationModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD draw taller buttons for a larger layout buttonSize", function()
		-- upvalues: heightAt (upval), FoundationModule (upval), ExpectFunction (upval)
		local HeightAtResult = heightAt(FoundationModule.Enums.InputSize.Small)
		local HeightAtResult1 = heightAt(FoundationModule.Enums.InputSize.Large)
		ExpectFunction(HeightAtResult).toBeGreaterThan(0)
		ExpectFunction(HeightAtResult1).toBeGreaterThan(HeightAtResult)
	end)
end)