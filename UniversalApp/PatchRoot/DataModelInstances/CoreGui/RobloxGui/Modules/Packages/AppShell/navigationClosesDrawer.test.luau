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
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Destroys = {}
AfterEachFunction(function()
	-- upvalues: List (ref), Destroys (copy)
	List = nil
	
	for i = #Destroys, 1, -1 do
		Destroys[i]()
	end
	table.clear(Destroys)
end)
local config = { isFailing = false }

local function setup(ShouldOpenPagesInWindows)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), config (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), Destroys (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	config.isFailing = false
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		support = { "Aside" },
		roles = { Home = { region = "content" } },
		contextual = { "Insights" },
		containers = {
			Hub = { initial = "Add", views = { "Add", "My" } },
			Social = { initial = "Mutuals", views = { "Mutuals", "Friends" } }
		},
		pages = {
			AppLayoutsModule.page("Settings"),
			AppLayoutsModule.page("Aside"),
			AppLayoutsModule.page("Detail"),
			AppLayoutsModule.page("Hub", { parent = "Chat" }),
			AppLayoutsModule.page("Add"),
			AppLayoutsModule.page("My"),
			AppLayoutsModule.page("Social", {
				parent = "Chat",
				parameters = { profileId = { type = "string", isRequired = true } }
			}),
			AppLayoutsModule.page("Mutuals"),
			AppLayoutsModule.page("Friends")
		},
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} }),
			AppLayoutsModule.transient("Menu", { sheet = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows,
		isSubtabVisible = function(_): boolean
			-- upvalues: config (upval)
			if config.isFailing then
				error("subtab policy failed")
			end
			return true
		end
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(Destroys, AppShellModule.destroy)
	
	return CallbackResult, AppShellModule, AppShellModule.requests
end

local function drawerEvents(p1)
	local EventNames = {}
	
	for _, value in p1.recorded.telemetry do
		if string.sub(value.config.eventName, 1, 6) ~= "LuaApp" then
			table.insert(EventNames, value.config.eventName)
		end
	end
	return EventNames
end

local function routeNames(p2)
	local List = {}
	
	for _, value in p2.state.routeStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local function fromOpenDrawer(p3, p4, p5, Callback: () -> ())
	-- upvalues: SignalsModule (copy), ExpectFunction (copy), drawerEvents (copy)
	local List = {}
	local Effect: () -> () = SignalsModule.createEffect(function(p6)
		-- upvalues: p4 (copy), List (copy), p5 (copy)
		p4.state.routeStack(p6)
		table.insert(List, p5.drawerOpen(false))
	end)
	table.clear(List)
	p5.showDrawer("AppNavRail")
	table.clear(p3.recorded.telemetry)
	Callback()
	Effect()
	ExpectFunction(p5.drawerOpen(false)).toBe(false)
	ExpectFunction((drawerEvents(p3))).toEqual({})
	ExpectFunction(table.find(List, true)).toBeNil()
	p3.advance(0.3)
end

DescribeFunction("NavigationDrawer: any navigation closes it", function()
	-- upvalues: ItFunction (copy), setup (copy), fromOpenDrawer (copy), ExpectFunction (copy), routeNames (copy)
	ItFunction("closes for a Screen Switch, a push, and a navigate identical to the top page (no change)", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval), routeNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Chat")
		end)
		ExpectFunction(SetupResult2.active(false).screen.name).toBe("Chat")
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Settings")
		end)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Chat", "Settings" })
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Settings")
		end)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Chat", "Settings" })
	end)
	ItFunction("closes for a navigation that opens a window", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(true)
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Settings")
		end)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Settings")
	end)
	ItFunction("closes for a replace", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval), routeNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.navigation.navigate("Settings")
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.replace("Detail")
		end)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home", "Detail" })
	end)
	ItFunction("closes for a routed Sheet", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Menu")
		end)
		ExpectFunction(#SetupResult2.state.transients(false)).toBe(1)
	end)
	ItFunction("closes for entering a contextual Screen and for its Closure", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.navigate("Insights")
		end)
		ExpectFunction(SetupResult2.active(false).context.entryType).toBe("contextual")
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.commands.close({})
		end)
		ExpectFunction(SetupResult2.active(false).context.entryType).toBe("global")
	end)
	ItFunction("closes for a subtab press on a pushed container", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.navigation.navigate("Hub")
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.commands.pressSubtab("My")
		end)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("My")
	end)
	ItFunction("closes for resetTo", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval), routeNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.navigation.navigate("Settings")
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.navigation.resetTo("Home")
		end)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home" })
	end)
	ItFunction("closes for a deep link (its own close runs first; resetStack's core close is in createNavigationState.test)", function()
		-- upvalues: setup (upval), fromOpenDrawer (upval), ExpectFunction (upval), routeNames (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		fromOpenDrawer(SetupResult, SetupResult2, SetupResult3, function()
			-- upvalues: SetupResult2 (copy)
			SetupResult2.commands.openDeepLink({ route = "Settings" })
		end)
		ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home", "Settings" })
	end)
end)
DescribeFunction("NavigationDrawer: closing a SupportRegion page is not a navigation", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), routeNames (copy)
	ItFunction("leaves it open for the SupportRegion's close and goBack", function()
		-- upvalues: setup (upval), ExpectFunction (upval), routeNames (upval)
		local _, SetupResult2, SetupResult3 = setup()
		
		for _, value in {
			SetupResult2.commands.close,
			SetupResult2.commands.goBack
		} do
			SetupResult2.navigation.navigate("Aside")
			SetupResult3.showDrawer("AppNavRail")
			ExpectFunction(value({ region = "support" })).toBe(true)
			ExpectFunction((routeNames(SetupResult2))).toEqual({ "Home" })
			ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
		end
	end)
end)
DescribeFunction("NavigationDrawer: a rejected navigation leaves it open", function()
	-- upvalues: setup (copy), List (ref), routeNames (copy), ExpectFunction (copy), ItFunction (copy), config (copy)
	local function stayOpen(Callback, p3)
		-- upvalues: setup (upval), List (upval), routeNames (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		local t = {}
		List = t
		SetupResult3.showDrawer("AppNavRail")
		local RouteNamesResult = routeNames(SetupResult2)
		ExpectFunction(Callback(SetupResult2)).toBe(false)
		ExpectFunction(#t).toBe(p3)
		ExpectFunction((routeNames(SetupResult2))).toEqual(RouteNamesResult)
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
	end
	
	ItFunction("leaves it open for an unknown route", function()
		-- upvalues: stayOpen (copy)
		stayOpen(function(p3)
			return p3.commands.navigate("NotARoute")
		end, 1)
	end)
	ItFunction("leaves it open for a subtab route whose container needs a subject", function()
		-- upvalues: stayOpen (copy)
		stayOpen(function(p3)
			return p3.commands.navigate("Mutuals")
		end, 1)
	end)
	ItFunction("leaves it open for a replace with no page above the root", function()
		-- upvalues: stayOpen (copy)
		stayOpen(function(p3)
			return p3.commands.replace("Detail")
		end, 1)
	end)
	ItFunction("leaves it open for a subtab switch that fails", function()
		-- upvalues: setup (upval), List (upval), config (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3 = setup()
		local t = {}
		List = t
		SetupResult2.navigation.navigate("Hub")
		SetupResult3.showDrawer("AppNavRail")
		config.isFailing = true
		SetupResult2.commands.pressSubtab("My")
		config.isFailing = false
		ExpectFunction(#t > 0).toBe(true)
		ExpectFunction(SetupResult3.drawerOpen(false)).toBe(true)
	end)
end)