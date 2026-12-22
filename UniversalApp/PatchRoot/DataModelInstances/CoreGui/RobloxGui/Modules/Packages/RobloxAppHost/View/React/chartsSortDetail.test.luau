local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule()
end

local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local PagesNavigationStructureDefaultsModule = require(Parent.Pages.PagesNavigationStructureDefaults)
local UniversalAppRootPatchesModule = require(Parent.UniversalAppRoot.UniversalAppRootPatches)
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ReactResult = require(Parent.Charts.ChartsPage).react()
local GetChartsSortDetailRequest = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page.GetChartsSortDetailRequest

local _ = function(p1)
	-- upvalues: GetChartsSortDetailRequest (copy)
	return GetChartsSortDetailRequest.decode(if type(p1) == "string" then buffer.fromstring(p1) else p1)
end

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
DescribeFunction("Charts sort detail", function()
	-- upvalues: ItFunction (copy), RecordedFixturesModule (copy), Parent (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), Jest (copy), SetRuntimeHostFunction (copy), PagesRootModule (copy), CreateAppShellModule (copy), PagesNavigationStructureDefaultsModule (copy), UniversalAppRootPatchesModule (copy), InstallAppSduiModule (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), GetSduiActionHandlerRegistryModule (copy), GetSduiLoggerFunction (copy), GetChartsSortDetailRequest (copy), ExpectFunction (copy)
	ItFunction("SHOULD open GamesList with one request at navigate that inherits the Charts filters in its body", function()
		-- upvalues: RecordedFixturesModule (upval), Parent (upval), CreateTestRobloxAppHostModule (upval), Flags (upval), Jest (upval), SetRuntimeHostFunction (upval), PagesRootModule (upval), CreateAppShellModule (upval), PagesNavigationStructureDefaultsModule (upval), UniversalAppRootPatchesModule (upval), InstallAppSduiModule (upval), Callback (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), GetSduiActionHandlerRegistryModule (upval), GetSduiLoggerFunction (upval), GetChartsSortDetailRequest (upval), ExpectFunction (upval)
		local RecordedFixturesModuleResult = RecordedFixturesModule(require(Parent.PageFixtures.PageFixtures))
		RecordedFixturesModuleResult["/charts-api/v1/charts-sort-detail"] = { status = 200, body = "" }
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ flags = Flags, fixtures = RecordedFixturesModuleResult })
		local RequestFunction = TestRobloxAppHostModule.transport.request
		local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
		Request.mockImplementation(function(p1, p2, ...)
			-- upvalues: RequestFunction (copy)
			return if string.find(p1.url, "/charts-api/v1/charts-sort-detail", 1, true) then function() end else RequestFunction(p1, p2, ...)
		end)
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		local AppShellModule = CreateAppShellModule({
			registry = PagesRootModule.create(),
			navigationStructure = PagesNavigationStructureDefaultsModule.create(UniversalAppRootPatchesModule),
			display = TestRobloxAppHostModule.getDisplayStore()
		})
		local Copy = table.clone(TestRobloxAppHostModule)
		Copy.navigation = AppShellModule.navigation
		SetRuntimeHostFunction(Copy)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local _ = InstallAppSduiModule()
		AppShellModule.navigation.navigate("Games")
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				Page = Callback(require(Parent.Charts.ChartsPage)).element(ReactResult, {})
			})
		}))
		local SduiActionHandlerRegistryModule = GetSduiActionHandlerRegistryModule()
		local config = {
			appPage = "Games",
			configKey = "ChartsPage",
			dependencies = { logger = GetSduiLoggerFunction() }
		}
		ReactTestingLibraryModule.act(function()
			-- upvalues: SduiActionHandlerRegistryModule (copy), config (copy)
			SduiActionHandlerRegistryModule.get("ApplyChartsFilter").handler({
				actionType = "ApplyChartsFilter",
				actionParams = { filterSelections = { device = "phone" } }
			}, {}, config)
		end)
		local CountCalls = #Request.mock.calls
		local Body = Request.mock.calls[CountCalls][1].body
		local SessionId = GetChartsSortDetailRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body).session_id
		ReactTestingLibraryModule.act(function()
			-- upvalues: SduiActionHandlerRegistryModule (copy), config (copy)
			SduiActionHandlerRegistryModule.get("OpenChartsSortDetail").handler({
				actionType = "OpenChartsSortDetail",
				actionParams = { sortId = "sort-a" }
			}, {}, config)
		end)
		ExpectFunction(AppShellModule.navigation.currentRoute()).toBe("GamesList")
		ExpectFunction(#Request.mock.calls).toBe(CountCalls + 1)
		local CallEntry = Request.mock.calls[CountCalls + 1][1]
		ExpectFunction(CallEntry.method).toBe("POST")
		ExpectFunction((string.find(CallEntry.url, "/charts-api/v1/charts-sort-detail", 1, true))).never.toBeNil()
		local Body1 = CallEntry.body
		local DecodeResult = GetChartsSortDetailRequest.decode(if type(Body1) == "string" then buffer.fromstring(Body1) else Body1)
		ExpectFunction(DecodeResult.sort_id).toBe("sort-a")
		ExpectFunction(DecodeResult.device).toBe("phone")
		ExpectFunction(DecodeResult.session_id).never.toBe("")
		ExpectFunction(DecodeResult.session_id).toBe(SessionId)
		local Count = #AppShellModule.state.pageStack(false)
		AppShellModule.navigation.replace("GamesList", { sortId = "sort-b", pageContext = "Games" })
		ExpectFunction(#Request.mock.calls).toBe(CountCalls + 2)
		local Body2 = Request.mock.calls[CountCalls + 2][1].body
		ExpectFunction(GetChartsSortDetailRequest.decode(if type(Body2) == "string" then buffer.fromstring(Body2) else Body2).sort_id).toBe("sort-b")
		AppShellModule.navigation.replace("GamesList", { sortId = "sort-c", pageContext = "Games" })
		ExpectFunction(#Request.mock.calls).toBe(CountCalls + 3)
		local Body3 = Request.mock.calls[CountCalls + 3][1].body
		ExpectFunction(GetChartsSortDetailRequest.decode(if type(Body3) == "string" then buffer.fromstring(Body3) else Body3).sort_id).toBe("sort-c")
		ExpectFunction(#AppShellModule.state.pageStack(false)).toBe(Count)
		ExpectFunction(AppShellModule.navigation.currentRoute()).toBe("GamesList")
		AppShellModule.navigation.goBack()
		ExpectFunction(AppShellModule.navigation.currentRoute()).toBe("Games")
		AppShellModule.destroy()
	end)
end)