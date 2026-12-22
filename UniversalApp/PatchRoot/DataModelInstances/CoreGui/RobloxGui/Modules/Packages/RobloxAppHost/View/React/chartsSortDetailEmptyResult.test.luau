local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local SduiLoggerTelemetryModule = require(Parent.SduiBuilder.Generated.SduiLoggerTelemetry)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local PageFixturesModule1 = require(Parent.RobloxAppHost.pageFixtures)
local ReactResult = require(Parent.ChartsSortDetail.ChartsSortDetailPage).react()
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), SetRuntimeHostFunction (copy), Jest (copy)
	ReactTestingLibraryModule.cleanup()
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)
ItFunction("SHOULD report the missing content once, not throw, and draw no empty state of its own", function()
	-- upvalues: PageFixturesModule (copy), CreateTestRobloxAppHostModule (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), PageFixturesModule1 (copy), Jest (copy), SduiLoggerTelemetryModule (copy), SetRuntimeHostFunction (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), Callback1 (copy)
	local Fixtures = PageFixturesModule.ChartsSortDetail.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = AllOnHostFlagsModule(DefaultHostFlagsModule()),
		fixtures = PageFixturesModule1({
			ChartsSortDetail = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy)
						return { response = Fixtures.load().responseEmpty }
					end
				}
			}
		})
	})
	local List = {}
	Jest.spyOn(TestRobloxAppHostModule.analytics, "logEvent").mockImplementation(function(p1, p2)
		-- upvalues: List (copy)
		table.insert(List, { eventName = p1.eventName, customFields = p2.customFields })
	end)
	
	local function reports()
		-- upvalues: List (copy), SduiLoggerTelemetryModule (upval)
		local List1 = {}
		
		for _, value in List do
			if value.eventName == SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorDetails then
				table.insert(List1, value.customFields)
			end
		end
		return List1
	end
	
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	TestRobloxAppHostModule.navigation.navigate("GamesList", { sortId = "top-playing-now" })
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	local CallbackResult = Callback(PageFixturesModule.ChartsSortDetail.load(), {
		name = "GamesList",
		routeParameters = { sortId = "top-playing-now" }
	})
	ExpectFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), CallbackResult (copy), ReactResult (upval)
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				Window = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 600) }, { Page = CallbackResult.element(ReactResult, {}) })
			})
		}))
	end).never.toThrow()
	Callback1(function()
		-- upvalues: ExpectFunction (upval), CallbackResult (copy)
		ExpectFunction(CallbackResult.viewModel.hasRoot(false)).toBe(true)
	end)
	Callback1(function()
		-- upvalues: ExpectFunction (upval), reports (copy)
		ExpectFunction(#reports()).toBe(1)
	end)
	local ReportsResult = reports()
	ExpectFunction(#ReportsResult).toBe(1)
	ExpectFunction((tostring(ReportsResult[1].errorType))).toContain("FailedToBuildChildren")
	ExpectFunction(ReportsResult[1].componentType).toBe("VerticalFeed")
	ExpectFunction(ReportsResult[1].name).toBe("SduiListContent")
	ExpectFunction((typeof(ReportsResult[1].message))).toBe("string")
	ExpectFunction(#CallbackResult.viewModel.listItems(false)).toBe(0)
end)