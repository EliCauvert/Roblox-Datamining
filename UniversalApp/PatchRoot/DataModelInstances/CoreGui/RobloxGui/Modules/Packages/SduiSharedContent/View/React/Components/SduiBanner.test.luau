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
local SduiBannerModule = require(Parent.SduiSharedContent.View.React.Components.SduiBanner)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiBannerModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(SduiBannerModule, p1)
	}))
end

DescribeFunction("SduiBanner", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy)
	for _, Size in { "Small", "Medium" } do
		ItFunction(`SHOULD draw the title and description of a {Size} banner`, function()
			-- upvalues: render (upval), Size (copy), ExpectFunction (upval)
			local Welcome = render({
				title = "Welcome",
				description = "Hello there",
				size = Size,
				primaryAction = function() end
			})
			ExpectFunction(Welcome.getByText("Welcome")).never.toBeNil()
			ExpectFunction(Welcome.getByText("Hello there")).never.toBeNil()
		end)
	end
end)