local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = nil
Jest.mock(script.Parent.reportShellError, function()
	-- upvalues: Jest (copy), List (ref)
	local RequireActualResult = Jest.requireActual(script.Parent.reportShellError)
	
	return function(p1, p2)
		-- upvalues: List (upval), RequireActualResult (copy)
		if List then
			table.insert(List, p1)
			
			return
		else
			RequireActualResult(p1, p2)
		end
	end
end)
local SignalsModule = require(Parent.Signals)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local NavigationDrawerTelemetryModule = require(script.Parent.Generated.NavigationDrawerTelemetry)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: List (ref)
	List = nil
end)
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List1 (copy)
	for i = #List1, 1, -1 do
		List1[i]()
	end
	table.clear(List1)
end)

local function setup()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List1 (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Insights" },
		pages = { AppLayoutsModule.page("Settings") },
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} }),
			AppLayoutsModule.transient("Share", { isAppWide = true }),
			AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List1, AppShellModule.destroy)
	
	return CallbackResult, AppShellModule, AppShellModule.requests, CallbackResult2
end

local function events(p1)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if string.sub(value.config.eventName, 1, 6) ~= "LuaApp" then
			local TelemetryCallHasData = assert(value.data, "telemetry call has data")
			local TelemetryDataHasCustomFields = assert(TelemetryCallHasData.customFields, "telemetry data has customFields")
			table.insert(List, {
				value.config.eventName,
				TelemetryCallHasData.eventContext,
				if TelemetryDataHasCustomFields.rootPageTitle == nil then TelemetryDataHasCustomFields.source else TelemetryDataHasCustomFields.rootPageTitle
			})
		end
	end
	return List
end

local function routeNames(p2)
	local List = {}
	
	for _, value in p2.state.routeStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("NavigationDrawer", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), AppLayoutsModule (copy), setup (copy), routeNames (copy), events (copy), NavigationDrawerTelemetryModule (copy), GetPlatformTargetModule (copy), List (ref), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List1 (copy)
	ItFunction("a second drawer route fails the registry", function()
		-- upvalues: ExpectFunction (upval), AppLayoutsModule (upval)
		ExpectFunction(function()
			-- upvalues: AppLayoutsModule (upval)
			AppLayoutsModule.root({
				pages = { AppLayoutsModule.page("Home") },
				transients = {
					AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} }),
					AppLayoutsModule.transient("Other", { isAppWide = true, drawer = {} })
				}
			})
		end).toThrow("one drawer route per app")
		ExpectFunction(function()
			-- upvalues: AppLayoutsModule (upval)
			AppLayoutsModule.transient("Drawer", { drawer = {} })
		end).toThrow("app-wide")
	end)
	ItFunction("open logs luaPageLoad + open with the source, and gives it a route entry outside every Screen Context", function()
		-- upvalues: setup (upval), ExpectFunction (upval), routeNames (upval), events (upval), NavigationDrawerTelemetryModule (upval), GetPlatformTargetModule (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		table.clear(SetupResult.recorded.telemetry)
		SetupResult3.showDrawer("AppNavRail")
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
		ExpectFunction(SetupResult2.drawer(false).entry.name).toBe("Drawer")
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home" })
		ExpectFunction(SetupResult2.navigation.isOnScreen("Drawer")(false)).toBe(true)
		ExpectFunction((events(SetupResult))).toEqual({
			{
				NavigationDrawerTelemetryModule.eventNames.luaPageLoad,
				"AppRouter",
				"AppNavRail"
			},
			{
				NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_open,
				"flyout_open",
				"AppNavRail"
			}
		})
		local PageLoadHasData = assert(SetupResult.recorded.telemetry[1].data, "pageLoad has data")
		local PageLoadHasCustomFields = assert(PageLoadHasData.customFields, "pageLoad has customFields")
		ExpectFunction(PageLoadHasCustomFields.page).toBe("more")
		ExpectFunction(PageLoadHasData.legacyOverrideTargetForEventIngest).toBe(GetPlatformTargetModule())
		ExpectFunction((typeof(PageLoadHasCustomFields.locale))).toBe("string")
		local TelemetryEntry = SetupResult.recorded.telemetry[2]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_open)
		local FlyoutOpenHasData = assert(TelemetryEntry.data, "flyout open has data")
		local FlyoutOpenHasCustomFields = assert(FlyoutOpenHasData.customFields, "flyout open has customFields")
		ExpectFunction(FlyoutOpenHasData.standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaceInstanceId,
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		ExpectFunction(FlyoutOpenHasCustomFields.integration_id).toBe("")
		ExpectFunction((typeof(FlyoutOpenHasCustomFields.local_timestamp))).toBe("number")
	end)
	ItFunction("showDrawer while open is a no-op", function()
		-- upvalues: setup (upval), ExpectFunction (upval), events (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult3.showDrawer("AppNavRail")
		local DrawerResult = SetupResult2.drawer(false)
		table.clear(SetupResult.recorded.telemetry)
		SetupResult3.showDrawer("Home")
		ExpectFunction(SetupResult2.drawer(false)).toBe(DrawerResult)
		ExpectFunction((events(SetupResult))).toEqual({})
	end)
	ItFunction("is not navigable", function()
		-- upvalues: setup (upval), List (upval), ExpectFunction (upval)
		local _, SetupResult2, _ = setup()
		local t = {}
		List = t
		ExpectFunction(SetupResult2.commands.navigate("Drawer")).toBe(false)
		ExpectFunction(#t).toBe(1)
		ExpectFunction(SetupResult2.drawer(false)).toBeNil()
	end)
	ItFunction("a Drawer opened over a page with an open menu closes the menu; the first Back closes the Drawer", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		SetupResult2.tethered.open("menu")
		ExpectFunction(SetupResult2.tethered.openKey(false)).toBe("menu")
		SetupResult3.showDrawer("AppNavRail")
		ExpectFunction(SetupResult2.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult2.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult3.drawerClosing(false)).toBe(true)
	end)
	ItFunction("Back closes it, logs the close, and keeps the entry for the slide-out", function()
		-- upvalues: setup (upval), ExpectFunction (upval), events (upval), NavigationDrawerTelemetryModule (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult3.showDrawer("AppNavRail")
		table.clear(SetupResult.recorded.telemetry)
		ExpectFunction(SetupResult2.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(false)
		ExpectFunction(SetupResult2.navigation.isOnScreen("Drawer")(false)).toBe(false)
		ExpectFunction((events(SetupResult))).toEqual({
			{
				NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_close,
				"flyout_close",
				"focus-navigation-back"
			}
		})
		ExpectFunction(SetupResult.recorded.telemetry[1].config.eventName).toBe(NavigationDrawerTelemetryModule.eventNames.coreui_flyout_side_panel_close)
		local Entry = SetupResult2.drawer(false).entry
		ExpectFunction(Entry.scope.isDisposed()).toBe(false)
		SetupResult.advance(0.3)
		ExpectFunction(SetupResult2.drawer(false)).toBeNil()
		ExpectFunction(Entry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("Back while closing is no lock: it goes on down the chain", function()
		-- upvalues: setup (upval), ExpectFunction (upval), routeNames (upval)
		local _, SetupResult2, SetupResult3 = setup()
		SetupResult2.commands.navigate("Settings")
		SetupResult3.showDrawer("AppNavRail")
		SetupResult2.commands.handleBackButton()
		ExpectFunction(SetupResult3.drawerClosing(false)).toBe(true)
		ExpectFunction(SetupResult2.commands.handleBackButton()).toBe(true)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home" })
	end)
	ItFunction("an app Sheet shown over it goes back first", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		SetupResult3.showDrawer("AppNavRail")
		SetupResult3.showSheet("Share")
		ExpectFunction(#SetupResult2.appLayer(false)).toBe(1)
		SetupResult2.commands.handleBackButton()
		ExpectFunction(#SetupResult2.appLayer(false)).toBe(0)
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
		SetupResult2.commands.handleBackButton()
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(false)
	end)
	ItFunction("a deep link closes it, without analytics", function()
		-- upvalues: setup (upval), ExpectFunction (upval), events (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult3.showDrawer("AppNavRail")
		table.clear(SetupResult.recorded.telemetry)
		SetupResult2.commands.openDeepLink({ route = "Chat" })
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(false)
		ExpectFunction((events(SetupResult))).toEqual({})
	end)
	ItFunction("reopens while sliding out, keeping its entry", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		SetupResult3.showDrawer("AppNavRail")
		local DrawerResult = SetupResult2.drawer(false)
		SetupResult3.closeDrawer()
		ExpectFunction(SetupResult3.drawerClosing(false)).toBe(true)
		SetupResult3.showDrawer("AppNavRail")
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
		ExpectFunction(SetupResult3.drawerClosing(false)).toBe(false)
		ExpectFunction(SetupResult2.drawer(false)).toBe(DrawerResult)
	end)
	ItFunction("no hold-Select is available while it is open (it is modal)", function()
		-- upvalues: setup (upval), CreateRootLayoutModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), List1 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4 = setup()
		local RootLayoutModule = CreateRootLayoutModule({
			shell = SetupResult2,
			display = SetupResult4,
			chromeLayout = CreateChromeLayoutStoreModule(),
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		table.insert(List1, RootLayoutModule.destroy)
		table.insert(List1, SetupResult3.showCompanion("Call"))
		ExpectFunction(RootLayoutModule.companionHoldAvailable(false)).toBe(true)
		SetupResult3.showDrawer("AppNavRail")
		ExpectFunction(RootLayoutModule.companionHoldAvailable(false)).toBe(false)
	end)
end)