local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local FixturesModule = require(Parent.RobloxAppHost.fixtures)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: SetRuntimeHostFunction (copy)
	SetRuntimeHostFunction(nil)
end)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ReactResult = require(Parent.MockRootDiscovery.MockRootDiscoveryPage).react()
DescribeFunction("RobloxAppHost", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), SetRuntimeHostFunction (copy), CreateTestRobloxAppHostModule (copy), FixturesModule (copy), Callback (copy), Parent (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("serves MockRootDiscovery its recorded greeting on page/v2", function()
		-- upvalues: SetRuntimeHostFunction (upval), CreateTestRobloxAppHostModule (upval), FixturesModule (upval), Callback (upval), Parent (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ExpectFunction (upval)
		SetRuntimeHostFunction((CreateTestRobloxAppHostModule({ fixtures = FixturesModule })))
		ExpectFunction(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Page = Callback(require(Parent.MockRootDiscovery.MockRootDiscoveryPage)).element(ReactResult)
		})).getByText("Hello from a recorded fixture")).toBeDefined()
	end)
end)