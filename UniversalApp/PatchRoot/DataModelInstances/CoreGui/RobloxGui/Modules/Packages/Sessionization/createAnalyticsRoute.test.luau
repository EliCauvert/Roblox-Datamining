local Parent = script:FindFirstAncestor("Sessionization").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local AnalyticsNameOfModule = require(script.Parent.analyticsNameOf)
local CreateAnalyticsRouteModule = require(script.Parent.createAnalyticsRoute)
local CreateNavigationStateModule = require(Parent.AppShell.createNavigationState)
local SessionsModule = require(script.Parent.Generated.Sessions)
local NavigationSessionHarnessModule = require(Parent.Dev.SessionizationDev.navigationSessionHarness)
local NavigationSessionScenarioModule = require(Parent.Dev.SessionizationDev.navigationSessionScenario)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function createStructure()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy)
	return ShellTestStructureModule({
		initial = "HomeContainer",
		bar = { "HomeContainer", "Chat" },
		containers = {
			HomeContainer = { initial = "Home", views = { "Home", "Games" } }
		},
		contextual = { "Startup", "Landing" },
		pages = {
			AppLayoutsModule.page("HomeSortDetail", { parent = "Home" }),
			AppLayoutsModule.page("ExperienceDetail"),
			AppLayoutsModule.page("Unported")
		},
		transients = {
			AppLayoutsModule.transient("GameFilterMenuPeekView", { sheet = {} }),
			AppLayoutsModule.transient("CheckboxFeedbackFormModal", { dialog = {} })
		}
	})
end

local function describeRoute(List)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, `{value.route}={value.identity.name}:{value.detail or "-"}`)
	end
	return List1
end

DescribeFunction("createAnalyticsRoute", function()
	-- upvalues: ItFunction (copy), Callback (copy), createStructure (copy), CreateNavigationStateModule (copy), CreateAnalyticsRouteModule (copy), NavigationSessionScenarioModule (copy), ExpectFunction (copy), describeRoute (copy), AnalyticsNameOfModule (copy)
	ItFunction("projects the routed stack, then the declared transients, with each route's identity and detail", function()
		-- upvalues: Callback (upval), createStructure (upval), CreateNavigationStateModule (upval), CreateAnalyticsRouteModule (upval), NavigationSessionScenarioModule (upval), ExpectFunction (upval), describeRoute (upval)
		Callback()
		local Structure = createStructure()
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Structure.registry, Structure.store)
		local List = {}
		local AnalyticsRouteModule = CreateAnalyticsRouteModule(NavigationStateModule, NavigationSessionScenarioModule.ROUTES, {
			onUnmapped = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		ExpectFunction((describeRoute(AnalyticsRouteModule(false)))).toEqual({ "Home=Home:-" })
		NavigationStateModule2.navigate("HomeSortDetail", { sortId = "top", pageContext = "Deeplink" })
		ExpectFunction((describeRoute(AnalyticsRouteModule(false)))).toEqual({ "Home=Home:-", "HomeSortDetail=DeeplinkGamesList:top" })
		local AnalyticsRouteModuleResult = AnalyticsRouteModule(false)
		NavigationStateModule2.navigate("CheckboxFeedbackFormModal")
		ExpectFunction(AnalyticsRouteModule(false)).toBe(AnalyticsRouteModuleResult)
		NavigationStateModule2.dismiss()
		NavigationStateModule2.navigate("ExperienceDetail", { universeId = 7 })
		NavigationStateModule2.navigate("GameFilterMenuPeekView")
		ExpectFunction((describeRoute(AnalyticsRouteModule(false)))).toEqual({
			"Home=Home:-",
			"HomeSortDetail=DeeplinkGamesList:top",
			"ExperienceDetail=ExperienceDetail:7",
			"GameFilterMenuPeekView=GameFilterMenuPeekView:-"
		})
		NavigationStateModule2.dismiss()
		NavigationStateModule2.navigate("Unported")
		NavigationStateModule2.goBack()
		NavigationStateModule2.navigate("Unported")
		ExpectFunction(describeRoute(AnalyticsRouteModule(false))[4]).toBe("Unported=Unported:-")
		ExpectFunction(List).toEqual({ "Unported" })
	end)
	ItFunction("counts nothing for a dev registry's empty table, and keeps the route's own name", function()
		-- upvalues: Callback (upval), createStructure (upval), CreateNavigationStateModule (upval), CreateAnalyticsRouteModule (upval), ExpectFunction (upval), describeRoute (upval)
		Callback()
		local Structure = createStructure()
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Structure.registry, Structure.store)
		local List = {}
		local AnalyticsRouteModule = CreateAnalyticsRouteModule(NavigationStateModule, {}, {
			onUnmapped = function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end
		})
		NavigationStateModule2.navigate("Unported")
		ExpectFunction(describeRoute(AnalyticsRouteModule(false))[2]).toBe("Unported=Unported:-")
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("names a route for analytics by its row, its byParameter pick, or its own name", function()
		-- upvalues: NavigationSessionScenarioModule (upval), ExpectFunction (upval), AnalyticsNameOfModule (upval)
		local ROUTES = NavigationSessionScenarioModule.ROUTES
		ExpectFunction(AnalyticsNameOfModule(ROUTES, "HomeSortDetail", { sortId = "top" })).toBe("GamesList")
		ExpectFunction(AnalyticsNameOfModule(ROUTES, "HomeSortDetail", { pageContext = "Deeplink" })).toBe("DeeplinkGamesList")
		ExpectFunction(AnalyticsNameOfModule(ROUTES, "Unported")).toBe("Unported")
	end)
end)

local function runShimmed(DEEPLINKSTEPS)
	-- upvalues: Callback (copy), createStructure (copy), CreateNavigationStateModule (copy), CreateAnalyticsRouteModule (copy), NavigationSessionScenarioModule (copy), NavigationSessionHarnessModule (copy), SessionsModule (copy), SignalsModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local Structure = createStructure()
	local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Structure.registry, Structure.store, { initial = "Startup" })
	local AnalyticsRouteModule = CreateAnalyticsRouteModule(NavigationStateModule, NavigationSessionScenarioModule.ROUTES, { onUnmapped = function() end })
	local FakeEngine = NavigationSessionHarnessModule.createFakeEngine()
	CallbackResult.session = FakeEngine
	local Startup = NavigationSessionHarnessModule.createLuaAppsSessionManager(NavigationSessionScenarioModule.SESSION_TYPES, FakeEngine, "Startup")
	Startup.mount()
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: Startup (copy), NavigationSessionHarnessModule (upval), AnalyticsRouteModule (copy)
		Startup.processRoute(NavigationSessionHarnessModule.toLegacyRoute(AnalyticsRouteModule(p1)))
	end)
	local v1 = 1
	
	for _, dEEPLINKSTEP in DEEPLINKSTEPS do
		dEEPLINKSTEP.run(NavigationStateModule2, SessionsModule)
		ExpectFunction({
			step = dEEPLINKSTEP.name,
			calls = { table.unpack(FakeEngine.calls, v1) }
		}).toEqual({ step = dEEPLINKSTEP.name, calls = dEEPLINKSTEP.expected })
		v1 = #FakeEngine.calls + 1
	end
	Effect()
end

DescribeFunction("sessions, hosted in lua-apps", function()
	-- upvalues: ItFunction (copy), runShimmed (copy), NavigationSessionScenarioModule (copy)
	ItFunction("gives the engine lua-apps' calls for every edge case", function()
		-- upvalues: runShimmed (upval), NavigationSessionScenarioModule (upval)
		runShimmed(NavigationSessionScenarioModule.STEPS)
	end)
	ItFunction("gives the engine the catalogue's calls for every session row", function()
		-- upvalues: runShimmed (upval), NavigationSessionScenarioModule (upval)
		runShimmed({
			NavigationSessionScenarioModule.STEPS[1],
			table.unpack(NavigationSessionScenarioModule.CATALOGUE_STEPS)
		})
	end)
	ItFunction("gives the engine lua-apps' calls for a deep link at launch", function()
		-- upvalues: runShimmed (upval), NavigationSessionScenarioModule (upval)
		runShimmed(NavigationSessionScenarioModule.DEEP_LINK_STEPS)
	end)
end)