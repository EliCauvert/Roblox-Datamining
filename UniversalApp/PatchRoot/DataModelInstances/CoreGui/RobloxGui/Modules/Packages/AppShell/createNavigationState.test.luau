local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function v4() end

JestGlobalsModule.jest.mock(script.Parent.reportShellError, function()
	-- upvalues: v4 (ref)
	return function(p1, p2)
		-- upvalues: v4 (upval)
		v4(p1, p2)
	end
end)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateNavigationStateModule = require(script.Parent.createNavigationState)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local function _(p2)
	local PageStackResult = p2.state.pageStack(false)
	
	return PageStackResult[#PageStackResult]
end

local function setup(List, AppGate, ShouldOpenPagesInWindows)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), v4 (ref), CreateNavigationStateModule (copy)
	local function hooked(p2)
		-- upvalues: List (copy)
		return if List == nil then {} else {
			onActivated = function(p3)
				-- upvalues: List (copy), p2 (copy)
				table.insert(List, `+{p2}:{p3.cause}`)
			end,
			onDeactivated = function(p3)
				-- upvalues: List (copy), p2 (copy)
				table.insert(List, `-{p2}:{p3.cause}`)
			end
		}
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Insights", "Reviews" },
		pageOptions = {
			Home = hooked("Home"),
			Chat = hooked("Chat"),
			Insights = {
				onActivated = hooked("Insights").onActivated,
				onDeactivated = hooked("Insights").onDeactivated
			}
		},
		pages = {
			AppLayoutsModule.page("Details", (hooked("Details"))),
			AppLayoutsModule.page("Profile", (hooked("Profile")))
		},
		transients = {
			AppLayoutsModule.transient("Share"),
			AppLayoutsModule.transient("Menu", { sheet = {} }),
			AppLayoutsModule.transient("Alert", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} }),
			AppLayoutsModule.transient("Search", { spotlight = {} })
		}
	})
	local Registry = ShellTestStructureModuleResult.registry
	local List1 = {}
	
	v4 = function(Err, Context)
		-- upvalues: List1 (copy)
		table.insert(List1, { err = Err, context = Context })
	end
	
	local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Registry, ShellTestStructureModuleResult.store, {
		appGate = AppGate,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	
	return {
		state = NavigationStateModule,
		operations = NavigationStateModule2,
		registry = Registry
	}, List1
end

DescribeFunction("navigate", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), v1 (ref), ShellHealthTelemetryModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), v4 (ref), CreateNavigationStateModule (copy)
	ItFunction("starts on the initial Screen, in its own active global Screen Context", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		local PageStackResult = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult[#PageStackResult].kind).toBe("page")
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(ActiveContextResult.entryType).toBe("global")
		ExpectFunction(ActiveContextResult.lifecycle).toBe("active")
	end)
	ItFunction("pushes every page, a same-name page again included", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details", { id = 1 })
		SetupResult.operations.navigate("Profile")
		SetupResult.operations.navigate("Details", { tab = "games" })
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details", "Profile", "Details" })
		local PageStackResult = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult[#PageStackResult].routeParameters).toEqual({ tab = "games" })
	end)
	ItFunction("keeps the same entry when navigating to the top page without params", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.navigate("Details")).toBe(false)
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
	end)
	ItFunction("pushes a second page of the same name when the parameters differ", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details", { id = 1 })
		SetupResult.operations.navigate("Details", { id = 2 })
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details", "Details" })
	end)
	ItFunction("suspends the source on Screen Switching and restores its PageStack on return (NAV-009)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Details")
		local PageStackResult1 = SetupResult.state.pageStack(false)
		local PageStackResultEntry1 = PageStackResult1[#PageStackResult1]
		SetupResult.operations.navigate("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(PageStackResultEntry1.scope.isDisposed()).toBe(false)
		SetupResult.operations.navigate("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.pageStack(false)[1]).toBe(PageStackResultEntry)
		local PageStackResult2 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult2[#PageStackResult2]).toBe(PageStackResultEntry1)
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(2)
		ExpectFunction(SetupResult.state.contexts(false)[2].lifecycle).toBe("suspended")
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(PageStackResultEntry1.scope.isDisposed()).toBe(true)
	end)
	ItFunction("SHOULD create at most lua-apps' 0 entries on return to a Screen", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Home")
		local Count = 0
		
		for i, value in SetupResult.state.pageStack(false) do
			if value ~= PageStackResult[i] then
				Count += 1
			end
		end
		ExpectFunction(Count).toBeLessThanOrEqual(0)
	end)
	ItFunction("keeps the suspended Screen's PageStack too, each restored when switched back to (NAV-009)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Profile")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		SetupResult.operations.navigate("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Profile" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
	end)
	ItFunction("pops the active Screen to its root when navigated to again", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.navigate("Home", nil, "tab-press")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.operations.navigate("Home")).toBe(false)
	end)
	ItFunction("reports an unknown route and leaves the stack alone", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.operations.navigate("Nope")).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(SetupResult2[1].context.route).toBe("Nope")
	end)
	ItFunction("counts a page entered and a refused call by reason, and no unchanged update on an ordinary push", function()
		-- upvalues: setup (upval), v1 (upval), ExpectFunction (upval), ShellHealthTelemetryModule (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Nope")
		local List = {}
		
		for _, value in v1.recorded.telemetry do
			table.insert(List, { value.config.eventName, value.data.customFields })
		end
		ExpectFunction(List).toEqual({
			{
				ShellHealthTelemetryModule.eventNames.LuaAppPage_Entered,
				{ route = "Home" }
			},
			{
				ShellHealthTelemetryModule.eventNames.LuaAppPage_Entered,
				{ route = "Details" }
			},
			{
				ShellHealthTelemetryModule.eventNames.LuaAppNavigation_Rejected,
				{ reason = "unknownRoute", route = "unknown" }
			}
		})
	end)
	ItFunction("counts an unchanged-input update per entry, even when another entry changed in the same commit", function()
		-- upvalues: setup (upval), v1 (upval), ShellHealthTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Home", { id = 1 })
		SetupResult.operations.navigate("Details")
		table.clear(v1.recorded.telemetry)
		SetupResult.operations.navigate("Home", { id = 1 })
		local List = {}
		
		for _, value in v1.recorded.telemetry do
			if value.config.eventName == ShellHealthTelemetryModule.eventNames.LuaAppNavigation_UnchangedPageUpdated then
				table.insert(List, { value.config.eventName, value.data.customFields })
			end
		end
		ExpectFunction(List).toEqual({
			{
				ShellHealthTelemetryModule.eventNames.LuaAppNavigation_UnchangedPageUpdated,
				{ route = "Home" }
			}
		})
	end)
	ItFunction("rejects a call that omits a required route parameter or mistypes one: reported, nothing committed", function()
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), v4 (upval), CreateNavigationStateModule (upval), ExpectFunction (upval)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				AppLayoutsModule.page("Badge", {
					parameters = { badgeId = { type = "string", isRequired = true } }
				})
			}
		})
		local List = {}
		
		v4 = function(p2)
			-- upvalues: List (copy)
			table.insert(List, (tostring(p2)))
		end
		
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store, {})
		ExpectFunction(NavigationStateModule2.navigate("Badge")).toBe(false)
		ExpectFunction(NavigationStateModule2.navigate("Badge", { badgeId = 5 })).toBe(false)
		ExpectFunction(#List).toBe(2)
		ExpectFunction(#NavigationStateModule.pageStack(false)).toBe(1)
		ExpectFunction(NavigationStateModule2.navigate("Badge", { badgeId = "b1" })).toBe(true)
	end)
end)
DescribeFunction("Back", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("pops the top page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
	end)
	ItFunction("returns from a page entered on either Screen to that Screen", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Details")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Details" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("global")
	end)
	ItFunction("is unhandled on a bare non-initial tab: no hop to the initial tab (NAV-051)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Chat")
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.state.activeContext(false).pageStack[1].name).toBe("Chat")
	end)
end)
DescribeFunction("resetTo", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("replaces the whole history, disposing visited tabs", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.resetTo("Profile")
		ExpectFunction((names(SetupResult))).toEqual({ "Profile" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		SetupResult.operations.navigate("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).never.toBe(PageStackResultEntry)
	end)
end)
DescribeFunction("resetStack", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("makes a Screen-first list the whole PageStack, keeping suspended Screens, with cause reset", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(t)
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Profile")
		ExpectFunction(SetupResult.operations.resetStack({
			{ name = "Chat" },
			{ name = "Details", routeParameters = { id = 7 } }
		})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Details" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1].routeParameters).toEqual({ id = 7 })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(2)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("reset")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
		ExpectFunction(t[#t]).toBe("+Details:reset")
	end)
	ItFunction("makes the list the whole PageStack of a Screen that kept pages from an earlier visit", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Profile")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Home")
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Chat" }, { name = "Details" } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Details" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("makes a contextual Screen Context when the list starts with a page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Profile" }, { name = "Details" } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Profile", "Details" })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("rejects an unknown route, a Screen after the first or a transient, leaving the PageStack as it was", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Home" }, { name = "Missing" } })).toBe(false)
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Profile" }, { name = "Chat" } })).toBe(false)
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Home" }, { name = "Share" } })).toBe(false)
		ExpectFunction(SetupResult.operations.resetStack({})).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(#SetupResult2).toBe(3)
	end)
end)
DescribeFunction("lastCause", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("records the cause of every change", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("initial")
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		SetupResult.operations.navigate("Chat", nil, "tab-press")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		SetupResult.operations.navigate("Profile")
		SetupResult.operations.goBack()
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("back")
		SetupResult.operations.resetTo("Profile")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("reset")
	end)
end)
DescribeFunction("lastMotion", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("states each change's motion kind from the behavior table", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		
		local function motion()
			-- upvalues: SetupResult (copy)
			return SetupResult.state.lastMotion()
		end
		
		ExpectFunction(motion()).toBe(nil)
		SetupResult.operations.navigate("Details")
		ExpectFunction(motion()).toEqual({ kind = "sequential", direction = "forward" })
		SetupResult.operations.goBack()
		ExpectFunction(motion()).toEqual({ kind = "sequential", direction = "backward" })
		SetupResult.operations.navigate("Chat")
		ExpectFunction(motion()).toEqual({ kind = "lateral" })
		SetupResult.operations.navigate("Menu")
		ExpectFunction(motion()).toEqual({ kind = "contextual" })
		SetupResult.operations.goBack()
		ExpectFunction(motion()).toEqual({ kind = "contextual" })
		SetupResult.operations.navigate("Insights")
		ExpectFunction(motion()).toEqual({ kind = "lateral" })
		SetupResult.operations.close()
		ExpectFunction(motion()).toEqual({ kind = "lateral" })
		SetupResult.operations.resetTo("Profile")
		ExpectFunction(motion()).toEqual({ kind = "lateral" })
		SetupResult.operations.navigate("Details")
		SetupResult.operations.replace("Details", { id = 2 })
		ExpectFunction(motion()).toEqual({ kind = "sequential", direction = "forward" })
	end)
	ItFunction("states no motion for routeParameters in place, and contextual when only transients go", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		
		local function motion()
			-- upvalues: SetupResult (copy)
			return SetupResult.state.lastMotion()
		end
		
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Menu")
		SetupResult.operations.navigate("Details")
		ExpectFunction(motion()).toEqual({ kind = "contextual" })
		SetupResult.operations.navigate("Home")
		ExpectFunction(motion()).toEqual({ kind = "sequential", direction = "backward" })
		SetupResult.operations.navigate("Home", { id = 3 })
		ExpectFunction(motion()).toBe(nil)
		SetupResult.operations.navigate("Insights")
		SetupResult.operations.navigate("Insights", { id = 4 })
		ExpectFunction(motion()).toBe(nil)
	end)
end)
DescribeFunction("open stamp and fetch at navigate", function()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function preloading()
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateNavigationStateModule (upval)
		local v2 = 10
		local List = {}
		local v3 = nil
		
		local function _(Name)
			-- upvalues: v3 (ref), List (copy)
			return function(Entry, At)
				-- upvalues: v3 (upval), List (upval), Name (copy)
				table.insert(List, {
					name = Name,
					entry = Entry,
					at = At,
					stackAtCall = #v3.pageStack(false)
				})
			end
		end
		
		local Name = "Chat"
		local Name1 = "Reviews"
		local Name2 = "Details"
		local Name3 = "Top"
		local Pages = {
			AppLayoutsModule.page("Chat", nil, nil, function(Entry, At)
				-- upvalues: v3 (ref), List (copy), Name (copy)
				table.insert(List, {
					name = Name,
					entry = Entry,
					at = At,
					stackAtCall = #v3.pageStack(false)
				})
			end),
			AppLayoutsModule.page("Reviews", nil, nil, function(Entry, At)
				-- upvalues: v3 (ref), List (copy), Name1 (copy)
				table.insert(List, {
					name = Name1,
					entry = Entry,
					at = At,
					stackAtCall = #v3.pageStack(false)
				})
			end),
			AppLayoutsModule.page("Details", nil, nil, function(Entry, At)
				-- upvalues: v3 (ref), List (copy), Name2 (copy)
				table.insert(List, {
					name = Name2,
					entry = Entry,
					at = At,
					stackAtCall = #v3.pageStack(false)
				})
			end),
			AppLayoutsModule.page("Profile"),
			AppLayoutsModule.page("Feed"),
			AppLayoutsModule.page("Top", nil, nil, function(Entry, At)
				-- upvalues: v3 (ref), List (copy), Name3 (copy)
				table.insert(List, {
					name = Name3,
					entry = Entry,
					at = At,
					stackAtCall = #v3.pageStack(false)
				})
			end)
		}
		local Name4 = "Badge"
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat", "Discover" },
			contextual = { "Reviews" },
			containers = { Discover = { views = { "Feed", "Top" } } },
			pages = Pages,
			transients = {
				AppLayoutsModule.transient("Badge", { sheet = {} }, nil, function(Entry, At)
					-- upvalues: v3 (ref), List (copy), Name4 (copy)
					table.insert(List, {
						name = Name4,
						entry = Entry,
						at = At,
						stackAtCall = #v3.pageStack(false)
					})
				end),
				AppLayoutsModule.transient("Menu", { sheet = {} })
			}
		})
		local Registry = ShellTestStructureModuleResult.registry
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Registry, ShellTestStructureModuleResult.store, {
			clock = {
				now = function()
					-- upvalues: v2 (ref)
					return v2
				end
			}
		})
		v3 = NavigationStateModule
		
		return NavigationStateModule, NavigationStateModule2, List, function(p2)
			-- upvalues: v2 (ref)
			v2 = p2
		end, Registry
	end
	
	ItFunction("stamps each entry with its open time and cause", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, _, PreloadingResult4 = preloading()
		ExpectFunction(PreloadingResult.pageStack(false)[1].openCause).toBe("initial")
		PreloadingResult4(12)
		PreloadingResult2.navigate("Details", { id = 1 })
		local PageStackResultEntry = PreloadingResult.pageStack(false)[2]
		ExpectFunction(PageStackResultEntry.openedAt).toBe(12)
		ExpectFunction(PageStackResultEntry.openCause).toBe("navigate")
		PreloadingResult2.navigate("Profile")
		PreloadingResult4(14)
		PreloadingResult2.navigate("Details", { tab = "games" })
		local PageStackResultEntry1 = PreloadingResult.pageStack(false)[4]
		ExpectFunction(PageStackResultEntry1.routeParameters).toEqual({ tab = "games" })
		ExpectFunction(PageStackResultEntry1.openedAt).toBe(14)
		ExpectFunction(PreloadingResult.pageStack(false)[2].openedAt).toBe(12)
		PreloadingResult2.navigate("Chat", nil, "tab-press")
		ExpectFunction(PreloadingResult.pageStack(false)[1].openCause).toBe("tab-press")
		PreloadingResult2.resetTo("Profile")
		ExpectFunction(PreloadingResult.pageStack(false)[1].openCause).toBe("reset")
	end)
	ItFunction("calls a route's preload once per entry a navigation call opens, before the change commits", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, PreloadingResult3 = preloading()
		PreloadingResult2.navigate("Details")
		ExpectFunction(PreloadingResult3[1].name).toBe("Details")
		ExpectFunction(PreloadingResult3[1].entry).toBe(PreloadingResult.pageStack(false)[2])
		ExpectFunction(PreloadingResult3[1].at).toBe(PreloadingResult3[1].entry.openedAt)
		ExpectFunction(PreloadingResult3[1].stackAtCall).toBe(1)
		PreloadingResult2.navigate("Details", { id = 2 })
		PreloadingResult2.navigate("Reviews")
		ExpectFunction(#PreloadingResult3).toBe(3)
		ExpectFunction(PreloadingResult3[2].entry.key).never.toBe(PreloadingResult3[1].entry.key)
		ExpectFunction(PreloadingResult3[3].name).toBe("Reviews")
	end)
	ItFunction("calls it again, at the call, for an open entry a navigate merge or re-entry reaches", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, PreloadingResult3, PreloadingResult4 = preloading()
		PreloadingResult2.navigate("Chat")
		PreloadingResult2.navigate("Details")
		PreloadingResult4(20)
		PreloadingResult2.navigate("Chat", { id = 2 })
		ExpectFunction(#PreloadingResult3).toBe(3)
		ExpectFunction(PreloadingResult3[3].entry.key).toBe(PreloadingResult3[1].entry.key)
		ExpectFunction(PreloadingResult3[3].entry.routeParameters).toEqual({ id = 2 })
		ExpectFunction(PreloadingResult3[3].at).toBe(20)
		ExpectFunction(PreloadingResult3[3].stackAtCall).toBe(2)
		PreloadingResult2.navigate("Reviews")
		PreloadingResult2.navigate("Details")
		PreloadingResult2.navigate("Reviews", { id = 3 })
		ExpectFunction(PreloadingResult3[6].name).toBe("Reviews")
		ExpectFunction(PreloadingResult3[6].entry.key).toBe(PreloadingResult3[4].entry.key)
		ExpectFunction(PreloadingResult.pageStack(false)[1].key).toBe(PreloadingResult3[4].entry.key)
	end)
	ItFunction("preloads an entry a tab press opens or re-enters (a tab), and a view it opens, never a visited view", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local _, PreloadingResult2, PreloadingResult3, PreloadingResult4 = preloading()
		PreloadingResult2.navigate("Chat", nil, "tab-press")
		ExpectFunction(PreloadingResult3[1].name).toBe("Chat")
		PreloadingResult2.navigate("Home", nil, "tab-press")
		PreloadingResult4(30)
		PreloadingResult2.navigate("Chat", nil, "tab-press")
		ExpectFunction(PreloadingResult3[2].entry.key).toBe(PreloadingResult3[1].entry.key)
		ExpectFunction(PreloadingResult3[2].at).toBe(30)
		PreloadingResult2.navigate("Top", nil, "tab-press")
		ExpectFunction(#PreloadingResult3).toBe(3)
		ExpectFunction(PreloadingResult3[3].name).toBe("Top")
		PreloadingResult2.navigate("Feed", nil, "tab-press")
		PreloadingResult2.navigate("Top", nil, "tab-press")
		ExpectFunction(#PreloadingResult3).toBe(3)
	end)
	ItFunction("never preloads for Back, a reset, the initial route or an active bare tab", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local _, PreloadingResult2, PreloadingResult3 = preloading()
		PreloadingResult2.navigate("Chat", nil, "tab-press")
		PreloadingResult2.navigate("Chat", nil, "tab-press")
		PreloadingResult2.navigate("Details")
		PreloadingResult2.navigate("Profile")
		PreloadingResult2.goBack()
		PreloadingResult2.goBack()
		PreloadingResult2.resetTo("Details")
		PreloadingResult2.resetStack({ { name = "Chat" }, { name = "Details" } })
		ExpectFunction(#PreloadingResult3).toBe(2)
		ExpectFunction(PreloadingResult3[1].name).toBe("Chat")
		ExpectFunction(PreloadingResult3[2].name).toBe("Details")
	end)
	ItFunction("preloads a transient's entry as it is presented", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, PreloadingResult3 = preloading()
		PreloadingResult2.navigate("Badge", { id = 1 })
		ExpectFunction(#PreloadingResult3).toBe(1)
		ExpectFunction(PreloadingResult3[1].entry).toBe(PreloadingResult.transients(false)[1])
		ExpectFunction(PreloadingResult3[1].entry.routeParameters).toEqual({ id = 1 })
	end)
	ItFunction("preloads a waiting transient at its request and presents that entry when its turn comes", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, PreloadingResult3, PreloadingResult4 = preloading()
		PreloadingResult2.navigate("Menu")
		PreloadingResult4(15)
		PreloadingResult2.navigate("Badge", { id = 1 })
		ExpectFunction(#PreloadingResult3).toBe(1)
		local Entry = PreloadingResult3[1].entry
		ExpectFunction(Entry.openedAt).toBe(15)
		ExpectFunction(#PreloadingResult.transients(false)).toBe(1)
		PreloadingResult4(18)
		PreloadingResult2.dismiss()
		local TransientsResultEntry = PreloadingResult.transients(false)[1]
		ExpectFunction(TransientsResultEntry).toBe(Entry)
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(#PreloadingResult3).toBe(1)
	end)
	ItFunction("makes an undeclared waiting transient's entry only when it is presented", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local PreloadingResult, PreloadingResult2, PreloadingResult3, PreloadingResult4 = preloading()
		PreloadingResult2.navigate("Badge")
		PreloadingResult2.navigate("Menu")
		PreloadingResult4(25)
		PreloadingResult2.dismiss()
		ExpectFunction(PreloadingResult.transients(false)[1].openedAt).toBe(25)
		ExpectFunction(#PreloadingResult3).toBe(1)
	end)
	ItFunction("disposes a waiting transient's reserved entry whenever its wait is dropped", function()
		-- upvalues: preloading (copy), ExpectFunction (upval)
		local function _()
			-- upvalues: preloading (upval)
			local PreloadingResult, PreloadingResult2, PreloadingResult3 = preloading()
			PreloadingResult2.navigate("Details")
			PreloadingResult2.navigate("Menu")
			PreloadingResult2.navigate("Badge")
			
			return PreloadingResult, PreloadingResult2, PreloadingResult3[#PreloadingResult3].entry
		end
		
		for i, value in {
			["a navigate to an open page"] = function(_, p2)
				p2.navigate("Details")
			end,
			["a deep link"] = function(_, p2)
				p2.resetStack({ { name = "Home" }, { name = "Profile" } }, "reset")
			end,
			["Screen Switching"] = function(_, p2)
				p2.navigate("Chat", nil, "tab-press")
			end,
			["the context's disposal"] = function(_, p2)
				p2.resetTo("Profile")
			end,
			destroy = function(_, p2)
				p2.destroy()
			end
		} do
			local PreloadingResult, PreloadingResult2, PreloadingResult3 = preloading()
			PreloadingResult2.navigate("Details")
			PreloadingResult2.navigate("Menu")
			PreloadingResult2.navigate("Badge")
			local Entry = PreloadingResult3[#PreloadingResult3].entry
			value(PreloadingResult, PreloadingResult2)
			ExpectFunction({ i, Entry.scope.isDisposed() }).toEqual({ i, true })
		end
		local _, PreloadingResult2_1, PreloadingResult3_1, _, PreloadingResult5 = preloading()
		PreloadingResult2_1.navigate("Menu")
		local PresentRequestResult: () -> () = PreloadingResult2_1.presentRequest((PreloadingResult5.getTransient("Badge")))
		local Entry = PreloadingResult3_1[1].entry
		PresentRequestResult()
		ExpectFunction(Entry.scope.isDisposed()).toBe(true)
	end)
end)
DescribeFunction("entry scope", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("disposes a page's scope when it is popped, after cleanups run in reverse", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		local List = {}
		PageStackResultEntry.scope.onDispose(function()
			-- upvalues: List (copy)
			table.insert(List, "first")
		end)
		PageStackResultEntry.scope.onDispose(function()
			-- upvalues: List (copy)
			table.insert(List, "second")
		end)
		SetupResult.operations.navigate("Profile")
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		SetupResult.operations.navigate("Home")
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(List).toEqual({ "second", "first" })
	end)
	ItFunction("keeps the scope across a params merge", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Home", { id = 2 })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		local PageStackResultEntry1 = PageStackResult1[#PageStackResult1]
		ExpectFunction(PageStackResultEntry1.key).toBe(PageStackResultEntry.key)
		ExpectFunction(PageStackResultEntry1.scope).toBe(PageStackResultEntry.scope)
	end)
	ItFunction("drops a retap target with its entry", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.state.setRetapTarget(PageStackResultEntry.key, {})
		SetupResult.state.setBackHandler(PageStackResultEntry.key, function(): boolean
			return true
		end)
		SetupResult.operations.goBack()
		ExpectFunction(SetupResult.state.getRetapTarget(PageStackResultEntry.key)).toBeNil()
		ExpectFunction(SetupResult.state.getBackHandler(PageStackResultEntry.key)).toBeNil()
	end)
end)
DescribeFunction("route hooks", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), v4 (ref), CreateNavigationStateModule (copy), names (copy)
	ItFunction("deactivates the old route before activating the new one, with the cause", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult = setup(t)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Chat", nil, "tab-press")
		SetupResult.operations.navigate("Profile")
		SetupResult.operations.goBack()
		ExpectFunction(t).toEqual({
			"+Home:initial", "-Home:navigate", "+Details:navigate", "-Details:tab-press",
			"+Chat:tab-press", "-Chat:navigate", "+Profile:navigate", "-Profile:back",
			"+Chat:back"
		})
	end)
	ItFunction("does not fire when the active entry stays the same", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult = setup(t)
		SetupResult.operations.navigate("Home")
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Details")
		ExpectFunction(t).toEqual({ "+Home:initial", "-Home:navigate", "+Details:navigate" })
	end)
	ItFunction("reports a throwing hook and still navigates", function()
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), v4 (upval), CreateNavigationStateModule (upval), ExpectFunction (upval), names (upval)
		local List = {}
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			pages = {
				AppLayoutsModule.page("Details", {
					onActivated = function()
						error("boom")
					end
				})
			}
		})
		
		v4 = function(_, p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store)
		local config = {
			state = NavigationStateModule,
			operations = NavigationStateModule2
		}
		config.operations.navigate("Details")
		ExpectFunction((names(config))).toEqual({ "Home", "Details" })
		ExpectFunction(List[1]).toEqual({
			source = "AppShell",
			hook = "onActivated",
			route = "Details"
		})
	end)
end)
DescribeFunction("TransientLayer", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy), DescribeFunction (copy), SignalsModule (copy)
	ItFunction("presents a transient off the PageStack without changing the ActivePage or firing hooks", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(t)
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.navigate("Share")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
		ExpectFunction(SetupResult.state.transients(false)[1].kind).toBe("transient")
		ExpectFunction(t).toEqual({ "+Home:initial", "-Home:navigate", "+Details:navigate" })
	end)
	ItFunction("exits by Dismissal, on Back too, leaving the PageStack alone", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		SetupResult.operations.navigate("Share")
		ExpectFunction(SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key)).toBe(true)
		ExpectFunction(SetupResult.operations.dismiss()).toBe(false)
	end)
	ItFunction("stays open when a page is pushed or navigated to, under the new page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.state.transients(false)).toEqual({ TransientsResultEntry })
		SetupResult.operations.navigate("Profile")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details", "Profile" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({ TransientsResultEntry })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
	end)
	ItFunction("closes an open Spotlight and a queued one when a page is pushed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Search")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		SetupResult.operations.navigate("Details")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		SetupResult.operations.navigate("Share")
		SetupResult.operations.navigate("Search")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		SetupResult.operations.navigate("Profile")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction(SetupResult.state.transients(false)[1].element).toBe("sheet")
		SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("looks up no transient route when a page is pushed with nothing open", function()
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateNavigationStateModule (upval), ExpectFunction (upval)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat" },
			pages = {
				AppLayoutsModule.page("Details"),
				AppLayoutsModule.page("Profile")
			}
		})
		local Count = 0
		local Copy = table.clone(ShellTestStructureModuleResult.registry)
		
		function Copy.getTransient(p2, p3)
			-- upvalues: Count (ref), ShellTestStructureModuleResult (copy)
			Count += 1
			
			return ShellTestStructureModuleResult.registry.getTransient(p2, p3)
		end
		
		local _, NavigationStateModule2 = CreateNavigationStateModule(Copy, ShellTestStructureModuleResult.store, {})
		NavigationStateModule2.navigate("Details")
		Count = 0
		NavigationStateModule2.navigate("Profile")
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("keeps the transients list as it is when a push finds only a gate open", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Gate")
		local TransientsResult = SetupResult.state.transients(false)
		local TransientsResultEntry = TransientsResult[1]
		ExpectFunction(#TransientsResult).toBe(1)
		SetupResult.operations.navigate("Details")
		local TransientsResult1 = SetupResult.state.transients(false)
		ExpectFunction(TransientsResult1).toBe(TransientsResult)
		ExpectFunction(TransientsResult1[1]).toBe(TransientsResultEntry)
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
	end)
	ItFunction("drops the Spotlight and keeps the Sheet over it when a page is pushed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Search")
		SetupResult.operations.navigate("Share")
		local TransientsResult = SetupResult.state.transients(false)
		ExpectFunction(#TransientsResult).toBe(2)
		local TransientsResultEntry = TransientsResult[1]
		local TransientsResultEntry1 = TransientsResult[2]
		ExpectFunction(TransientsResultEntry.name).toBe("Search")
		ExpectFunction(TransientsResultEntry1.name).toBe("Share")
		SetupResult.operations.navigate("Details")
		local TransientsResult1 = SetupResult.state.transients(false)
		ExpectFunction(#TransientsResult1).toBe(1)
		ExpectFunction(TransientsResult1[1]).toBe(TransientsResultEntry1)
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(TransientsResultEntry1.scope.isDisposed()).toBe(false)
	end)
	ItFunction("is dismissed by a navigate identical to the top page, which adds no page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		SetupResult.operations.navigate("Details")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("is dismissed by Screen Switching, and discarded with its context", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		SetupResult.operations.navigate("Chat")
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry1 = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.resetTo("Share")).toBe(false)
		SetupResult.operations.resetTo("Profile")
		ExpectFunction(TransientsResultEntry1.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("is not restored with its page when Screen Switching returns (Q1: only pages return)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Menu")
		SetupResult.operations.navigate("Alert")
		local TransientsResult = SetupResult.state.transients(false)
		SetupResult.operations.navigate("Chat")
		ExpectFunction(TransientsResult[1].scope.isDisposed()).toBe(true)
		ExpectFunction(TransientsResult[2].scope.isDisposed()).toBe(true)
		SetupResult.operations.navigate("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	DescribeFunction("stacking", function()
		-- upvalues: ItFunction (upval), setup (upval), ExpectFunction (upval), SignalsModule (upval), AppLayoutsModule (upval)
		local function elements(p2)
			local List = {}
			
			for _, value in p2.state.transients(false) do
				table.insert(List, value.name)
			end
			return List
		end
		
		ItFunction("queues a transient of an open element and presents it once the open one is dismissed (NAV-040)", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Share")
			local TransientsResultEntry = SetupResult.state.transients(false)[1]
			ExpectFunction(SetupResult.operations.navigate("Menu")).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
			SetupResult.operations.dismiss(TransientsResultEntry.key)
			ExpectFunction((elements(SetupResult))).toEqual({ "Menu" })
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
			SetupResult.operations.navigate("Alert")
			local TransientsResultEntry1 = SetupResult.state.transients(false)[2]
			ExpectFunction(SetupResult.operations.navigate("Gate")).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({ "Menu", "Alert" })
			SetupResult.operations.dismiss(TransientsResultEntry1.key)
			ExpectFunction((elements(SetupResult))).toEqual({ "Menu", "Gate" })
		end)
		ItFunction("keeps one Sheet and one Dialog, the Dialog on top", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Share")
			SetupResult.operations.navigate("Alert")
			ExpectFunction((elements(SetupResult))).toEqual({ "Share", "Alert" })
			local TransientsResultEntry = SetupResult.state.transients(false)[1]
			SetupResult.operations.navigate("Share")
			SetupResult.operations.navigate("Menu")
			ExpectFunction((elements(SetupResult))).toEqual({ "Share", "Alert" })
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
		end)
		ItFunction("leaves a stamped snapshot's transients unchanged by a later present", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Share")
			local TransientsResult = SetupResult.state.transients(false)
			ExpectFunction(#TransientsResult).toBe(1)
			SetupResult.operations.navigate("Alert")
			ExpectFunction(#TransientsResult).toBe(1)
			ExpectFunction(TransientsResult[1].name).toBe("Share")
			ExpectFunction((elements(SetupResult))).toEqual({ "Share", "Alert" })
		end)
		ItFunction("presents a Sheet only once the open Dialog is dismissed (Dialog -> Sheet)", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Gate")
			local TransientsResultEntry = SetupResult.state.transients(false)[1]
			SetupResult.operations.navigate("Share")
			ExpectFunction((elements(SetupResult))).toEqual({ "Gate" })
			SetupResult.operations.goBack()
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		end)
		ItFunction("queues a Dialog behind a non-dismissible one and presents each when the one before closes", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult, SetupResult2 = setup()
			SetupResult.operations.navigate("Gate")
			local TransientsResultEntry = SetupResult.state.transients(false)[1]
			ExpectFunction(SetupResult.operations.navigate("Alert", { order = 1 })).toBe(true)
			ExpectFunction(SetupResult.operations.navigate("Alert", { order = 2 })).toBe(true)
			ExpectFunction(SetupResult.operations.navigate("Share")).toBe(true)
			ExpectFunction(#SetupResult2).toBe(0)
			ExpectFunction((elements(SetupResult))).toEqual({ "Gate" })
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
			SetupResult.operations.dismiss(TransientsResultEntry.key)
			ExpectFunction((elements(SetupResult))).toEqual({ "Alert" })
			ExpectFunction(SetupResult.state.transients(false)[1].routeParameters).toEqual({ order = 1 })
			SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key)
			ExpectFunction(SetupResult.state.transients(false)[1].routeParameters).toEqual({ order = 2 })
			SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key)
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
		end)
		ItFunction("presents the next waiting transient when the first waiting one is closed by its owner", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			local Registry = SetupResult.registry
			SetupResult.operations.navigate("Share")
			local PresentRequestResult: () -> () = SetupResult.operations.presentRequest((Registry.getTransient("Menu")))
			SetupResult.operations.navigate("Alert")
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
			PresentRequestResult()
			ExpectFunction((elements(SetupResult))).toEqual({ "Share", "Alert" })
		end)
		ItFunction("drops the Dialogs waiting behind a gate when Screen Switching dismisses its layer", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Gate")
			SetupResult.operations.navigate("Alert")
			SetupResult.operations.navigate("Chat")
			SetupResult.operations.navigate("Home")
			ExpectFunction((elements(SetupResult))).toEqual({})
		end)
		ItFunction("queues Dialogs while the app gate shows and presents them once it closes", function()
			-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), elements (copy)
			local Signal, Signal2 = SignalsModule.createSignal(true)
			local SetupResult = setup(nil, Signal)
			ExpectFunction(SetupResult.operations.navigate("Alert")).toBe(true)
			ExpectFunction(SetupResult.operations.navigate("Share")).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({})
			Signal2(false)
			SetupResult.operations.presentQueued()
			ExpectFunction((elements(SetupResult))).toEqual({ "Alert" })
			SetupResult.operations.dismiss()
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
		end)
		ItFunction("gives an app layer request an entry outside every context, disposed by closeApp", function()
			-- upvalues: setup (upval), AppLayoutsModule (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			local OpenAppResult = SetupResult.operations.openApp(AppLayoutsModule.transient("Ask", { dialog = {} }), { id = 1 })
			ExpectFunction(OpenAppResult.routeParameters).toEqual({ id = 1 })
			ExpectFunction((elements(SetupResult))).toEqual({})
			local Flag = false
			SetupResult.state.setBackHandler(OpenAppResult.key, function(): boolean
				return true
			end)
			OpenAppResult.scope.onDispose(function()
				-- upvalues: Flag (ref)
				Flag = true
			end)
			ExpectFunction(SetupResult.state.getBackHandler(OpenAppResult.key)).never.toBeNil()
			SetupResult.operations.closeApp(OpenAppResult)
			ExpectFunction(Flag).toBe(true)
			ExpectFunction(SetupResult.state.getBackHandler(OpenAppResult.key)).toBeNil()
		end)
		ItFunction("presents a page-owned request as a transient and closes it by its Disconnect, once", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			local Registry = SetupResult.registry
			local PresentRequestResult: () -> () = SetupResult.operations.presentRequest(Registry.getTransient("Menu"), { id = 1 })
			ExpectFunction((elements(SetupResult))).toEqual({ "Menu" })
			ExpectFunction(SetupResult.state.transients(false)[1].routeParameters).toEqual({ id = 1 })
			PresentRequestResult()
			ExpectFunction((elements(SetupResult))).toEqual({})
			local PresentRequestResult1: () -> () = SetupResult.operations.presentRequest((Registry.getTransient("Menu")))
			SetupResult.operations.navigate("Share")
			PresentRequestResult1()
			ExpectFunction((elements(SetupResult))).toEqual({ "Share" })
		end)
		ItFunction("closes a page-owned request in a suspended context, and drops one waiting behind a gate", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			local PresentRequestResult: () -> () = SetupResult.operations.presentRequest((SetupResult.registry.getTransient("Menu")))
			SetupResult.operations.navigate("Insights")
			PresentRequestResult()
			SetupResult.operations.close()
			ExpectFunction((elements(SetupResult))).toEqual({})
			SetupResult.operations.navigate("Gate")
			SetupResult.operations.presentRequest((SetupResult.registry.getTransient("Alert")))()
			SetupResult.operations.dismiss()
			ExpectFunction((elements(SetupResult))).toEqual({})
		end)
		ItFunction("tells a page-owned request why it went: owner, user, navigation, a dropped wait", function()
			-- upvalues: setup (upval), ExpectFunction (upval)
			local SetupResult = setup()
			local MenuTransient = SetupResult.registry.getTransient("Menu")
			local AlertTransient = SetupResult.registry.getTransient("Alert")
			local List = {}
			
			local function _(p3)
				-- upvalues: List (copy)
				return function(p4)
					-- upvalues: List (upval), p3 (copy)
					table.insert(List, `{p3}:{p4}`)
				end
			end
			
			local v2 = "owned"
			SetupResult.operations.presentRequest(MenuTransient, nil, function(p3)
				-- upvalues: List (copy), v2 (copy)
				table.insert(List, `{v2}:{p3}`)
			end)()
			local v3 = "user"
			SetupResult.operations.presentRequest(MenuTransient, nil, function(p3)
				-- upvalues: List (copy), v3 (copy)
				table.insert(List, `{v3}:{p3}`)
			end)
			SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key, "user")
			local v4 = "switched"
			SetupResult.operations.presentRequest(AlertTransient, nil, function(p3)
				-- upvalues: List (copy), v4 (copy)
				table.insert(List, `{v4}:{p3}`)
			end)
			local v5 = "waiting"
			SetupResult.operations.presentRequest(AlertTransient, nil, function(p3)
				-- upvalues: List (copy), v5 (copy)
				table.insert(List, `{v5}:{p3}`)
			end)
			SetupResult.operations.navigate("Chat")
			ExpectFunction(List).toEqual({
				"owned:owner",
				"user:user",
				"waiting:navigation",
				"switched:navigation"
			})
		end)
		ItFunction("tells a request waiting behind the app gate it went when a link to what is shown changes nothing", function()
			-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval)
			local Signal, Signal2 = SignalsModule.createSignal(true)
			local SetupResult = setup(nil, Signal)
			local List = {}
			SetupResult.operations.presentRequest(SetupResult.registry.getTransient("Alert"), nil, function(p3)
				-- upvalues: List (copy)
				table.insert(List, p3)
			end)
			ExpectFunction(SetupResult.operations.navigateToStack({ { name = "Home" } })).toBe(true)
			ExpectFunction(List).toEqual({ "navigation" })
			Signal2(false)
		end)
		ItFunction("treats a DataDialog with dismissible = false as a gate", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.presentRequest(SetupResult.registry.getTransient("DataDialog"), { title = "gate", isDismissible = false })
			SetupResult.operations.navigate("Alert")
			ExpectFunction((elements(SetupResult))).toEqual({ "DataDialog" })
		end)
		ItFunction("is closed by the owner's goBack, dismiss and resetTo even when non-dismissible", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Gate")
			ExpectFunction(SetupResult.operations.goBack()).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({})
			SetupResult.operations.navigate("Gate")
			ExpectFunction(SetupResult.operations.dismiss(SetupResult.state.transients(false)[1].key)).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({})
			SetupResult.operations.navigate("Gate")
			local TransientsResultEntry = SetupResult.state.transients(false)[1]
			SetupResult.operations.resetTo("Profile")
			ExpectFunction((elements(SetupResult))).toEqual({})
			ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		end)
		ItFunction("is still dismissed by Screen Switching", function()
			-- upvalues: setup (upval), ExpectFunction (upval), elements (copy)
			local SetupResult = setup()
			SetupResult.operations.navigate("Share")
			SetupResult.operations.navigate("Gate")
			local TransientsResult = SetupResult.state.transients(false)
			SetupResult.operations.navigate("Chat")
			ExpectFunction(TransientsResult[1].scope.isDisposed()).toBe(true)
			ExpectFunction(TransientsResult[2].scope.isDisposed()).toBe(true)
			ExpectFunction((elements(SetupResult))).toEqual({})
		end)
	end)
end)
DescribeFunction("Closure", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("has nothing to close in a contextual context made by a reset: one page fails to go back, no hop to Home", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.resetStack({ { name = "Profile" } })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(SetupResult.operations.close()).toBe(false)
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Profile" })
	end)
	ItFunction("has none for a global Screen", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.operations.close()).toBe(false)
		SetupResult.operations.navigate("Chat")
		ExpectFunction(SetupResult.operations.close()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
	end)
end)
DescribeFunction("contextual Screen", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("is entered by navigate in its own contextual context and suspends the source intact", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(t)
		SetupResult.operations.navigate("Details")
		local PageStackResultEntry = SetupResult.state.pageStack(false)[1]
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry1 = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.navigate("Insights", { id = 1 })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1].routeParameters).toEqual({ id = 1 })
		local ContextsResult = SetupResult.state.contexts(false)
		ExpectFunction(#ContextsResult).toBe(2)
		ExpectFunction(ContextsResult[1].lifecycle).toBe("suspended")
		ExpectFunction(ContextsResult[1].pageStack).toEqual({ PageStackResultEntry, PageStackResultEntry1 })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(PageStackResultEntry1.scope.isDisposed()).toBe(false)
		ExpectFunction(t[#t]).toBe("+Insights:navigate")
		ExpectFunction(t[#t - 1]).toBe("-Details:navigate")
	end)
	ItFunction("takes pages pushed on it; Back pops them, then Returns to the source", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(t)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Insights")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Profile")
		ExpectFunction((names(SetupResult))).toEqual({ "Insights", "Profile" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("global")
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(1)
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(t[#t]).toBe("+Details:back")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("back")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
	end)
	ItFunction("closes by Closure from any depth without retracing its pages, restoring the source", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Insights")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Profile")
		local PageStackResult1 = SetupResult.state.pageStack(false)
		local list = {
			SetupResult.state.pageStack(false)[2],
			PageStackResult1[#PageStackResult1]
		}
		ExpectFunction(SetupResult.operations.close()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(list[1].scope.isDisposed()).toBe(true)
		ExpectFunction(list[2].scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.operations.close()).toBe(false)
	end)
	ItFunction("dismisses its transient before Back leaves it, and discards it on Closure", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Insights")
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry1 = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.close()).toBe(true)
		ExpectFunction(TransientsResultEntry1.scope.isDisposed()).toBe(true)
	end)
	ItFunction("nests: Back returns through each source in turn", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Chat")
		SetupResult.operations.navigate("Insights")
		ExpectFunction(SetupResult.operations.navigate("Reviews")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Reviews" })
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(4)
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
	end)
	ItFunction("pops to its root when navigated to again while active", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Insights")
		SetupResult.operations.navigate("Details")
		ExpectFunction(SetupResult.operations.navigate("Insights")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(2)
		ExpectFunction(SetupResult.operations.navigate("Insights")).toBe(false)
	end)
	ItFunction("is disposed by a tab switch; its source keeps its PageStack (NAV-009)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResultEntry = SetupResult.state.pageStack(false)[1]
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry1 = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Insights")
		local PageStackResult1 = SetupResult.state.pageStack(false)
		local PageStackResultEntry2 = PageStackResult1[#PageStackResult1]
		SetupResult.operations.navigate("Profile")
		local PageStackResult2 = SetupResult.state.pageStack(false)
		local PageStackResultEntry3 = PageStackResult2[#PageStackResult2]
		ExpectFunction(SetupResult.operations.navigate("Chat")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(PageStackResultEntry2.scope.isDisposed()).toBe(true)
		ExpectFunction(PageStackResultEntry3.scope.isDisposed()).toBe(true)
		ExpectFunction(PageStackResultEntry1.scope.isDisposed()).toBe(false)
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(2)
		SetupResult.operations.navigate("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		local PageStackResult3 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult3[#PageStackResult3]).toBe(PageStackResultEntry1)
	end)
	ItFunction("is disposed by pressing the tab it was entered from, which restores that tab's PageStack", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupResult.operations.navigate("Insights")
		ExpectFunction(SetupResult.operations.navigate("Home", nil, "tab-press")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(1)
	end)
	ItFunction("is the root of a reset or deep link, with no source to return to", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.operations.resetTo("Insights")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Insights" }, { name = "Details" } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights", "Details" })
		ExpectFunction(SetupResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction(SetupResult.operations.goBack()).toBe(false)
		ExpectFunction(SetupResult.operations.resetStack({ { name = "Home" }, { name = "Insights" } })).toBe(false)
	end)
end)

local function setupLifecycle()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy)
	local List = {}
	
	local function hooked(p2, p3)
		-- upvalues: List (copy)
		local P35 = p3 or {}
		
		function P35.onActivated(p4)
			-- upvalues: List (upval), p2 (copy)
			table.insert(List, `+{p2}:{p4.lifecycle}`)
		end
		
		function P35.onDeactivated(p4)
			-- upvalues: List (upval), p2 (copy)
			table.insert(List, `-{p2}:{p4.lifecycle}`)
		end
		
		return P35
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Insights" },
		pageOptions = {
			Home = hooked("Home"),
			Chat = hooked("Chat"),
			Insights = hooked("Insights")
		},
		pages = {
			AppLayoutsModule.page("Details", (hooked("Details"))),
			AppLayoutsModule.page("Prompt", (hooked("Prompt", { presentation = "overlay" })))
		},
		transients = { AppLayoutsModule.transient("Share") }
	})
	local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store)
	table.clear(List)
	
	return {
		state = NavigationStateModule,
		operations = NavigationStateModule2
	}, List
end

DescribeFunction("hook lifecycle", function()
	-- upvalues: ItFunction (copy), setupLifecycle (copy), ExpectFunction (copy)
	ItFunction("is active when only the ActivePage changes: push and pop", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Details")
		SetupLifecycleResult.operations.goBack()
		ExpectFunction(SetupLifecycleResult2).toEqual({
			"-Home:active",
			"+Details:active",
			"-Details:active",
			"+Home:active"
		})
	end)
	ItFunction("is suspended for the source of Screen Switching and of a contextual Screen", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Chat")
		SetupLifecycleResult.operations.navigate("Insights")
		ExpectFunction(SetupLifecycleResult2).toEqual({
			"-Home:suspended",
			"+Chat:active",
			"-Chat:suspended",
			"+Insights:active"
		})
	end)
	ItFunction("is active for the restored top page when Screen Switching returns to its Screen", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Details")
		SetupLifecycleResult.operations.navigate("Chat")
		table.clear(SetupLifecycleResult2)
		SetupLifecycleResult.operations.navigate("Home")
		ExpectFunction(SetupLifecycleResult2).toEqual({ "-Chat:suspended", "+Details:active" })
	end)
	ItFunction("is disposed for a contextual Screen left by Closure", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Insights")
		table.clear(SetupLifecycleResult2)
		ExpectFunction(SetupLifecycleResult.operations.close()).toBe(true)
		ExpectFunction(SetupLifecycleResult2).toEqual({ "-Insights:disposed", "+Home:active" })
	end)
	ItFunction("is disposed for a contextual Screen left by a tab switch", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Insights")
		table.clear(SetupLifecycleResult2)
		SetupLifecycleResult.operations.navigate("Chat")
		ExpectFunction(SetupLifecycleResult2).toEqual({ "-Insights:disposed", "+Chat:active" })
	end)
	ItFunction("is disposed for the ActivePage replaced by resetTo", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.resetTo("Chat")
		ExpectFunction(SetupLifecycleResult2).toEqual({ "-Home:disposed", "+Chat:active" })
	end)
end)
DescribeFunction("replace", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), SignalsModule (copy), setupLifecycle (copy)
	ItFunction("swaps the top page for a new entry with a fresh key, so Back lands on the page below", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Profile", { id = 1 })
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.replace("Profile", { id = 2 })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details", "Profile" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1].key).never.toBe(PageStackResultEntry.key)
		local PageStackResult2 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult2[#PageStackResult2].routeParameters).toEqual({ id = 2 })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		local PageStackResult3 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult3[#PageStackResult3].scope.isDisposed()).toBe(false)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "sequential", direction = "forward" })
		SetupResult.operations.goBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
	end)
	ItFunction("deactivates the old page, disposes it, then activates the new one, with cause navigate", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local List = {}
		local SetupResult = setup(List)
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		PageStackResult[#PageStackResult].scope.onDispose(function()
			-- upvalues: List (copy)
			table.insert(List, "disposed Details")
		end)
		table.clear(List)
		SetupResult.operations.replace("Profile")
		ExpectFunction(List).toEqual({
			"-Details:navigate",
			"disposed Details",
			"+Profile:navigate"
		})
	end)
	ItFunction("dismisses an open top transient and pushes the page; Back lands on the page below", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Share")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details", "Profile" })
		SetupResult.operations.goBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
	end)
	ItFunction("closes an open Spotlight beneath the Sheet, and a queued one, when it pushes the page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Search")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		SetupResult.operations.navigate("Share")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(2)
		ExpectFunction(SetupResult.operations.replace("Details")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		SetupResult.operations.navigate("Share")
		SetupResult.operations.navigate("Search")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("dismisses the page-owned Sheet under the top Dialog, with windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, nil, true)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Menu")
		SetupResult.operations.navigate("Alert")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(#SetupResult.state.transients(false)).toBe(2)
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Details", "Profile" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("drops a Sheet queued behind the top Sheet, with windows, so none presents over the new page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, nil, true)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Menu")
		SetupResult.operations.navigate("Share")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("drops a queued Spotlight when it swaps the top page with nothing open", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), names (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult = setup(nil, Signal)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Alert")
		SetupResult.operations.navigate("Search")
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Profile" })
		Signal2(false)
		SetupResult.operations.presentQueued()
		local TransientsResult = SetupResult.state.transients(false)
		ExpectFunction(#TransientsResult).toBe(1)
		ExpectFunction(TransientsResult[1].name).toBe("Alert")
		SetupResult.operations.dismiss()
		SetupResult.operations.presentQueued()
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("opens a window from the home context, dismissing its open Sheet, with windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, nil, true)
		local ActiveContextResult = SetupResult.state.activeContext(false)
		SetupResult.operations.navigate("Menu")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.replace("Details")).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Details" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
		local ContextsResultEntry = SetupResult.state.contexts(false)[1]
		ExpectFunction(ContextsResultEntry.key).toBe(ActiveContextResult.key)
		ExpectFunction(#ContextsResultEntry.pageStack).toBe(1)
		ExpectFunction(#ContextsResultEntry.transients).toBe(0)
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).key).toBe(ActiveContextResult.key)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("opens a window from the home context with nothing open, with windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, nil, true)
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(SetupResult.operations.replace("Details")).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Details" })
		ExpectFunction(SetupResult.state.contexts(false)[1].key).toBe(ActiveContextResult.key)
	end)
	ItFunction("opens a window from a contextual route entered from a window, returning to the route, with windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, nil, true)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Insights")
		local ActiveContextResult = SetupResult.state.activeContext(false)
		ExpectFunction(ActiveContextResult.isWindow).toBe(false)
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Profile" })
		ExpectFunction(SetupResult.operations.goBack()).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).key).toBe(ActiveContextResult.key)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
	end)
	ItFunction("swaps the top page in place inside a window, with windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, nil, true)
		SetupResult.operations.navigate("Details")
		local ActiveContextResult = SetupResult.state.activeContext(false)
		SetupResult.operations.navigate("Profile")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.replace("Details", { id = 2 })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).key).toBe(ActiveContextResult.key)
		ExpectFunction((names(SetupResult))).toEqual({ "Details", "Details" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(2)
	end)
	ItFunction("drops a queued page-owned Dialog and Sheet when it swaps the top page in a window, with windows", function()
		-- upvalues: SignalsModule (upval), setup (upval), ExpectFunction (upval), names (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SetupResult = setup(nil, Signal, true)
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Alert")
		SetupResult.operations.navigate("Menu")
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Profile" })
		Signal2(false)
		SetupResult.operations.presentQueued()
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
	end)
	ItFunction("keeps the page-owned Sheet under the top Dialog, and a queued Sheet, without windows", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.operations.navigate("Details")
		SetupResult.operations.navigate("Menu")
		SetupResult.operations.navigate("Alert")
		local TransientsResultEntry = SetupResult.state.transients(false)[1]
		ExpectFunction(SetupResult.operations.replace("Profile")).toBe(true)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({ TransientsResultEntry })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
		SetupResult.operations.navigate("Share")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		ExpectFunction(SetupResult.operations.replace("Details")).toBe(true)
		local TransientsResult = SetupResult.state.transients(false)
		ExpectFunction(#TransientsResult).toBe(1)
		ExpectFunction(TransientsResult[1].name).toBe("Share")
	end)
	ItFunction("is active for the replaced page's context", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult, SetupLifecycleResult2 = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Details")
		table.clear(SetupLifecycleResult2)
		SetupLifecycleResult.operations.replace("Prompt")
		ExpectFunction(SetupLifecycleResult2).toEqual({ "-Details:active", "+Prompt:active" })
	end)
	ItFunction("rejects a bare root, a Screen, a transient and an unknown route, leaving the PageStack as it was", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.operations.replace("Details")).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.operations.navigate("Details")
		local PageStackResult = SetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(SetupResult.operations.replace("Chat")).toBe(false)
		ExpectFunction(SetupResult.operations.replace("Insights")).toBe(false)
		ExpectFunction(SetupResult.operations.replace("Share")).toBe(false)
		ExpectFunction(SetupResult.operations.replace("Missing")).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Details" })
		local PageStackResult1 = SetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(#SetupResult2).toBe(5)
	end)
end)
DescribeFunction("Screen Context visible", function()
	-- upvalues: ItFunction (copy), setupLifecycle (copy), ExpectFunction (copy)
	ItFunction("is true for the active context with only its root, and for a transient above it", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult = setupLifecycle()
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(true)
		SetupLifecycleResult.operations.navigate("Share")
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(true)
	end)
	ItFunction("stays true under an overlay above the root, false under an opaque page", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Prompt")
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(true)
		SetupLifecycleResult.operations.navigate("Details")
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(false)
		SetupLifecycleResult.operations.goBack()
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(true)
		SetupLifecycleResult.operations.goBack()
		SetupLifecycleResult.operations.navigate("Details")
		ExpectFunction(SetupLifecycleResult.state.contexts(false)[1].visible).toBe(false)
	end)
	ItFunction("is false for a suspended context, whatever its stack", function()
		-- upvalues: setupLifecycle (upval), ExpectFunction (upval)
		local SetupLifecycleResult = setupLifecycle()
		SetupLifecycleResult.operations.navigate("Chat")
		local ContextsResult = SetupLifecycleResult.state.contexts(false)
		ExpectFunction(ContextsResult[1].lifecycle).toBe("suspended")
		ExpectFunction(ContextsResult[1].visible).toBe(false)
		ExpectFunction(ContextsResult[2].visible).toBe(true)
		SetupLifecycleResult.operations.navigate("Insights")
		ExpectFunction(SetupLifecycleResult.state.contexts(false)[2].visible).toBe(false)
		ExpectFunction(SetupLifecycleResult.state.activeContext(false).visible).toBe(true)
	end)
end)

local function setupPromotion()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy)
	local List = {}
	
	local function hooked(p2, p3)
		-- upvalues: List (copy)
		local P39 = p3 or {}
		
		function P39.onActivated(p4)
			-- upvalues: List (upval), p2 (copy)
			table.insert(List, `+{p2}:{p4.cause}`)
		end
		
		function P39.onDeactivated(p4)
			-- upvalues: List (upval), p2 (copy)
			table.insert(List, `-{p2}:{p4.cause}:{p4.lifecycle}`)
		end
		
		return P39
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Chat" },
		contextual = { "Promoted", "Other" },
		pageOptions = { Home = hooked("Home"), Promoted = hooked("Promoted") },
		pages = {
			AppLayoutsModule.page("Details"),
			AppLayoutsModule.page("Profile")
		},
		transients = {
			AppLayoutsModule.transient("Peek", {
				promotesTo = "Promoted",
				sheet = { snapPoints = { 0.5, 1 } }
			}),
			AppLayoutsModule.transient("Plain", { sheet = {} }),
			AppLayoutsModule.transient("Alert", { dialog = {} })
		}
	})
	local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store)
	table.clear(List)
	
	return {
		state = NavigationStateModule,
		operations = NavigationStateModule2
	}, List
end

local function transientNames(p2)
	local List = {}
	
	for _, value in p2.state.transients(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("Progressive Promotion", function()
	-- upvalues: ItFunction (copy), setupPromotion (copy), SignalsModule (copy), ExpectFunction (copy), names (copy), transientNames (copy)
	ItFunction("enters the contextual Screen and removes the Sheet in one commit, cause navigate", function()
		-- upvalues: setupPromotion (upval), SignalsModule (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult, SetupPromotionResult2 = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek", { id = 7 })
		local TransientsResultEntry = SetupPromotionResult.state.transients(false)[1]
		local PageStackResult = SetupPromotionResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p3)
			-- upvalues: SetupPromotionResult (copy), Count (ref)
			SetupPromotionResult.state.contexts(p3)
			Count += 1
		end)
		Count = 0
		ExpectFunction(SetupPromotionResult.operations.navigate("Promoted", { tab = "a" })).toBe(true)
		Effect()
		ExpectFunction(Count).toBe(1)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		ExpectFunction(SetupPromotionResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(SetupPromotionResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupPromotionResult.state.lastMotion()).toEqual({
			kind = "lateral",
			promotedFrom = TransientsResultEntry.key
		})
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].transients).toEqual({})
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].lifecycle).toBe("suspended")
		ExpectFunction(SetupPromotionResult2).toEqual({ "-Home:navigate:suspended", "+Promoted:navigate" })
	end)
	ItFunction("gives the promoted entry a fresh entry with the Sheet's parameters under the call's", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek", { id = 7, tab = "sheet" })
		SetupPromotionResult.operations.navigate("Promoted", { tab = "call" })
		local PageStackResult = SetupPromotionResult.state.pageStack(false)
		ExpectFunction(PageStackResult[#PageStackResult].routeParameters).toEqual({ id = 7, tab = "call" })
		local PageStackResult1 = SetupPromotionResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1].kind).toBe("page")
	end)
	ItFunction("promotes through a plain navigate as well", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		ExpectFunction(SetupPromotionResult.operations.navigate("Promoted")).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].transients).toEqual({})
	end)
	ItFunction("closes back to the source without the Sheet (Closure), the Sheet not restored", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval), transientNames (upval)
		local SetupPromotionResult, SetupPromotionResult2 = setupPromotion()
		SetupPromotionResult.operations.navigate("Details")
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Promoted")
		table.clear(SetupPromotionResult2)
		ExpectFunction(SetupPromotionResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home", "Details" })
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
		ExpectFunction(SetupPromotionResult.state.activeContext(false).entryType).toBe("global")
		ExpectFunction(#SetupPromotionResult.state.contexts(false)).toBe(1)
		ExpectFunction(SetupPromotionResult2).toEqual({ "-Promoted:back:disposed" })
		ExpectFunction(SetupPromotionResult.operations.goBack()).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home" })
	end)
	ItFunction("closes by close() as well", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval), transientNames (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Promoted")
		ExpectFunction(SetupPromotionResult.operations.close()).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home" })
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
	end)
	ItFunction("stacks pages on the promoted Screen; Back pops them before Closure", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval), transientNames (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Promoted")
		SetupPromotionResult.operations.navigate("Details")
		SetupPromotionResult.operations.navigate("Profile")
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted", "Details", "Profile" })
		SetupPromotionResult.operations.goBack()
		SetupPromotionResult.operations.goBack()
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		SetupPromotionResult.operations.goBack()
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home" })
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
	end)
	ItFunction("never turns the Screen back into a Sheet: navigating to the Sheet opens it on the promoted Screen", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval), transientNames (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Promoted")
		ExpectFunction(SetupPromotionResult.operations.navigate("Peek")).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		ExpectFunction(SetupPromotionResult.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({ "Peek" })
		SetupPromotionResult.operations.goBack()
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
		SetupPromotionResult.operations.goBack()
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home" })
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
	end)
	ItFunction("keeps the Sheet in the suspended source for a contextual Screen it does not declare", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		local TransientsResultEntry = SetupPromotionResult.state.transients(false)[1]
		ExpectFunction(SetupPromotionResult.operations.navigate("Other")).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Other" })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].transients).toEqual({ TransientsResultEntry })
		SetupPromotionResult.operations.goBack()
		ExpectFunction(SetupPromotionResult.state.transients(false)).toEqual({ TransientsResultEntry })
	end)
	ItFunction("keeps a Sheet that declares no promotesTo, even entering the same Screen", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Plain")
		local TransientsResultEntry = SetupPromotionResult.state.transients(false)[1]
		SetupPromotionResult.operations.navigate("Promoted")
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].transients).toEqual({ TransientsResultEntry })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
	end)
	ItFunction("keeps the Sheet on the source when a page is navigated to (B3 parity, not promotion)", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		local TransientsResultEntry = SetupPromotionResult.state.transients(false)[1]
		SetupPromotionResult.operations.navigate("Details")
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Home", "Details" })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(false)
		ExpectFunction(SetupPromotionResult.state.transients(false)).toEqual({ TransientsResultEntry })
	end)
	ItFunction("does not promote from a Dialog on top of the Sheet; the Sheet stays in the suspended source", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Alert")
		local TransientsResult = SetupPromotionResult.state.transients(false)
		ExpectFunction(SetupPromotionResult.operations.navigate("Promoted")).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		ExpectFunction(SetupPromotionResult.state.contexts(false)[1].transients).toEqual(TransientsResult)
		ExpectFunction(TransientsResult[1].scope.isDisposed()).toBe(false)
		ExpectFunction(TransientsResult[2].scope.isDisposed()).toBe(false)
		SetupPromotionResult.operations.goBack()
		ExpectFunction(SetupPromotionResult.state.transients(false)).toEqual(TransientsResult)
	end)
	ItFunction("promotes from no Sheet: a lone Dialog stays in the suspended source and returns on Closure", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), transientNames (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Alert")
		ExpectFunction(SetupPromotionResult.operations.navigate("Promoted")).toBe(true)
		SetupPromotionResult.operations.goBack()
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({ "Alert" })
	end)
	ItFunction("lets the promoted Screen present its own Sheet, separate from the source's (C-SHEET-018)", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval), transientNames (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Plain")
		SetupPromotionResult.operations.navigate("Other")
		SetupPromotionResult.operations.navigate("Peek")
		local TransientsResultEntry = SetupPromotionResult.state.transients(false)[1]
		SetupPromotionResult.operations.navigate("Promoted")
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Promoted" })
		ExpectFunction(TransientsResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupPromotionResult.operations.navigate("Plain")).toBe(true)
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({ "Plain" })
		SetupPromotionResult.operations.goBack()
		SetupPromotionResult.operations.goBack()
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Other" })
		ExpectFunction((transientNames(SetupPromotionResult))).toEqual({})
	end)
	ItFunction("a Screen Switch away from a promoted Screen disposes it", function()
		-- upvalues: setupPromotion (upval), ExpectFunction (upval), names (upval)
		local SetupPromotionResult = setupPromotion()
		SetupPromotionResult.operations.navigate("Peek")
		SetupPromotionResult.operations.navigate("Promoted")
		local PageStackResult = SetupPromotionResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		SetupPromotionResult.operations.navigate("Chat")
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction((names(SetupPromotionResult))).toEqual({ "Chat" })
	end)
end)
DescribeFunction("navigate over the navigation structure", function()
	-- upvalues: Parent (copy), AppLayoutsModule (copy), v1 (ref), CreateNavigationStateModule (copy), ItFunction (copy), ExpectFunction (copy), names (copy)
	local CreateNavigationStructureModule = require(script.Parent.createNavigationStructure)
	local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
	local RegistryIndexOfModule = require(script.Parent.registryIndexOf)
	
	local function stackSetup()
		-- upvalues: AppLayoutsModule (upval), CreateNavigationStructureModule (copy), RegistryIndexOfModule (copy), CreatePersistedValueModule (copy), v1 (upval), CreateNavigationStateModule (upval)
		local RootResult = AppLayoutsModule.root({
			pages = {
				AppLayoutsModule.page("Home"),
				AppLayoutsModule.page("Chat"),
				AppLayoutsModule.page("ExperienceDetail", {
					parameters = { universeId = { type = "number", isRequired = true } }
				})
			}
		})
		local Defaults = {
			version = 1,
			initial = "Home",
			bar = {
				{
					id = "home",
					route = "Home",
					labelKey = "CommonUI.Features.Label.Home",
					icon = "House"
				},
				{
					id = "chat",
					route = "Chat",
					labelKey = "CommonUI.Features.Label.Chat",
					icon = "Chat"
				}
			},
			containers = {},
			routes = { ExperienceDetail = { region = "support" } }
		}
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(RootResult, (CreateNavigationStructureModule({
			defaults = Defaults,
			index = RegistryIndexOfModule(RootResult, Defaults),
			cache = CreatePersistedValueModule(v1, {
				key = "NavigationStructureOverride",
				memory = true,
				version = 1
			}),
			identity = v1.identity,
			report = function(_) end
		})))
		
		return {
			state = NavigationStateModule,
			operations = NavigationStateModule2,
			registry = RootResult
		}
	end
	
	ItFunction("pushes a page again when it is further down, and adds nothing for a call identical to the top page", function()
		-- upvalues: stackSetup (copy), ExpectFunction (upval), names (upval)
		local StackSetupResult = stackSetup()
		ExpectFunction(StackSetupResult.operations.navigate("ExperienceDetail", { universeId = 1 })).toBe(true)
		ExpectFunction(StackSetupResult.operations.navigate("ExperienceDetail", { universeId = 2 })).toBe(true)
		ExpectFunction(StackSetupResult.operations.navigate("ExperienceDetail", { universeId = 1 })).toBe(true)
		ExpectFunction((names(StackSetupResult))).toEqual({
			"Home",
			"ExperienceDetail",
			"ExperienceDetail",
			"ExperienceDetail"
		})
		local PageStackResult = StackSetupResult.state.pageStack(false)
		local PageStackResultEntry = PageStackResult[#PageStackResult]
		ExpectFunction(StackSetupResult.operations.navigate("ExperienceDetail", { universeId = 1 })).toBe(false)
		ExpectFunction(#StackSetupResult.state.pageStack(false)).toBe(4)
		local PageStackResult1 = StackSetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult1[#PageStackResult1]).toBe(PageStackResultEntry)
		ExpectFunction(StackSetupResult.operations.navigate("Chat")).toBe(true)
		ExpectFunction((names(StackSetupResult))).toEqual({ "Chat" })
	end)
	ItFunction("replaces only a page the structure pushes, keeping the stack depth", function()
		-- upvalues: stackSetup (copy), ExpectFunction (upval), names (upval)
		local StackSetupResult = stackSetup()
		StackSetupResult.operations.navigate("ExperienceDetail", { universeId = 1 })
		ExpectFunction(StackSetupResult.operations.replace("ExperienceDetail", { universeId = 2 })).toBe(true)
		ExpectFunction((names(StackSetupResult))).toEqual({ "Home", "ExperienceDetail" })
		local PageStackResult = StackSetupResult.state.pageStack(false)
		ExpectFunction(PageStackResult[#PageStackResult].routeParameters.universeId).toBe(2)
		ExpectFunction(StackSetupResult.operations.replace("Chat")).toBe(false)
	end)
end)
DescribeFunction("role lookups", function()
	-- upvalues: ItFunction (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read the bar and containers once per structure, not per navigation call or entry", function()
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateNavigationStateModule (upval), ExpectFunction (upval)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat" },
			containers = { Home = { views = { "Feed", "Friends" } } },
			pages = { AppLayoutsModule.page("Details") }
		})
		local Count = 0
		
		local function _(p3)
			-- upvalues: Count (ref)
			setmetatable(p3, {
				__iter = function(p4)
					-- upvalues: Count (upval)
					Count += 1
					
					return next, p4
				end
			})
		end
		
		setmetatable(ShellTestStructureModuleResult.structure.bar, {
			__iter = function(p3)
				-- upvalues: Count (ref)
				Count += 1
				
				return next, p3
			end
		})
		setmetatable(ShellTestStructureModuleResult.structure.containers, {
			__iter = function(p3)
				-- upvalues: Count (ref)
				Count += 1
				
				return next, p3
			end
		})
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store)
		
		for _ = 1, 10 do
			NavigationStateModule2.navigate("Details")
			NavigationStateModule2.navigate("Friends")
			NavigationStateModule2.navigate("Feed")
			NavigationStateModule2.navigate("Chat")
			NavigationStateModule2.navigate("Details")
			NavigationStateModule2.navigate("Home")
		end
		ExpectFunction(NavigationStateModule.pageStack(false)[1].name).toBe("Home")
		ExpectFunction(Count).toBe(2)
	end)
end)
DescribeFunction("bar entry parameters", function()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), ExpectFunction (copy), CreateNavigationStateModule (copy), ItFunction (copy)
	local function barHarness(Initial)
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), ExpectFunction (upval), CreateNavigationStateModule (upval)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Badges", "Chat" },
			containers = { Chat = { views = { "Calls", "Inbox" } } },
			pages = {
				AppLayoutsModule.page("Badges", { parameters = { filter = { type = "string" } } }),
				AppLayoutsModule.page("Chat", { parameters = { filter = { type = "string" } } }),
				AppLayoutsModule.page("Details")
			}
		})
		ExpectFunction((ShellTestStructureModuleResult.store.offer({
			version = 1,
			initial = Initial,
			bar = {
				{
					id = "home",
					route = "Home",
					labelKey = "Home",
					icon = "House"
				},
				{
					id = "badges",
					route = "Badges",
					labelKey = "Badges",
					icon = "Star",
					parameters = { filter = "new" }
				},
				{
					id = "chat",
					route = "Chat",
					labelKey = "Chat",
					icon = "Chat",
					parameters = { filter = "x" }
				}
			}
		}))).toBe(true)
		ShellTestStructureModuleResult.store.applyAtSignIn()
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store)
		
		return {
			state = NavigationStateModule,
			operations = NavigationStateModule2,
			registry = ShellTestStructureModuleResult.registry
		}
	end
	
	local function _(p3)
		return p3.state.pageStack(false)[1].routeParameters
	end
	
	ItFunction("keeps a Screen's root parameters on switch-back, and a same-tab call with only the root is a no-op", function()
		-- upvalues: barHarness (copy), ExpectFunction (upval)
		local BarHarnessResult = barHarness()
		ExpectFunction(BarHarnessResult.operations.navigate("Badges", nil, "tab-press")).toBe(true)
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].routeParameters).toEqual({ filter = "new" })
		ExpectFunction(BarHarnessResult.operations.navigate("Badges", { filter = "all" })).toBe(true)
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].routeParameters).toEqual({ filter = "all" })
		BarHarnessResult.operations.navigate("Home", nil, "tab-press")
		ExpectFunction(BarHarnessResult.operations.navigate("Badges", nil, "tab-press")).toBe(true)
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].routeParameters).toEqual({ filter = "all" })
		ExpectFunction(BarHarnessResult.operations.navigate("Badges", nil, "tab-press")).toBe(false)
	end)
	ItFunction("opens a container's root with its entry's parameters by a view's navigate, a reset and a deep link", function()
		-- upvalues: barHarness (copy), ExpectFunction (upval)
		local BarHarnessResult = barHarness()
		ExpectFunction(BarHarnessResult.operations.navigate("Calls")).toBe(true)
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].name).toBe("Chat")
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].routeParameters).toEqual({ filter = "x" })
		local BarHarnessResult1 = barHarness()
		ExpectFunction(BarHarnessResult1.operations.resetTo("Inbox")).toBe(true)
		ExpectFunction(BarHarnessResult1.state.pageStack(false)[1].routeParameters).toEqual({ filter = "x" })
		local BarHarnessResult2 = barHarness()
		ExpectFunction(BarHarnessResult2.operations.resetStack({ { name = "Calls" } })).toBe(true)
		ExpectFunction(BarHarnessResult2.state.pageStack(false)[1].routeParameters).toEqual({ filter = "x" })
	end)
	ItFunction("opens a bar entry's root with its entry's parameters by resetTo, resetStack and as the initial route", function()
		-- upvalues: barHarness (copy), ExpectFunction (upval)
		local BarHarnessResult = barHarness()
		ExpectFunction(BarHarnessResult.operations.resetTo("Badges")).toBe(true)
		ExpectFunction(BarHarnessResult.state.pageStack(false)[1].routeParameters).toEqual({ filter = "new" })
		local BarHarnessResult1 = barHarness()
		ExpectFunction(BarHarnessResult1.operations.resetStack({ { name = "Badges" }, { name = "Details" } })).toBe(true)
		ExpectFunction(BarHarnessResult1.state.pageStack(false)[1].routeParameters).toEqual({ filter = "new" })
		local BarHarnessResult11 = barHarness()
		ExpectFunction(BarHarnessResult11.operations.resetStack({ { name = "Badges", routeParameters = { filter = "z" } } })).toBe(true)
		ExpectFunction(BarHarnessResult11.state.pageStack(false)[1].routeParameters).toEqual({ filter = "z" })
		ExpectFunction(#BarHarnessResult1.state.pageStack(false)).toBe(2)
		local Badges = barHarness("Badges")
		ExpectFunction(Badges.state.pageStack(false)[1].name).toBe("Badges")
		ExpectFunction(Badges.state.pageStack(false)[1].routeParameters).toEqual({ filter = "new" })
	end)
end)
DescribeFunction("beforeNavigation", function()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateNavigationStateModule (copy), ItFunction (copy), ExpectFunction (copy), v4 (ref)
	local function countingSetup(ShouldOpenPagesInWindows)
		-- upvalues: ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateNavigationStateModule (upval)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Chat", "Feed" },
			contextual = { "Insights" },
			containers = {
				Hub = { initial = "Add", views = { "Add", "My" } },
				Social = { initial = "Mutuals", views = { "Mutuals", "Friends" } },
				Feed = { initial = "Home", views = { "Home", "Games" } }
			},
			pages = {
				AppLayoutsModule.page("Hub", { parent = "Chat" }),
				AppLayoutsModule.page("Add"),
				AppLayoutsModule.page("My"),
				AppLayoutsModule.page("Details"),
				AppLayoutsModule.page("Social", {
					parent = "Chat",
					parameters = { profileId = { type = "string", isRequired = true } }
				}),
				AppLayoutsModule.page("Mutuals"),
				AppLayoutsModule.page("Friends"),
				AppLayoutsModule.page("Home"),
				AppLayoutsModule.page("Games")
			}
		})
		local config = { count = 0 }
		local config1 = { value = false }
		local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(ShellTestStructureModuleResult.registry, ShellTestStructureModuleResult.store, {
			shouldOpenPagesInWindows = ShouldOpenPagesInWindows,
			beforeNavigation = function()
				-- upvalues: config (copy)
				config.count += 1
			end,
			isSubtabVisible = function(_): boolean
				-- upvalues: config1 (copy)
				if config1.value then
					error("subtab policy failed")
				end
				return true
			end
		})
		
		return {
			state = NavigationStateModule,
			operations = NavigationStateModule2,
			registry = ShellTestStructureModuleResult.registry
		}, config, config1
	end
	
	ItFunction("runs once for each kind of accepted call, a call that changes nothing included", function()
		-- upvalues: countingSetup (copy), ExpectFunction (upval)
		local CountingSetupResult, CountingSetupResult2 = countingSetup()
		
		local function _(Callback: () -> ())
			-- upvalues: CountingSetupResult2 (copy), ExpectFunction (upval)
			local Count = CountingSetupResult2.count
			Callback()
			ExpectFunction(CountingSetupResult2.count - Count).toBe(1)
		end
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.navigate("Details")
		end
		
		local _ = CountingSetupResult.operations.navigate("Details")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.navigate("Details")
		end
		
		local _ = CountingSetupResult.operations.navigate("Details")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.replace("Hub")
		end
		
		local _ = CountingSetupResult.operations.replace("Hub")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			local PageStackResult = CountingSetupResult.state.pageStack(false)
			
			return CountingSetupResult.operations.switchSubtab(PageStackResult[#PageStackResult].key, "My", "tab-press")
		end
		
		local PageStackResult = CountingSetupResult.state.pageStack(false)
		local _ = CountingSetupResult.operations.switchSubtab(PageStackResult[#PageStackResult].key, "My", "tab-press")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.navigate("Insights")
		end
		
		local _ = CountingSetupResult.operations.navigate("Insights")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.close()
		end
		
		local _ = CountingSetupResult.operations.close()
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
		local Count = CountingSetupResult2.count;
		(function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.resetStack({ { name = "Chat" }, { name = "Details" } })
		end)()
		ExpectFunction(CountingSetupResult2.count - Count).toBe(1)
		
		local _ = function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.resetTo("Chat")
		end
		
		local _ = CountingSetupResult.operations.resetTo("Chat")
		ExpectFunction(CountingSetupResult2.count - CountingSetupResult2.count).toBe(1)
	end)
	ItFunction("never runs for a rejected call", function()
		-- upvalues: countingSetup (copy), v4 (upval), ExpectFunction (upval)
		local CountingSetupResult, CountingSetupResult2, CountingSetupResult3 = countingSetup()
		local List = {}
		
		v4 = function(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end
		
		local function _(Callback)
			-- upvalues: CountingSetupResult2 (copy), ExpectFunction (upval)
			local Count = CountingSetupResult2.count
			ExpectFunction(Callback()).toBe(false)
			ExpectFunction(CountingSetupResult2.count).toBe(Count)
		end
		
		local Count = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.navigate("NotARoute")
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count)
		local Count1 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.navigate("Mutuals")
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count1)
		local Count2 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.resetTo("Mutuals")
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count2)
		local Count3 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.resetStack({ { name = "Chat" }, { name = "Mutuals" } })
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count3)
		local Count4 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.replace("Details")
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count4)
		local Count5 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			return CountingSetupResult.operations.close()
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count5)
		ExpectFunction(CountingSetupResult.operations.navigate("Hub")).toBe(true)
		CountingSetupResult3.value = true
		local Count6 = CountingSetupResult2.count
		ExpectFunction((function()
			-- upvalues: CountingSetupResult (copy)
			local PageStackResult = CountingSetupResult.state.pageStack(false)
			
			return CountingSetupResult.operations.switchSubtab(PageStackResult[#PageStackResult].key, "My", "tab-press")
		end)()).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(Count6)
		CountingSetupResult3.value = false
		ExpectFunction(#List > 0).toBe(true)
	end)
	ItFunction("never runs for a subtab-route call that would open its container in a window without its subject", function()
		-- upvalues: countingSetup (copy), ExpectFunction (upval)
		local CountingSetupResult, CountingSetupResult2 = countingSetup(true)
		ExpectFunction(CountingSetupResult.operations.navigate("Mutuals")).toBe(false)
		ExpectFunction(CountingSetupResult2.count).toBe(0)
	end)
end)