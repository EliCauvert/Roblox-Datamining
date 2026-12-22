local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local ReactResult = require(script.Parent.Parent.Parent).react()

local function render(List)
	-- upvalues: Callback (copy), TypedReactModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), ReactResult (copy)
	Callback()
	local config = {
		messageComponent = TypedReactModule.createElement("Frame", { [TypedReactModule.Tag] = "data-testid=Message" }),
		undoButtonComponent = TypedReactModule.createElement("Frame", { [TypedReactModule.Tag] = "data-testid=Undo" })
	}
	
	for i, value in List do
		config[i] = value
	end
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(ReactResult, config)))
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("GameTileHiddenState View", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("draws the undo button only with an undo action", function()
		-- upvalues: render (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult = render({})
		ExpectFunction(RenderResult.queryByTestId("Message")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("Undo")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render({ onUndoActivated = function() end }).queryByTestId("Undo")).never.toBeNil()
	end)
end)