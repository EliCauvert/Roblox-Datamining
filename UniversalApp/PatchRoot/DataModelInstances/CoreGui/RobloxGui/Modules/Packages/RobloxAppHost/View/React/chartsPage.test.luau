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
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)

local function _()
	-- upvalues: InstallAppSduiModule (copy)
	return InstallAppSduiModule({})
end

local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local PagesRootModule = require(Parent.Pages.PagesRoot)
local UniversalAppRootPatchesModule = require(Parent.UniversalAppRoot.UniversalAppRootPatches)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local HttpService = game:GetService("HttpService")
local RecordedChartsFeedModule = require(Parent.RobloxAppHost.recordedChartsFeed)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local ReactResult = require(Parent.Charts.ChartsPage).react()
local GetChartsPageRequest = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page.GetChartsPageRequest

local _ = function(p1)
	-- upvalues: GetChartsPageRequest (copy)
	return GetChartsPageRequest.decode(if type(p1) == "string" then buffer.fromstring(p1) else p1)
end

local Path = require(Parent.PageFixtures.PageFixtures).Charts.fixtures.path

local function chartsCalls(Request)
	-- upvalues: Path (copy)
	local List = {}
	
	for _, call in Request.mock.calls do
		if string.find(call[1].url, Path, 1, true) then
			table.insert(List, call)
		end
	end
	return List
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
local FirstCarouselTitleResult = RecordedChartsFeedModule.firstCarouselTitle(HttpService:JSONDecode(require(Parent.PageFixtures.PageFixtures).Charts.fixtures.load().response))
DescribeFunction("Charts page", function()
	-- upvalues: ItFunction (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), RecordedFixturesModule (copy), Parent (copy), Jest (copy), SetRuntimeHostFunction (copy), InstallAppSduiModule (copy), GetSduiLoadTimerFunction (copy), PagesRootModule (copy), CreateAppShellModule (copy), UniversalAppRootPatchesModule (copy), ExpectFunction (copy), chartsCalls (copy), Callback (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), Path (copy), GetChartsPageRequest (copy), FirstCarouselTitleResult (copy), GetSduiLoggerFunction (copy), GetSduiActionHandlerRegistryModule (copy), SignalsModule (copy)
	ItFunction("SHOULD fetch the page, mirror its session, and fetch again with the filters ApplyChartsFilter selects", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), Flags (upval), RecordedFixturesModule (upval), Parent (upval), Jest (upval), SetRuntimeHostFunction (upval), InstallAppSduiModule (upval), GetSduiLoadTimerFunction (upval), PagesRootModule (upval), CreateAppShellModule (upval), UniversalAppRootPatchesModule (upval), ExpectFunction (upval), chartsCalls (upval), Callback (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), Path (upval), GetChartsPageRequest (upval), FirstCarouselTitleResult (upval), GetSduiLoggerFunction (upval), GetSduiActionHandlerRegistryModule (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			flags = Flags,
			fixtures = RecordedFixturesModule(require(Parent.PageFixtures.PageFixtures))
		})
		local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
		local SetMetadata = Jest.spyOn(TestRobloxAppHostModule.session, "setMetadata")
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local _ = InstallAppSduiModule({})
		local List = {}
		local SduiLoadTimer = GetSduiLoadTimerFunction()
		local Report = SduiLoadTimer.report
		
		function SduiLoadTimer.report(Surface, Route, Record)
			-- upvalues: List (copy)
			table.insert(List, { surface = Surface, route = Route, record = Record })
		end
		
		local AppShellModule = CreateAppShellModule({
			registry = PagesRootModule.create(),
			navigationStructure = PagesRootModule.createNavigationStructure(UniversalAppRootPatchesModule),
			display = TestRobloxAppHostModule.getDisplayStore()
		})
		AppShellModule.navigation.navigate("Games")
		ExpectFunction(#chartsCalls(Request)).toBe(1)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
				Page = Callback(require(Parent.Charts.ChartsPage)).element(ReactResult, {})
			})
		}))
		ExpectFunction(#chartsCalls(Request)).toBe(1)
		local ChartsCallsResultEntry = chartsCalls(Request)[1][1]
		ExpectFunction(ChartsCallsResultEntry.method).toBe("POST")
		ExpectFunction((string.find(ChartsCallsResultEntry.url, Path, 1, true))).never.toBeNil()
		ExpectFunction(ChartsCallsResultEntry.onMessage).toBeNil()
		local Body = ChartsCallsResultEntry.body
		local DecodeResult = GetChartsPageRequest.decode(if type(Body) == "string" then buffer.fromstring(Body) else Body)
		ExpectFunction(DecodeResult.session_id).never.toBe("")
		ExpectFunction(DecodeResult.hydration_stream_enabled).toBeNil()
		ExpectFunction(DecodeResult.collection_layout).toBeNil()
		ExpectFunction(DecodeResult.device).toBe("")
		ExpectFunction(SetMetadata).toHaveBeenCalledWith("discoverPageSessionInfo", "discoverSessionId", DecodeResult.session_id)
		ExpectFunction(RenderResult.queryByTestId("--page-discover")).never.toBeNil()
		ExpectFunction(RenderResult.queryByTestId("page-discover")).toBeNil()
		ExpectFunction(RenderResult.queryByText(FirstCarouselTitleResult)).never.toBeNil()
		local FreezeResult = require(Parent.SduiBuilder.sduiContextRouteInfo).freeze({
			appPage = "Games",
			configKey = "ChartsPage",
			dependencies = { logger = GetSduiLoggerFunction() }
		}, {
			route = {},
			pageData = {},
			entry = { key = "Games-1", name = "Games", scope = {} }
		})
		local ApplyChartsFilter = GetSduiActionHandlerRegistryModule().get("ApplyChartsFilter")
		local CountList = #List
		ReactTestingLibraryModule.act(function()
			-- upvalues: ApplyChartsFilter (copy), FreezeResult (copy)
			ApplyChartsFilter.handler({
				actionType = "ApplyChartsFilter",
				actionParams = { filterSelections = { device = "phone" } }
			}, {}, FreezeResult)
		end)
		ExpectFunction(#List).toBe(CountList + 1)
		ExpectFunction(List[CountList + 1].surface).toBe("ChartsPage")
		ExpectFunction(List[CountList + 1].record.startSource).toBe("filter_refetch")
		ExpectFunction(List[CountList + 1].route).toBe("Games")
		ExpectFunction(#chartsCalls(Request)).toBe(2)
		local Body1 = chartsCalls(Request)[2][1].body
		local DecodeResult1 = GetChartsPageRequest.decode(if type(Body1) == "string" then buffer.fromstring(Body1) else Body1)
		ExpectFunction(DecodeResult1.device).toBe("phone")
		ExpectFunction(DecodeResult1.session_id).never.toBe(DecodeResult.session_id)
		ExpectFunction(RenderResult.queryByText(FirstCarouselTitleResult)).never.toBeNil()
		local LoadMoreFromApi = GetSduiActionHandlerRegistryModule().get("LoadMoreFromApi")
		ReactTestingLibraryModule.act(function()
			-- upvalues: LoadMoreFromApi (copy), FreezeResult (copy)
			LoadMoreFromApi.handler({
				actionType = "LoadMoreFromApi",
				actionParams = { surfaceKey = "ChartsPage", configKey = "ChartsPage" }
			}, {}, FreezeResult)
		end)
		ExpectFunction(#chartsCalls(Request)).toBe(3)
		local Body2 = chartsCalls(Request)[3][1].body
		local DecodeResult2 = GetChartsPageRequest.decode(if type(Body2) == "string" then buffer.fromstring(Body2) else Body2)
		ExpectFunction(DecodeResult2.feed_page_token ~= "").toBe(true)
		ExpectFunction(DecodeResult2.session_id).toBe(DecodeResult1.session_id)
		ExpectFunction(DecodeResult2.device).toBe("phone")
		ExpectFunction(DecodeResult2.client_capabilities).never.toBeNil()
		ExpectFunction(DecodeResult2.cached_roblox_component_to_template_id).never.toBeNil()
		ExpectFunction(#List).toBe(CountList + 2)
		ExpectFunction(List[CountList + 2].surface).toBe("ChartsPage")
		ExpectFunction(List[CountList + 2].record.startSource).toBe("loadMore")
		SduiLoadTimer.report = Report
		AppShellModule.destroy()
	end)
	ItFunction("SHOULD run no more effects than lua-apps for the fetch (1) and the session mirror (1) at navigation", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), Flags (upval), RecordedFixturesModule (upval), Parent (upval), Jest (upval), SetRuntimeHostFunction (upval), InstallAppSduiModule (upval), TypedReactModule (upval), SignalsModule (upval), PagesRootModule (upval), CreateAppShellModule (upval), UniversalAppRootPatchesModule (upval), Callback (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), ReactResult (upval), ExpectFunction (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			flags = Flags,
			fixtures = RecordedFixturesModule(require(Parent.PageFixtures.PageFixtures))
		})
		local RequestFunction = TestRobloxAppHostModule.transport.request
		local Request = Jest.spyOn(TestRobloxAppHostModule.transport, "request")
		local SetSession = Jest.spyOn(TestRobloxAppHostModule.session, "setSession")
		SetRuntimeHostFunction(TestRobloxAppHostModule)
		require(Parent.AppSdui.View.React.registerAppSdui)()
		local Count = InstallAppSduiModule({})
		Count = 0
		local Flag = false
		local v1 = nil
		local t = {}
		local Count1 = 0
		Request.mockImplementation(function(...)
			-- upvalues: Flag (ref), Count (ref), RequestFunction (copy)
			if Flag then
				Count += 1
			end
			return RequestFunction(...)
		end)
		local UseEffectFunction = TypedReactModule.useEffect
		local CreateEffectFunction = SignalsModule.createEffect
		
		function TypedReactModule.useEffect(Callback, ...)
			-- upvalues: UseEffectFunction (copy), Flag (ref)
			return UseEffectFunction(function(...)
				-- upvalues: Flag (upval), Callback (copy)
				Flag = true
				local CallbackResult = Callback(...)
				Flag = false
				
				return CallbackResult
			end, ...)
		end
		
		function SignalsModule.createEffect(Callback, ...)
			-- upvalues: Count1 (ref), CreateEffectFunction (copy), v1 (ref)
			Count1 += 1
			local Count: number = Count1
			
			return CreateEffectFunction(function(...)
				-- upvalues: v1 (upval), Count (copy), Callback (copy)
				local v2 = v1
				v1 = Count
				local CallbackResult = Callback(...)
				v1 = v2
				
				return CallbackResult
			end, ...)
		end
		
		SetSession.mockImplementation(function()
			-- upvalues: v1 (ref), t (copy)
			if v1 ~= nil then
				t[v1] = true
			end
		end)
		local Success, Result = pcall(function()
			-- upvalues: PagesRootModule (upval), CreateAppShellModule (upval), UniversalAppRootPatchesModule (upval), TestRobloxAppHostModule (copy), Callback (upval), Parent (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval)
			local AppShellModule = CreateAppShellModule({
				registry = PagesRootModule.create(),
				navigationStructure = PagesRootModule.createNavigationStructure(UniversalAppRootPatchesModule),
				display = TestRobloxAppHostModule.getDisplayStore()
			})
			AppShellModule.navigation.navigate("Games")
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Sdui = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
					Page = Callback(require(Parent.Charts.ChartsPage)).element(ReactResult, {})
				})
			}))
			AppShellModule.destroy()
		end)
		TypedReactModule.useEffect = UseEffectFunction
		SignalsModule.createEffect = CreateEffectFunction
		
		if not Success then
			error(Result, 0)
		end
		ExpectFunction(#Request.mock.calls).toBeGreaterThan(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
		local Count2 = 0
		
		for _ in t do
			Count2 += 1
		end
		ExpectFunction(Count2).toBeGreaterThan(0)
		ExpectFunction(Count2).toBeLessThanOrEqual(1)
	end)
end)