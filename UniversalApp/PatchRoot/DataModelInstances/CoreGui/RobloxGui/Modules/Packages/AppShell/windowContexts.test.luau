local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function stackOf(p1)
	local List = {}
	
	for _, value in p1.state.activeContext(false).pageStack do
		table.insert(List, value.name)
	end
	return List
end

ItFunction("opens a page from the Screen in a window that stacks, closes at its root and closes when the drawer shows", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), stackOf (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		},
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	ExpectFunction(ActiveContextResult.isWindow).toBe(false)
	ExpectFunction(AppShellModule.commands.navigate("Charts")).toBe(true)
	local ActiveContextResult1 = AppShellModule.state.activeContext(false)
	ExpectFunction(ActiveContextResult1.isWindow).toBe(true)
	ExpectFunction(ActiveContextResult1.entryType).toBe("contextual")
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "Charts" })
	ExpectFunction(AppShellModule.state.contexts(false)[1].lifecycle).toBe("suspended")
	AppShellModule.commands.navigate("SortDetail")
	AppShellModule.commands.navigate("Charts")
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult1.key)
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "Charts", "SortDetail", "Charts" })
	AppShellModule.commands.goBack()
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "Charts" })
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(1)
	AppShellModule.commands.navigate("Charts")
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	AppShellModule.requests.showDrawer("test")
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(AppShellModule.drawer(false)).never.toBeNil()
end)
ItFunction("dismisses a page-owned Sheet of the Screen when a navigate opens a window", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		transients = { AppLayoutsModule.transient("Menu", { sheet = {} }) }
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Menu")
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(1)
	ExpectFunction(AppShellModule.commands.navigate("Charts")).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	ExpectFunction(#AppShellModule.state.contexts(false)[1].transients).toBe(0)
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(0)
end)
ItFunction("closes the window when a navigate switches to the Screen", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface", "Other" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("SortDetail")
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	ExpectFunction(AppShellModule.commands.navigate("Other")).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(false)
	
	for _, value in AppShellModule.state.contexts(false) do
		ExpectFunction(value.isWindow).toBe(false)
		ExpectFunction(value.entryType).never.toBe("contextual")
	end
end)
ItFunction("keeps a contextual route's own context: it is no window", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		contextual = { "Insights" }
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	ExpectFunction(AppShellModule.commands.navigate("Insights")).toBe(true)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	ExpectFunction(ActiveContextResult.entryType).toBe("contextual")
	ExpectFunction(ActiveContextResult.isWindow).toBe(false)
	ExpectFunction(AppShellModule.state.contexts(false)[1].lifecycle).toBe("suspended")
end)
ItFunction("keeps a gate waiting behind a dismissible Dialog when a navigate pushes in the window", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		},
		transients = {
			AppLayoutsModule.transient("Ask", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("Ask")
	AppShellModule.commands.navigate("Gate")
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(1)
	ExpectFunction(AppShellModule.commands.navigate("SortDetail")).toBe(true)
	local Transients = AppShellModule.state.activeContext(false).transients
	ExpectFunction(#Transients).toBe(1)
	ExpectFunction(Transients[1].name).toBe("Gate")
end)
ItFunction("dismisses a page-owned Sheet of the window when a navigate pushes in it", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), stackOf (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		},
		transients = { AppLayoutsModule.transient("Menu", { sheet = {} }) }
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("Menu")
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(1)
	ExpectFunction(AppShellModule.commands.navigate("SortDetail")).toBe(true)
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(0)
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "Charts", "SortDetail" })
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
end)
ItFunction("drops a dismissible Dialog waiting behind a gate when a navigate pushes in the window", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), stackOf (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		},
		transients = {
			AppLayoutsModule.transient("Ask", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("Gate")
	AppShellModule.commands.navigate("Ask")
	local Transients = AppShellModule.state.activeContext(false).transients
	ExpectFunction(#Transients).toBe(1)
	ExpectFunction(Transients[1].name).toBe("Gate")
	ExpectFunction(AppShellModule.commands.navigate("SortDetail")).toBe(true)
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "Charts", "SortDetail" })
	ExpectFunction(AppShellModule.commands.dismiss(AppShellModule.state.activeContext(false).transients[1].key)).toBe(true)
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(0)
end)
ItFunction("drops a dismissible Dialog waiting behind a gate when a navigate opens a window", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		transients = {
			AppLayoutsModule.transient("Ask", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Gate")
	AppShellModule.commands.navigate("Ask")
	ExpectFunction(AppShellModule.commands.navigate("Charts")).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(AppShellModule.commands.dismiss(AppShellModule.state.activeContext(false).transients[1].key)).toBe(true)
	ExpectFunction(#AppShellModule.state.activeContext(false).transients).toBe(0)
end)
ItFunction("replaces the page that roots a window, keeping the window and its return", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), stackOf (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Charts")
	local ActiveContextResult1 = AppShellModule.state.activeContext(false)
	ExpectFunction(AppShellModule.commands.replace("SortDetail", { sort = "top" })).toBe(true)
	local ActiveContextResult2 = AppShellModule.state.activeContext(false)
	ExpectFunction(ActiveContextResult2.key).toBe(ActiveContextResult1.key)
	ExpectFunction(ActiveContextResult2.isWindow).toBe(true)
	ExpectFunction((stackOf(AppShellModule))).toEqual({ "SortDetail" })
	ExpectFunction(ActiveContextResult2.pageStack[1].routeParameters).toEqual({ sort = "top" })
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(1)
end)
ItFunction("closes the window on a drawer show with no effect of its own", function()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), List (copy), CountNodesModule (copy), ExpectFunction (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	
	local function build(ShouldOpenPagesInWindows)
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), CreateAppShellModule (upval), ShellTestStructureModuleResult (copy), List (upval)
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2,
			shouldOpenPagesInWindows = ShouldOpenPagesInWindows
		})
		CallbackResult.navigation = AppShellModule.navigation
		table.insert(List, AppShellModule.destroy)
		
		return AppShellModule
	end
	
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: build (copy)
		build(false)
	end)
	local v1 = nil
	ExpectFunction((CountNodesModule(function()
		-- upvalues: v1 (ref), build (copy)
		v1 = build(true)
	end))).toEqual(CountNodesModuleResult)
	local v2 = v1
	local ContextsResult = v2.state.contexts(false)
	v2.requests.showDrawer("test")
	ExpectFunction(v2.state.contexts(false)).toBe(ContextsResult)
end)
ItFunction("closes a window covered by a contextual route on a drawer show, in one change", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), SignalsModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		contextual = { "Insights" },
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("Insights")
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(false)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(3)
	local Count = 0
	local ContextsResult = AppShellModule.state.contexts(false)
	table.insert(List, (SignalsModule.createEffect(function(p2)
		-- upvalues: AppShellModule (copy), ContextsResult (copy), Count (ref)
		if AppShellModule.state.contexts(p2) ~= ContextsResult then
			Count += 1
		end
	end)))
	AppShellModule.requests.showDrawer("test")
	ExpectFunction(Count).toBe(1)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(1)
	ExpectFunction(AppShellModule.drawer(false)).never.toBeNil()
end)
ItFunction("closes every window on the Return chain on a drawer show, in one change", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), SignalsModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = {
			AppLayoutsModule.page("Charts"),
			AppLayoutsModule.page("SortDetail")
		},
		contextual = { "Insights" },
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Charts")
	AppShellModule.commands.navigate("Insights")
	AppShellModule.commands.navigate("SortDetail")
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(4)
	local Count = 0
	local ContextsResult = AppShellModule.state.contexts(false)
	table.insert(List, (SignalsModule.createEffect(function(p2)
		-- upvalues: AppShellModule (copy), ContextsResult (copy), Count (ref)
		if AppShellModule.state.contexts(p2) ~= ContextsResult then
			Count += 1
		end
	end)))
	AppShellModule.requests.showDrawer("test")
	ExpectFunction(Count).toBe(1)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(1)
	
	for _, value in AppShellModule.state.contexts(false) do
		ExpectFunction(value.isWindow).toBe(false)
	end
end)
ItFunction("closes a window opened from a contextual route on a drawer show, back to the route", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy)
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Surface" },
		pages = { AppLayoutsModule.page("Charts") },
		contextual = { "Insights" },
		transients = {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		shouldOpenPagesInWindows = true,
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	table.insert(List, AppShellModule.destroy)
	local ActiveContextResult = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Insights")
	local ActiveContextResult1 = AppShellModule.state.activeContext(false)
	AppShellModule.commands.navigate("Charts")
	ExpectFunction(AppShellModule.state.activeContext(false).isWindow).toBe(true)
	AppShellModule.requests.showDrawer("test")
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult1.key)
	ExpectFunction(#AppShellModule.state.contexts(false)).toBe(2)
	AppShellModule.requests.closeDrawer()
	ExpectFunction(AppShellModule.commands.goBack()).toBe(true)
	ExpectFunction(AppShellModule.state.activeContext(false).key).toBe(ActiveContextResult.key)
end)