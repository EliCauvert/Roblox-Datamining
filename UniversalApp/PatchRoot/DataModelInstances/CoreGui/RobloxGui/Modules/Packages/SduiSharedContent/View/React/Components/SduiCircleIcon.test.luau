local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiCircleIconModule = require(Parent.SduiSharedContent.View.React.Components.SduiCircleIcon)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiCircleIconModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(SduiCircleIconModule, p1)
	}))
end

DescribeFunction("SduiCircleIcon", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), render (copy)
	ItFunction("SHOULD draw the named icon inside the circle", function()
		-- upvalues: ExpectFunction (upval), render (upval)
		ExpectFunction(render({ iconName = "home", iconSize = "Medium" }).getByText("home")).never.toBeNil()
	end)
	ItFunction("SHOULD draw no icon when the server names none", function()
		-- upvalues: ExpectFunction (upval), render (upval)
		ExpectFunction(render({}).queryByText("home")).toBeNil()
	end)
end)