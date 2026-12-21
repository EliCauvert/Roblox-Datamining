local Parent = script:FindFirstAncestor("AppShell").Parent
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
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
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Adaptivity.Input.getInputStore)
	
	return function()
		-- upvalues: v1 (upval), RequireActualResult (copy)
		return v1 or RequireActualResult()
	end
end)
AfterEachFunction(function()
	-- upvalues: v1 (ref)
	v1 = nil
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local GetFunction1 = require(Parent.AppShell.navigationStructureOf).get
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreatePageRouteModule = require(Parent.Host.createPageRoute)
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)

local function setup(List1, p1, ShouldOpenPagesInWindows)
	-- upvalues: List (ref), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy)
	List = p1
	local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
	
	local function onActivated(p2)
		-- upvalues: List1 (copy)
		if List1 then
			table.insert(List1, `{p2.entry.name}:{p2.cause}`)
		end
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = {
			"Home",
			"Chat",
			{ route = "Moments", retap = "none" },
			"Discover"
		},
		contextual = { "Insights" },
		support = { "GameDetails" },
		roles = { Home = { region = "content" } },
		pageOptions = {
			Home = { onActivated = onActivated },
			Chat = { onActivated = onActivated }
		},
		pages = { AppLayoutsModule.page("Settings") },
		transients = {
			AppLayoutsModule.transient("Share"),
			AppLayoutsModule.transient("Menu", { sheet = {} }),
			AppLayoutsModule.transient("Peek", {
				promotesTo = "Insights",
				sheet = { snapPoints = { 0.5, 1 } }
			}),
			AppLayoutsModule.transient("Alert", { dialog = {} }),
			AppLayoutsModule.transient("Gate", { isDismissible = false, dialog = {} }),
			AppLayoutsModule.transient("Ask", { dialog = {} }),
			AppLayoutsModule.transient("Invite", { dialog = {} }),
			AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }),
			AppLayoutsModule.transient("LocalCall", { companion = {} })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	return AppShellModule, CallbackResult, CallbackResult2
end

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("host.navigation", function()
	-- upvalues: ItFunction (copy), setup (copy), CreatePageRouteModule (copy), ExpectFunction (copy), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CountNodesModule (copy)
	ItFunction("navigateRoute pushes the page and holds its payload for the entry's life, then releases it", function()
		-- upvalues: setup (upval), CreatePageRouteModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Settings = CreatePageRouteModule("Settings")
		SetupResult2.navigation.navigateRoute(Settings, { tab = "a" }, "payload")
		local PageStackResultEntry = SetupResult.state.pageStack(false)[#SetupResult.state.pageStack(false)]
		ExpectFunction(PageStackResultEntry.name).toBe("Settings")
		ExpectFunction(PageStackResultEntry.routeParameters).toEqual({ tab = "a" })
		ExpectFunction(Settings.payloadOf(PageStackResultEntry.key)).toBe("payload")
		SetupResult2.navigation.goBack()
		ExpectFunction(Settings.payloadOf(PageStackResultEntry.key)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("navigateRoute holds nothing for a call that opens no entry (identical to the top page)", function()
		-- upvalues: setup (upval), CreatePageRouteModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Settings = CreatePageRouteModule("Settings")
		SetupResult2.navigation.navigateRoute(Settings, nil, "first")
		local Count = #SetupResult.state.pageStack(false)
		SetupResult2.navigation.navigateRoute(Settings, nil, "second")
		ExpectFunction(#SetupResult.state.pageStack(false)).toBe(Count)
		ExpectFunction(Settings.payloadOf(SetupResult.state.pageStack(false)[Count].key)).toBe("first")
		SetupResult.destroy()
	end)
	
	local function recordingRoute(p2)
		-- upvalues: CreatePageRouteModule (upval)
		local PageRouteModule = CreatePageRouteModule(p2)
		local List = {}
		
		return {
			route = PageRouteModule.route,
			payloadOf = PageRouteModule.payloadOf,
			attach = function(p3)
				-- upvalues: PageRouteModule (copy), List (copy)
				local AttachResult = PageRouteModule.attach(p3)
				
				return function(p4)
					-- upvalues: List (upval), AttachResult (copy)
					table.insert(List, p4)
					
					return AttachResult(p4)
				end
			end
		}, List
	end
	
	ItFunction("navigateRoute holds nothing for a route that is not a pushed page (a bar tab, a transient)", function()
		-- upvalues: setup (upval), recordingRoute (copy), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		
		for _, value in { "Chat", "Share" } do
			local RecordingRouteResult, RecordingRouteResult2 = recordingRoute(value)
			SetupResult2.navigation.navigateRoute(RecordingRouteResult, nil, "payload")
			ExpectFunction(#RecordingRouteResult2).toBe(0)
		end
		SetupResult.destroy()
	end)
	ItFunction("navigateRoute holds the payload on the window's root entry when pages open in windows", function()
		-- upvalues: setup (upval), recordingRoute (copy), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(nil, nil, true)
		local Settings, Settings2 = recordingRoute("Settings")
		SetupResult2.navigation.navigateRoute(Settings, nil, "payload")
		ExpectFunction(#Settings2).toBe(1)
		ExpectFunction(Settings.payloadOf(Settings2[1])).toBe("payload")
		SetupResult.destroy()
	end)
	ItFunction("reports the active route and which routes are on screen in split view", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("GameDetails")
		ExpectFunction(SetupResult.panes(false).mode).toBe("split")
		ExpectFunction(SetupResult2.navigation.isOnScreen("Home")(false)).toBe(true)
		ExpectFunction(SetupResult2.navigation.isOnScreen("GameDetails")(false)).toBe(true)
		SetupResult2.navigation.goBack()
		ExpectFunction(SetupResult2.navigation.isOnScreen("GameDetails")(false)).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("gives analyticsRouteNames as the routed stack's own names, root first, when no analytics route is given", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local AnalyticsRouteNamesFunction = SetupResult2.navigation.analyticsRouteNames
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home" })
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult2.navigation.analyticsRouteNames).toBe(AnalyticsRouteNamesFunction)
		SetupResult2.navigation.goBack()
		ExpectFunction(AnalyticsRouteNamesFunction(false)).toEqual({ "Home" })
		SetupResult.destroy()
	end)
	ItFunction("takes the names from the analyticsRouteNames option, built once over the shell's navigation state", function()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), ExpectFunction (upval)
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat" },
			pages = { AppLayoutsModule.page("Settings") }
		})
		local Count = 0
		local v2 = nil
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2,
			analyticsRouteNames = function(p2)
				-- upvalues: Count (ref), v2 (ref)
				Count += 1
				v2 = p2
				
				return function()
					return { "Mapped" }
				end
			end
		})
		CallbackResult.navigation = AppShellModule.navigation
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v2).toBe(AppShellModule.state)
		ExpectFunction(CallbackResult.navigation.analyticsRouteNames(false)).toEqual({ "Mapped" })
		AppShellModule.destroy()
	end)
	ItFunction("returns the same getter for a route and builds nothing the second time", function()
		-- upvalues: setup (upval), CountNodesModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Home = SetupResult2.navigation.isOnScreen("Home")
		ExpectFunction(CountNodesModule(function()
			-- upvalues: ExpectFunction (upval), SetupResult2 (copy), Home (copy)
			ExpectFunction(SetupResult2.navigation.isOnScreen("Home")).toBe(Home)
		end).computeds).toBe(0)
		SetupResult.destroy()
	end)
	ItFunction("hides the page under an opaque page in single view", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult2.navigation.isOnScreen("Home")(false)).toBe(false)
		ExpectFunction(SetupResult2.navigation.isOnScreen("Settings")(false)).toBe(true)
		SetupResult.destroy()
	end)
end)
DescribeFunction("tabs", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), SignalsModule (copy), CreateVisibleTabsModule (copy)
	ItFunction("switches Screen through the commands with cause tab-press", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(t)
		SetupResult2.navigation.navigate("Settings")
		SetupResult.commands.pressTab("Chat")
		SetupResult2.navigation.navigate("Home")
		SetupResult2.navigation.navigate("Home")
		ExpectFunction(t).toEqual({ "Home:initial", "Chat:tab-press", "Home:navigate" })
		SetupResult.destroy()
	end)
	ItFunction("scrolls the active tab's page to top on re-tap, and refreshes when already at the top", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Causes = {}
		local Flag = true
		SetupResult.state.setRetapTarget(SetupResult.active(false).activePage.key, {
			scrollToTop = function()
				-- upvalues: Flag (ref)
				return Flag
			end,
			refresh = function(p2)
				-- upvalues: Causes (copy)
				table.insert(Causes, p2.cause)
			end
		})
		SetupResult.commands.pressTab("Home")
		ExpectFunction(Causes).toEqual({})
		Flag = false
		SetupResult.commands.pressTab("Home")
		ExpectFunction(Causes).toEqual({ "tab-retap" })
		SetupResult.destroy()
	end)
	ItFunction("does nothing on re-tap of a retap = none tab, and navigates into it from another tab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.pressTab("Moments")
		ExpectFunction((names(SetupResult))).toEqual({ "Moments" })
		local ActivePage = SetupResult.active(false).activePage
		local Count = 0
		SetupResult.state.setRetapTarget(ActivePage.key, {
			scrollToTop = function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end,
			refresh = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		SetupResult.commands.pressTab("Moments")
		ExpectFunction(Count).toBe(0)
		ExpectFunction(SetupResult.active(false).activePage.key).toBe(ActivePage.key)
		SetupResult.destroy()
	end)
	ItFunction("pops back to the tab instead of re-tapping when a page is above it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		local Count = 0
		SetupResult.state.setRetapTarget(SetupResult.active(false).activePage.key, {
			refresh = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		SetupResult2.navigation.navigate("Settings")
		SetupResult.commands.pressTab("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(Count).toBe(0)
		SetupResult.destroy()
	end)
	ItFunction("keeps every candidate in the registry and filters the visible tabs reactively", function()
		-- upvalues: setup (upval), SignalsModule (upval), CreateVisibleTabsModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local StructureFunction = SetupResult.navigationStructure.structure
		local VisibleTabsModule = CreateVisibleTabsModule(StructureFunction, function(p2, p3)
			-- upvalues: Signal (copy)
			return p2.route ~= "Chat" or Signal(p3)
		end)
		ExpectFunction(#StructureFunction(false).bar).toBe(4)
		ExpectFunction(#VisibleTabsModule(false)).toBe(3)
		Signal2(true)
		ExpectFunction(VisibleTabsModule(false)[2].route).toBe("Chat")
		SetupResult.destroy()
	end)
end)
DescribeFunction("split eligibility", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("drops support routes when a role-less page makes the stack ineligible", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("GameDetails")
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "sequential", direction = "forward" })
		SetupResult.destroy()
	end)
	ItFunction("keeps an ineligible tab's support page when Screen Switching returns to it (NAV-009)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.pressTab("Chat")
		SetupResult2.navigation.navigate("GameDetails")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "GameDetails" })
		SetupResult.commands.pressTab("Home")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "GameDetails" })
		SetupResult.destroy()
	end)
	ItFunction("turns split view on and off with the display store's orientation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult.panes(false).mode).toBe("split")
		SetupResult3.setViewportSize(Vector2.new(1280, 1600))
		ExpectFunction(SetupResult.panes(false).mode).never.toBe("split")
		SetupResult3.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(SetupResult.panes(false).mode).toBe("split")
		SetupResult.destroy()
	end)
end)
DescribeFunction("host.navigation.navigate to a page already on the stack", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("pushes a second page of the same name, and adds nothing for a call identical to the top page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings", { id = 1 })
		SetupResult2.navigation.navigate("Settings", { id = 2 })
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings", "Settings" })
		SetupResult2.navigation.navigate("Settings", { id = 2 })
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings", "Settings" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("handleBackButton", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("lets the top entry's back handler take it first", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		local Count = 0
		SetupResult.state.setBackHandler(SetupResult.active(false).activePage.key, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return true
		end)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(Count).toBe(1)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult.destroy()
	end)
	ItFunction("pops with cause back when the handler declines, a page is above the base", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(t)
		SetupResult2.navigation.navigate("Settings")
		SetupResult.state.setBackHandler(SetupResult.active(false).activePage.key, function(): boolean
			return false
		end)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(t[#t]).toBe("Home:back")
		SetupResult.destroy()
	end)
	ItFunction("reports a throwing handler (to onError, not the host) and falls through to the pop", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(nil, t)
		SetupResult2.navigation.navigate("Settings")
		SetupResult.state.setBackHandler(SetupResult.active(false).activePage.key, function()
			error("boom")
		end)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(#t).toBe(1)
		SetupResult.destroy()
	end)
	ItFunction("is unconsumed on the bare initial tab, so the host shows its exit dialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("Dismissal and Closure", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy), DescribeFunction (copy)
	ItFunction("exposes the active Screen Context visible: false under an opaque page, true under a transient", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.active(false).context.visible).toBe(true)
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.active(false).context.visible).toBe(false)
		SetupResult2.navigation.goBack()
		SetupResult2.navigation.navigate("Share")
		ExpectFunction(SetupResult.active(false).context.visible).toBe(true)
		SetupResult.destroy()
	end)
	ItFunction("presents a transient off the PageStack and dismisses it, leaving navigation unchanged", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.navigation.navigate("Share")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Settings")
		ExpectFunction(SetupResult2.navigation.isOnScreen("Share")(false)).toBe(true)
		ExpectFunction(SetupResult.active(false).transient.name).toBe("Share")
		ExpectFunction(SetupResult.commands.dismiss()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction(SetupResult.commands.dismiss()).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("dismisses the top transient on Back and system back before any page pops", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.navigation.navigate("Share")
		SetupResult2.navigation.goBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult2.navigation.navigate("Share")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("has no Closure of a contextual Screen Context made by a reset: Back and system back fail on one page, no hop to Home", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.resetTo("Settings")
		ExpectFunction(SetupResult.active(false).context.entryType).toBe("contextual")
		ExpectFunction(SetupResult.commands.close({})).toBe(false)
		ExpectFunction(SetupResult.commands.goBack()).toBe(false)
		SetupResult2.navigation.goBack()
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Settings" })
		SetupResult.destroy()
	end)
	ItFunction("returns from a contextual Screen entered by navigate: close, Back and system back", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.navigation.navigate("Insights")
		ExpectFunction(SetupResult.active(false).screen).toBeNil()
		ExpectFunction(SetupResult.commands.close({})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.navigation.navigate("Insights")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.navigation.navigate("Insights")
		SetupResult2.navigation.goBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult.destroy()
	end)
	ItFunction("keeps a contextual Screen out of the tabs and switches tabs away from it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local StructureResult = SetupResult.navigationStructure.structure(false)
		
		for _, value in StructureResult.bar do
			ExpectFunction(StructureResult.routes[value.route] and StructureResult.routes[value.route].contextual).never.toBe(true)
		end
		ExpectFunction(StructureResult.routes.Insights.contextual).toBe(true)
		SetupResult.commands.navigate("Insights")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.active(false).context.entryType).toBe("global")
		SetupResult.destroy()
	end)
	DescribeFunction("non-dismissible Dialog", function()
		-- upvalues: ItFunction (upval), setup (upval), ExpectFunction (upval), names (upval)
		ItFunction("consumes Back and system back without Dismissal, a page pop or an exit", function()
			-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("Settings")
			SetupResult2.navigation.navigate("Gate")
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(SetupResult.active(false).transient.name).toBe("Gate")
			ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
			SetupResult.destroy()
		end)
		ItFunction("consumes Back over a Sheet beneath it", function()
			-- upvalues: setup (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("Share")
			SetupResult2.navigation.navigate("Gate")
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(#SetupResult.active(false).context.transients).toBe(2)
			SetupResult.destroy()
		end)
		ItFunction("runs its own back handler first", function()
			-- upvalues: setup (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("Gate")
			local Count = 0
			SetupResult.state.setBackHandler(SetupResult.active(false).transient.key, function(): boolean
				-- upvalues: Count (ref)
				Count += 1
				
				return true
			end)
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(Count).toBe(1)
			SetupResult.destroy()
		end)
		ItFunction("closes by the owner's goBack, then Back works as before", function()
			-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("Settings")
			SetupResult2.navigation.navigate("Gate")
			SetupResult2.navigation.goBack()
			ExpectFunction(SetupResult.active(false).transient).toBeNil()
			ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction((names(SetupResult))).toEqual({ "Home" })
			SetupResult.destroy()
		end)
		ItFunction("leaves a dismissible Dialog and a Sheet closing on Back", function()
			-- upvalues: setup (upval), ExpectFunction (upval)
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("Alert")
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(SetupResult.active(false).transient).toBeNil()
			SetupResult.destroy()
		end)
	end)
	ItFunction("promotes a Sheet through host.navigation: Insights replaces it, Back and close return without it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.navigation.navigate("Peek")
		ExpectFunction(SetupResult2.navigation.isOnScreen("Peek")(false)).toBe(true)
		SetupResult2.navigation.navigate("Insights")
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction(SetupResult2.navigation.isOnScreen("Peek")(false)).toBe(false)
		ExpectFunction(SetupResult.active(false).context.entryType).toBe("contextual")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Insights")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult2.navigation.navigate("Peek")
		SetupResult2.navigation.navigate("Insights")
		ExpectFunction(SetupResult.commands.close({})).toBe(true)
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult.destroy()
	end)
	ItFunction("Screen Switching dismisses an open Sheet and Dialog, also when its page returns (Q1)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Share")
		SetupResult.commands.navigate("Gate")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult.commands.pressTab("Home")
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.navigate("Menu")
		SetupResult.commands.pressTab("Chat")
		SetupResult.commands.pressTab("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult.destroy()
	end)
end)
DescribeFunction("Back on a bare tab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("leaves Back and system back unconsumed on a bare non-initial tab (NAV-051, one chain)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.pressTab("Chat")
		SetupResult2.navigation.goBack()
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		ExpectFunction(SetupResult.commands.goBack()).toBe(false)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("pressTab and the PageStack", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("restores a tab's pages when switched back to (NAV-009); Back then pops to its root", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Settings")
		local ActivePage = SetupResult.active(false).activePage
		SetupResult.commands.pressTab("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.commands.pressTab("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).activePage).toBe(ActivePage)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
	ItFunction("pops the active tab to its root when it is pressed again", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Settings")
		SetupResult.commands.pressTab("Home")
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("replace", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("swaps the top page with cause navigate; Back lands on the page below", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup({})
		SetupResult2.navigation.navigate("Settings")
		local PageStackResultEntry = SetupResult.state.pageStack(false)[2]
		ExpectFunction(SetupResult.commands.replace("GameDetails", { id = 1 })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "GameDetails" })
		ExpectFunction(PageStackResultEntry.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
	ItFunction("rejects a bare tab and reports it to onError", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(nil, t)
		ExpectFunction(SetupResult.commands.replace("Settings")).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(#t).toBe(1)
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink cost", function()
	-- upvalues: ItFunction (copy), setup (copy), CountNodesModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD open a link with at most lua-apps' 1 subscription", function()
		-- upvalues: setup (upval), CountNodesModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup({})
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(CountNodesModule(function()
			-- upvalues: SetupResult (copy)
			SetupResult.commands.openDeepLink({ route = "Chat" })
		end).effects).toBeLessThanOrEqual(1)
		SetupResult.destroy()
	end)
end)
DescribeFunction("openDeepLink", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("makes the least change to the running stack, cause navigate", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(t)
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Chat" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(t).toEqual({ "Home:initial", "Chat:navigate" })
		ExpectFunction(SetupResult.commands.openDeepLink({
			route = "Settings",
			routeParameters = { section = "privacy" }
		})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Settings" })
		ExpectFunction(SetupResult.active(false).activePage.routeParameters).toEqual({ section = "privacy" })
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("navigate")
		SetupResult.destroy()
	end)
	ItFunction("drops an open transient for a page link and for a Screen link", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.navigation.navigate("Share")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.navigation.navigate("Share")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Chat" })).toBe(true)
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.destroy()
	end)
	ItFunction("applies a link made before anything mounts to state", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup({})
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Settings" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.active(false).activePage.name).toBe("Settings")
		SetupResult.destroy()
	end)
	ItFunction("lands a link right after a push on the link's own stack", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Chat" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.active(false).activePage.name).toBe("Chat")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Moments" })).toBe(true)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Discover" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Discover" })
		SetupResult.destroy()
	end)
	ItFunction("opens the initial tab for a link without a route", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.commands.openDeepLink({})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
	ItFunction("enters a contextual Screen over the current tab; its Closure returns there (NAV-047, NAV-052)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Insights" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Insights" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.destroy()
	end)
	ItFunction("rejects a link to an unknown route and reports it to onError", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local t = {}
		local SetupResult = setup(nil, t)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Nowhere" })).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(#t).toBe(1)
		SetupResult.destroy()
	end)
end)
DescribeFunction("app interactive", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("fires once, from the deep-linked page that settles, not from Home settled underneath", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		
		local function _(): number
			-- upvalues: SetupResult2 (copy)
			local Count = 0
			
			for _, call in SetupResult2.calls do
				if call.method == "markInteractive" then
					Count += 1
				end
			end
			return Count
		end
		
		local Key = SetupResult.active(false).activePage.key
		SetupResult.commands.openDeepLink({ route = "Settings" })
		SetupResult.reportSettled(Key)
		local Count = 0
		
		for _, call in SetupResult2.calls do
			if call.method == "markInteractive" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		ExpectFunction(SetupResult.isInteractive(false)).toBe(false)
		SetupResult.reportSettled(SetupResult.active(false).activePage.key)
		local Count1 = 0
		
		for _, call1 in SetupResult2.calls do
			if call1.method == "markInteractive" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(SetupResult.isInteractive(false)).toBe(true)
		SetupResult.commands.goBack()
		SetupResult.reportSettled(SetupResult.active(false).activePage.key)
		local Count2 = 0
		
		for _, call2 in SetupResult2.calls do
			if call2.method == "markInteractive" then
				Count2 += 1
			end
		end
		ExpectFunction(Count2).toBe(1)
		ExpectFunction(SetupResult.isInteractive(false)).toBe(true)
		SetupResult.destroy()
	end)
end)
DescribeFunction("shell.tethered", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("closes when a page is pushed or popped, and does not reopen on return", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.tethered.open("menu")
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("closes when a transient is presented over the page", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.tethered.open("menu")
		SetupResult.commands.navigate("Share")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("closes when the transient it opened over is dismissed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Share")
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBe("menu")
		SetupResult.commands.dismiss()
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("closes on Screen Switching", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.tethered.open("menu")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("Back closes it before the page's back handler and the pop, and calls its onBackClose", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		local Count = 0
		SetupResult.state.setBackHandler(SetupResult.active(false).activePage.key, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return true
		end)
		local Count1 = 0
		SetupResult.tethered.open("menu", {
			onBackClose = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
			end
		})
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(Count).toBe(0)
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(Count).toBe(1)
		SetupResult.destroy()
	end)
	ItFunction("Back closes it before dismissing a sheet, then the next Back dismisses the sheet", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Menu")
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.active(false).transient.name).toBe("Menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.active(false).transient).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("Back closes it before a transient's back handler runs", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Share")
		local Count = 0
		SetupResult.state.setBackHandler(SetupResult.active(false).transient.key, function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return true
		end)
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(Count).toBe(0)
		SetupResult.destroy()
	end)
	ItFunction("Back at the bare initial tab with one open is consumed, so no exit dialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("Back over a non-dismissible Dialog closes the element, then the Dialog consumes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Gate")
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.active(false).transient.name).toBe("Gate")
		SetupResult.destroy()
	end)
end)
DescribeFunction("transient requests", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	local function dialog(OnDismiss, IsDismissible, IsAppWide)
		return {
			title = "t",
			body = "b",
			actions = {
				{
					text = "ok",
					onActivated = function() end
				}
			},
			onDismiss = OnDismiss,
			isDismissible = IsDismissible,
			isAppWide = IsAppWide
		}
	end
	
	local function appNames(p2)
		local List = {}
		
		for _, value in p2.appLayer(false) do
			table.insert(List, value.entry.name)
		end
		return List
	end
	
	local function contextNames(p3)
		local List = {}
		
		for _, value in p3.state.transients(false) do
			table.insert(List, value.name)
		end
		return List
	end
	
	ItFunction("consumes Back for a data-only Dialog and runs its onDismiss, leaving the close to its owner, in either layer", function()
		-- upvalues: setup (upval), dialog (copy), ExpectFunction (upval), appNames (copy), contextNames (copy), names (upval)
		for _, value in { true, false } do
			local SetupResult, SetupResult2 = setup()
			local List = {}
			SetupResult2.navigation.navigate("Settings")
			local ShowDialogResult: () -> () = SetupResult2.showDialog((dialog(function()
				-- upvalues: List (copy)
				table.insert(List, "dismiss")
			end, nil, value)))
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction(List).toEqual({ "dismiss" })
			ExpectFunction(if value then appNames(SetupResult) else contextNames(SetupResult)).toEqual({ "DataDialog" })
			ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
			ShowDialogResult()
			ExpectFunction((appNames(SetupResult))).toEqual({})
			ExpectFunction((contextNames(SetupResult))).toEqual({})
			SetupResult.destroy()
		end
	end)
	ItFunction("consumes Back for a gate without a callback and keeps it", function()
		-- upvalues: setup (upval), dialog (copy), ExpectFunction (upval), appNames (copy)
		local SetupResult, SetupResult2 = setup()
		local List = {}
		SetupResult2.showDialog((dialog(function()
			-- upvalues: List (copy)
			table.insert(List, "dismiss")
		end, false)))
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(List).toEqual({})
		ExpectFunction((appNames(SetupResult))).toEqual({ "DataDialog" })
		SetupResult.destroy()
	end)
	ItFunction("gives an app-wide route a route entry whose back handler runs first, then Back closes it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showDialog({
			route = "Ask",
			isAppWide = true,
			routeParameters = { id = 3 }
		})
		local AppLayerResultEntry = SetupResult.appLayer(false)[1]
		local Entry = AppLayerResultEntry.entry
		ExpectFunction(Entry.name).toBe("Ask")
		ExpectFunction(Entry.routeParameters).toEqual({ id = 3 })
		ExpectFunction(SetupResult2.navigation.isOnScreen("Ask")(false)).toBe(true)
		local Flag = true
		SetupResult.state.setBackHandler(Entry.key, function()
			-- upvalues: Flag (ref)
			return Flag
		end)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.appLayer(false)[1]).toBe(AppLayerResultEntry)
		Flag = false
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		ExpectFunction(Entry.scope.isDisposed()).toBe(true)
		SetupResult.destroy()
	end)
	ItFunction("closes an app gate route by its own goBack or dismiss, never by Back", function()
		-- upvalues: setup (upval), ExpectFunction (upval), appNames (copy), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.showDialog({ route = "Gate" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((appNames(SetupResult))).toEqual({ "Gate" })
		SetupResult2.navigation.goBack()
		ExpectFunction((appNames(SetupResult))).toEqual({})
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.showDialog({ route = "Gate" })
		local Entry = SetupResult.appLayer(false)[1].entry
		ExpectFunction(SetupResult.commands.dismiss("other")).toBe(false)
		ExpectFunction(SetupResult.commands.dismiss(Entry.key)).toBe(true)
		ExpectFunction((appNames(SetupResult))).toEqual({})
		SetupResult.destroy()
	end)
	ItFunction("discards page-owned requests on Screen Switching and keeps app-wide ones", function()
		-- upvalues: setup (upval), dialog (copy), ExpectFunction (upval), contextNames (copy), appNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showSheet("Menu")
		SetupResult2.showDialog((dialog(function() end)))
		ExpectFunction((contextNames(SetupResult))).toEqual({ "Menu", "DataDialog" })
		SetupResult2.showSheet("Share", nil, { isAppWide = true })
		SetupResult2.showDialog({ route = "Alert", isAppWide = true })
		SetupResult.commands.pressTab("Chat")
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction((contextNames(SetupResult))).toEqual({})
		ExpectFunction((appNames(SetupResult))).toEqual({ "Share", "Alert" })
		SetupResult.destroy()
	end)
	ItFunction("closes a page-owned request by its Disconnect, a stale one doing nothing", function()
		-- upvalues: setup (upval), ExpectFunction (upval), contextNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showSheet("Menu")()
		ExpectFunction((contextNames(SetupResult))).toEqual({})
		local Menu: () -> () = SetupResult2.showSheet("Menu")
		SetupResult2.showSheet("Share")
		Menu()
		ExpectFunction((contextNames(SetupResult))).toEqual({ "Share" })
		SetupResult.destroy()
	end)
	ItFunction("gives a deep link the user's close: an app modal closes, a gate stays", function()
		-- upvalues: setup (upval), dialog (copy), ExpectFunction (upval), appNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.showDialog((dialog(function() end, nil, true)))
		SetupResult.commands.openDeepLink({ route = "Chat" })
		ExpectFunction((appNames(SetupResult))).toEqual({})
		SetupResult2.showDialog((dialog(function() end, false)))
		SetupResult.commands.openDeepLink({ route = "Home" })
		ExpectFunction((appNames(SetupResult))).toEqual({ "DataDialog" })
		SetupResult.destroy()
	end)
	ItFunction("keeps an app gate across pressTab, navigate to another root and a clock-delayed navigate, consuming Back", function()
		-- upvalues: dialog (copy), setup (upval), appNames (copy), ExpectFunction (upval)
		for _, value in {
			route = function(p4)
				p4.showDialog({ route = "Gate" })
			end,
			modalProps = function(p4)
				-- upvalues: dialog (upval)
				p4.showDialog((dialog(function() end, false)))
			end
		} do
			local SetupResult, SetupResult2 = setup()
			value(SetupResult2)
			local AppNamesResult = appNames(SetupResult)
			ExpectFunction(#AppNamesResult).toBe(1)
			SetupResult.commands.pressTab("Chat")
			ExpectFunction((appNames(SetupResult))).toEqual(AppNamesResult)
			SetupResult2.navigation.navigate("Discover")
			ExpectFunction((appNames(SetupResult))).toEqual(AppNamesResult)
			SetupResult2.clock.delay(2, function()
				-- upvalues: SetupResult2 (copy)
				SetupResult2.navigation.navigate("Moments")
			end)
			SetupResult2.advance(1.9)
			ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Discover")
			SetupResult2.advance(0.2)
			ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Moments")
			ExpectFunction((appNames(SetupResult))).toEqual(AppNamesResult)
			ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
			ExpectFunction((appNames(SetupResult))).toEqual(AppNamesResult)
			SetupResult.destroy()
		end
	end)
	ItFunction("queues routed and page-owned context Dialogs while an app gate shows and presents them when it closes", function()
		-- upvalues: setup (upval), dialog (copy), ExpectFunction (upval), contextNames (copy)
		local SetupResult, SetupResult2 = setup()
		local ShowDialogResult: () -> () = SetupResult2.showDialog((dialog(function() end, false)))
		SetupResult2.navigation.navigate("Alert")
		local ShowDialogResult1: () -> () = SetupResult2.showDialog({ route = "Ask" })
		SetupResult2.showDialog({ route = "Invite" })
		ShowDialogResult1()
		ExpectFunction(#SetupResult.state.transients(false)).toBe(0)
		ShowDialogResult()
		ExpectFunction((contextNames(SetupResult))).toEqual({ "Alert" })
		SetupResult.commands.dismiss()
		ExpectFunction((contextNames(SetupResult))).toEqual({ "Invite" })
		SetupResult.destroy()
	end)
	ItFunction("runs Back through tethered, then the app Dialog, then the app Sheet, then the context", function()
		-- upvalues: setup (upval), ExpectFunction (upval), appNames (copy), contextNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Alert")
		SetupResult2.showSheet("Share", nil, { isAppWide = true })
		SetupResult2.showDialog({ route = "Ask", isAppWide = true })
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		ExpectFunction((appNames(SetupResult))).toEqual({ "Share", "Ask" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((appNames(SetupResult))).toEqual({ "Share" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((appNames(SetupResult))).toEqual({})
		ExpectFunction((contextNames(SetupResult))).toEqual({ "Alert" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((contextNames(SetupResult))).toEqual({})
		SetupResult.destroy()
	end)
	ItFunction("closes an app route by its own goBack or dismiss, leaving the PageStack", function()
		-- upvalues: setup (upval), ExpectFunction (upval), appNames (copy), names (upval), dialog (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		SetupResult2.showDialog({ route = "Invite", isAppWide = true })
		SetupResult2.navigation.goBack()
		ExpectFunction((appNames(SetupResult))).toEqual({})
		ExpectFunction((names(SetupResult))).toEqual({ "Home", "Settings" })
		SetupResult2.showDialog((dialog(function() end, nil, true)))
		SetupResult2.navigation.goBack()
		ExpectFunction((appNames(SetupResult))).toEqual({ "DataDialog" })
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		SetupResult.destroy()
	end)
	ItFunction("closes an open tethered element when an app entry shows", function()
		-- upvalues: setup (upval), ExpectFunction (upval), dialog (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult.tethered.open("menu")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBe("menu")
		SetupResult2.showDialog((dialog(function() end, nil, true)))
		ExpectFunction(SetupResult.tethered.openKey(false)).toBeNil()
		SetupResult.destroy()
	end)
	ItFunction("has no Backspace command and does not navigate to the built-in DataDialog", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult = setup(nil, t)
		ExpectFunction(SetupResult.commands.pressBackspace).toBeNil()
		ExpectFunction(SetupResult.commands.navigate("DataDialog")).toBe(false)
		ExpectFunction(#t).toBe(1)
		SetupResult.destroy()
	end)
end)
DescribeFunction("companion", function()
	-- upvalues: ItFunction (copy), setup (copy), GetFunction (copy), ExpectFunction (copy), names (copy)
	local function _(p4)
		local AppCompanionResult = p4.appCompanion(false)
		
		return if AppCompanionResult then AppCompanionResult.entry.name else nil
	end
	
	ItFunction("an app-wide companion survives Screen Switching", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		GetFunction(SetupResult2).showCompanion("Call", { id = 7 })
		local AppCompanionResult = SetupResult.appCompanion(false)
		ExpectFunction(AppCompanionResult.entry.name).toBe("Call")
		ExpectFunction(AppCompanionResult.entry.routeParameters).toEqual({ id = 7 })
		ExpectFunction(SetupResult2.navigation.isOnScreen("Call")(false)).toBe(true)
		
		for _, value in SetupResult.state.contexts(false) do
			ExpectFunction(table.find(value.transients, AppCompanionResult.entry)).toBeNil()
		end
		SetupResult.commands.pressTab("Chat")
		SetupResult2.navigation.navigate("Settings")
		SetupResult.commands.openDeepLink({ route = "Settings" })
		ExpectFunction(SetupResult.appCompanion(false)).toBe(AppCompanionResult)
		SetupResult.destroy()
		ExpectFunction(AppCompanionResult.entry.scope.isDisposed()).toBe(true)
	end)
	ItFunction("Back does not close it", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		GetFunction(SetupResult2).showCompanion("Call")
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		SetupResult2.showDialog({ route = "Alert", isAppWide = true })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.appLayer(false)).toEqual({})
		ExpectFunction(SetupResult.commands.goBack()).toBe(false)
		local AppCompanionResult = SetupResult.appCompanion(false)
		ExpectFunction(if AppCompanionResult then AppCompanionResult.entry.name else nil).toBe("Call")
		SetupResult.destroy()
	end)
	ItFunction("closes by its Disconnect or its own dismiss, and the next one shows", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local GetResult = GetFunction(SetupResult2)
		local Call: () -> () = GetResult.showCompanion("Call", { id = 1 })
		GetResult.showCompanion("Call", { id = 2 })
		local Entry = SetupResult.appCompanion(false).entry
		Call()
		ExpectFunction(Entry.scope.isDisposed()).toBe(true)
		local Entry1 = SetupResult.appCompanion(false).entry
		ExpectFunction(Entry1.routeParameters).toEqual({ id = 2 })
		ExpectFunction(SetupResult.commands.dismiss(Entry1.key)).toBe(true)
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		ExpectFunction(SetupResult2.navigation.isOnScreen("Call")(false)).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("a page-owned companion shows in its context, Back skips it, and the context exit ends it", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		local GetResult = GetFunction(SetupResult2)
		SetupResult2.navigation.navigate("Insights")
		GetResult.showCompanion("LocalCall", { id = 1 })
		local Companion = SetupResult.state.activeContext(false).companion
		ExpectFunction(Companion.name).toBe("LocalCall")
		ExpectFunction(Companion.routeParameters).toEqual({ id = 1 })
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(SetupResult2.navigation.isOnScreen("LocalCall")(false)).toBe(true)
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBe(Companion)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Home" })
		ExpectFunction(Companion.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBeNil()
		ExpectFunction(SetupResult2.navigation.isOnScreen("LocalCall")(false)).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("showing a companion over a context Sheet keeps the Sheet's tethered element open", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local GetResult = GetFunction(SetupResult2)
		SetupResult2.showSheet("Menu")
		SetupResult.tethered.open("menu")
		GetResult.showCompanion("LocalCall", { id = 1 })
		GetResult.showCompanion("Call")
		ExpectFunction(SetupResult.tethered.openKey(false)).toBe("menu")
		SetupResult.destroy()
	end)
	ItFunction("a tab re-tap drops the context's Sheet but keeps its page-owned companion", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		GetFunction(SetupResult2).showCompanion("LocalCall", { id = 1 })
		local Companion = SetupResult.state.activeContext(false).companion
		SetupResult2.showSheet("Menu")
		ExpectFunction(#SetupResult.state.transients(false)).toBe(1)
		SetupResult.commands.pressTab("Home")
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBe(Companion)
		ExpectFunction(Companion.scope.isDisposed()).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("one page-owned companion per context: kept while suspended, the next waits", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local GetResult = GetFunction(SetupResult2)
		local LocalCall: () -> () = GetResult.showCompanion("LocalCall", { id = 1 })
		GetResult.showCompanion("LocalCall", { id = 2 })
		local Companion = SetupResult.state.activeContext(false).companion
		ExpectFunction(Companion.routeParameters).toEqual({ id = 1 })
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBeNil()
		ExpectFunction(SetupResult2.navigation.isOnScreen("LocalCall")(false)).toBe(false)
		ExpectFunction(Companion.scope.isDisposed()).toBe(false)
		SetupResult.commands.pressTab("Home")
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBe(Companion)
		LocalCall()
		ExpectFunction(Companion.scope.isDisposed()).toBe(true)
		local Companion1 = SetupResult.state.activeContext(false).companion
		ExpectFunction(Companion1.routeParameters).toEqual({ id = 2 })
		ExpectFunction(SetupResult.commands.dismiss(Companion1.key)).toBe(true)
		ExpectFunction(Companion1.scope.isDisposed()).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).companion).toBeNil()
		LocalCall()
		SetupResult.destroy()
	end)
	ItFunction("is not navigable", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(nil, t)
		SetupResult2.navigation.navigate("Call")
		ExpectFunction(#t).toBe(1)
		ExpectFunction(SetupResult.appCompanion(false)).toBeNil()
		ExpectFunction(SetupResult.state.transients(false)).toEqual({})
		SetupResult.destroy()
	end)
end)
DescribeFunction("shell.isEntryActive", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), GetFunction (copy)
	local function activeNames(p4)
		local List = {}
		
		for _, value in {
			"Home", "GameDetails", "Settings", "Alert", "Menu", "Call"
		} do
			for _, value1 in p4.state.routeStack(false) do
				if value1.name == value and p4.isEntryActive(value1.key)(false) then
					table.insert(List, value)
				end
			end
		end
		for _, value2 in { "Alert", "Menu", "DataDialog" } do
			for _, value3 in p4.state.transients(false) do
				if value3.name == value2 and p4.isEntryActive(value3.key)(false) then
					table.insert(List, value2)
				end
			end
		end
		for _, value4 in p4.appLayer(false) do
			if p4.isEntryActive(value4.entry.key)(false) then
				table.insert(List, value4.entry.name)
			end
		end
		local AppCompanionResult = p4.appCompanion(false)
		
		if AppCompanionResult ~= nil and p4.isEntryActive(AppCompanionResult.entry.key)(false) then
			table.insert(List, AppCompanionResult.entry.name)
		end
		return List
	end
	
	ItFunction("keeps both split panes active, wherever input focus is", function()
		-- upvalues: setup (upval), ExpectFunction (upval), activeNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("GameDetails")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("GameDetails")
		ExpectFunction((activeNames(SetupResult))).toEqual({ "Home", "GameDetails" })
		SetupResult.destroy()
	end)
	ItFunction("a context Dialog or Sheet deactivates the panes under it, and closing reactivates them", function()
		-- upvalues: setup (upval), ExpectFunction (upval), activeNames (copy)
		for _, value in { "Alert", "Menu" } do
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("GameDetails")
			local ShowDialogResult: () -> () = if value == "Alert" then SetupResult2.showDialog({ route = "Alert" }) else SetupResult2.showSheet("Menu")
			ExpectFunction((activeNames(SetupResult))).toEqual({ value })
			ShowDialogResult()
			ExpectFunction((activeNames(SetupResult))).toEqual({ "Home", "GameDetails" })
			SetupResult.destroy()
		end
	end)
	ItFunction("an app-wide Dialog covers everything, and a companion covers nothing", function()
		-- upvalues: setup (upval), GetFunction (upval), ExpectFunction (upval), activeNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("GameDetails")
		local GetResult = GetFunction(SetupResult2)
		local ShowDialogResult: () -> () = SetupResult2.showDialog({ route = "Alert", isAppWide = true })
		ExpectFunction((activeNames(SetupResult))).toEqual({ "Alert" })
		ShowDialogResult()
		GetResult.showCompanion("Call", { id = 1 })
		ExpectFunction((activeNames(SetupResult))).toEqual({ "Home", "GameDetails", "Call" })
		SetupResult.destroy()
	end)
	ItFunction("a data Dialog shown through the host deactivates what it covers, in the page's layer or app-wide; closing reactivates", function()
		-- upvalues: setup (upval), ExpectFunction (upval), activeNames (copy)
		for _, IsAppWide in { false, true } do
			local SetupResult, SetupResult2 = setup()
			SetupResult2.navigation.navigate("GameDetails")
			local Title: () -> () = SetupResult2.showDialog({
				title = "Title",
				body = "Body",
				isLocalized = true,
				actions = {
					{
						text = "OK",
						onActivated = function() end
					}
				},
				onDismiss = function() end,
				isAppWide = IsAppWide
			})
			ExpectFunction((activeNames(SetupResult))).toEqual({ "DataDialog" })
			Title()
			ExpectFunction((activeNames(SetupResult))).toEqual({ "Home", "GameDetails" })
			SetupResult.destroy()
		end
	end)
	ItFunction("an entry that is off screen is inactive", function()
		-- upvalues: setup (upval), ExpectFunction (upval), activeNames (copy)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.navigation.navigate("Settings")
		ExpectFunction((activeNames(SetupResult))).toEqual({ "Settings" })
		SetupResult.destroy()
	end)
end)
DescribeFunction("transient requests across a host change", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), GetFunction (copy), CreateTestDisplayStoreModule (copy), CreateFakeHostModule (copy), CreateTransientRequestsModule (copy), RuntimeHostModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), GetFunction1 (copy)
	ItFunction("the new host's requests reach the store its shell renders, and building it keeps the old host's", function()
		-- upvalues: setup (upval), ExpectFunction (upval), GetFunction (upval), CreateTestDisplayStoreModule (upval), CreateFakeHostModule (upval), CreateTransientRequestsModule (upval), RuntimeHostModule (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), GetFunction1 (upval)
		local SetupResult, SetupResult2 = setup()
		local Requests = SetupResult.requests
		ExpectFunction(GetFunction(SetupResult2)).toBe(Requests)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule()
		local FakeHostModule = CreateFakeHostModule({
			createTransientRequests = CreateTransientRequestsModule,
			createDisplayStore = function()
				-- upvalues: TestDisplayStoreModule (copy)
				return TestDisplayStoreModule
			end
		})
		ExpectFunction(GetFunction(SetupResult2)).toBe(Requests)
		RuntimeHostModule.setRuntimeHost(FakeHostModule)
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = TestDisplayStoreModule
		})
		FakeHostModule.navigation = AppShellModule.navigation
		ExpectFunction(AppShellModule.requests).toBe(GetFunction(FakeHostModule))
		ExpectFunction(AppShellModule.requests).never.toBe(Requests)
		FakeHostModule.showSnackbar({ title = "Saved", isLocalized = true })
		local CurrentSnackbarResult = AppShellModule.requests.currentSnackbar(false)
		ExpectFunction(CurrentSnackbarResult and CurrentSnackbarResult.title).toBe("Saved")
		ExpectFunction(Requests.currentSnackbar(false)).toBe(nil)
		ExpectFunction(GetFunction(SetupResult2)).toBe(Requests)
		ExpectFunction(GetFunction1(SetupResult2)).toBe(SetupResult.navigationStructure)
		ExpectFunction(GetFunction1(FakeHostModule)).toBe(AppShellModule.navigationStructure)
		AppShellModule.destroy()
		SetupResult.destroy()
	end)
end)
DescribeFunction("navigation structure in the shell", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), List (ref), Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), names (copy), CreateTestDisplayStoreModule (copy)
	ItFunction("refuses a bar entry or a contextual route shown as a Sheet or Dialog, reporting it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local t = {}
		local SetupResult, SetupResult2 = setup(nil, t)
		SetupResult2.showSheet("Home")
		SetupResult2.showDialog({ route = "Insights" })
		SetupResult2.showSheet("Settings")
		ExpectFunction(#t).toBe(2)
		ExpectFunction(#SetupResult.state.transients(false) + #SetupResult.appLayer(false)).toBe(1)
		SetupResult.destroy()
	end)
	
	local function structureShell(NavigationStructureOverride)
		-- upvalues: List (upval), Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval)
		List = nil
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		
		if NavigationStructureOverride then
			CallbackResult.storageValues.NavigationStructureOverride = NavigationStructureOverride
		end
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat" },
			pages = {
				AppLayoutsModule.page("Profile", {
					parameters = { userId = { type = "number", isRequired = true } }
				}),
				AppLayoutsModule.page("Badges", { parameters = { filter = { type = "string" } } })
			}
		})
		
		return CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		}), CallbackResult, ShellTestStructureModuleResult
	end
	
	local function parentedShell()
		-- upvalues: List (upval), Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval)
		List = nil
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home", "Chat", "Discover" },
			pages = {
				AppLayoutsModule.page("Friends", { parent = "Chat" }),
				AppLayoutsModule.page("Profile", { parent = "Friends" }),
				AppLayoutsModule.page("Card", {
					parent = {
						parameter = "from",
						default = "Home",
						routes = { chat = "Chat" }
					}
				}),
				AppLayoutsModule.page("Pal", { parent = "Chat" }),
				AppLayoutsModule.page("Note", {
					parent = {
						parameter = "from",
						default = "Home",
						routes = { pal = "Pal" }
					}
				})
			}
		})
		
		return CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		}), CallbackResult
	end
	
	local function barOf(LabelKeys)
		local List = {}
		
		for _, labelKey in LabelKeys do
			table.insert(List, { icon = "House", route = labelKey, labelKey = labelKey })
		end
		return List
	end
	
	ItFunction("refuses an override that puts a parented page on the bar (rootParent) and still deep-links to it below its parent", function()
		-- upvalues: parentedShell (copy), ExpectFunction (upval), barOf (copy), names (upval)
		local ParentedShellResult, ParentedShellResult2 = parentedShell()
		ExpectFunction(ParentedShellResult.navigationStructure.offer({ version = 1, bar = barOf({ "Home", "Chat", "Friends" }) })).toBe(false)
		local TakeReportedErrorsResult = ParentedShellResult2.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("route Friends is a view or a bar entry, the root of its chain; remove \"route.parent\"")
		ExpectFunction(ParentedShellResult.commands.openDeepLink({ route = "Profile" })).toBe(true)
		ExpectFunction((names(ParentedShellResult))).toEqual({ "Chat", "Friends", "Profile" })
		ParentedShellResult.destroy()
	end)
	ItFunction("refuses an override that makes a page's parent contextual, so a deep link below it still opens", function()
		-- upvalues: parentedShell (copy), ExpectFunction (upval), names (upval)
		local ParentedShellResult, ParentedShellResult2 = parentedShell()
		ExpectFunction(ParentedShellResult.navigationStructure.offer({
			version = 1,
			routes = { Friends = { contextual = true } }
		})).toBe(false)
		ExpectFunction(#ParentedShellResult2.takeReportedErrors()).toBe(1)
		ExpectFunction(ParentedShellResult.navigationStructure.offer({ version = 1, routes = { Pal = { contextual = true } } })).toBe(false)
		ExpectFunction(#ParentedShellResult2.takeReportedErrors()).toBe(1)
		ExpectFunction(ParentedShellResult.commands.openDeepLink({ route = "Profile" })).toBe(true)
		ExpectFunction((names(ParentedShellResult))).toEqual({ "Chat", "Friends", "Profile" })
		ParentedShellResult.destroy()
	end)
	ItFunction("refuses an override that drops the root of any branch of a parameter-form parent", function()
		-- upvalues: parentedShell (copy), ExpectFunction (upval), barOf (copy)
		local ParentedShellResult, ParentedShellResult2 = parentedShell()
		ExpectFunction(ParentedShellResult.navigationStructure.offer({ version = 1, bar = barOf({ "Home", "Discover" }) })).toBe(false)
		local TakeReportedErrorsResult = ParentedShellResult2.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("Card (from=chat)")
		ParentedShellResult.destroy()
	end)
	ItFunction("refuses an override whose bar or subtabs is an object, or whose subtab has no labelKey", function()
		-- upvalues: parentedShell (copy), ExpectFunction (upval)
		local ParentedShellResult, ParentedShellResult2 = parentedShell()
		ExpectFunction(ParentedShellResult.navigationStructure.offer({
			version = 1,
			bar = {
				first = {
					id = "home",
					route = "Home",
					labelKey = "Home",
					icon = "House"
				}
			}
		})).toBe(false)
		ExpectFunction(ParentedShellResult.navigationStructure.offer({
			version = 1,
			containers = {
				Home = {
					initial = "Friends",
					subtabs = { first = { route = "Friends", labelKey = "F" } }
				}
			}
		})).toBe(false)
		ExpectFunction(ParentedShellResult.navigationStructure.offer({
			version = 1,
			containers = {
				Home = { initial = "Friends", subtabs = { { route = "Friends" } } }
			}
		})).toBe(false)
		ExpectFunction(ParentedShellResult.navigationStructure.offer({
			version = 1,
			containers = {
				Home = {
					initial = "Friends",
					subtabs = { { route = "Friends", labelKey = "" } }
				}
			}
		})).toBe(false)
		ExpectFunction(#ParentedShellResult2.takeReportedErrors()).toBe(4)
		ParentedShellResult.destroy()
	end)
	ItFunction("logs and clears a cached override it cannot read, and starts on the defaults", function()
		-- upvalues: structureShell (copy), ExpectFunction (upval)
		local NotJson, NotJson2, NotJson3 = structureShell("{not json")
		ExpectFunction(NotJson.navigationStructure.structure(false)).toBe(NotJson3.structure)
		ExpectFunction(#NotJson2.takeReportedErrors()).toBe(1)
		ExpectFunction(NotJson2.storageValues.NavigationStructureOverride or "").toBe("")
		NotJson.destroy()
	end)
	ItFunction("refuses an override whose bar entry requires parameters, given or not (a tab press opens it with none)", function()
		-- upvalues: structureShell (copy), ExpectFunction (upval)
		local StructureShellResult, StructureShellResult2 = structureShell()
		
		for _, Parameters in { {}, { userId = 7 } } do
			ExpectFunction(StructureShellResult.navigationStructure.offer({
				version = 1,
				bar = {
					{
						id = "home",
						route = "Home",
						labelKey = "Home",
						icon = "House"
					},
					{
						id = "profile",
						route = "Profile",
						labelKey = "Profile",
						icon = "Person",
						parameters = Parameters
					}
				}
			})).toBe(false)
		end
		ExpectFunction(#StructureShellResult2.takeReportedErrors()).toBe(2)
		StructureShellResult.destroy()
	end)
	ItFunction("opens a bar entry with its entry's parameters, by tab press and as the initial route", function()
		-- upvalues: structureShell (copy), ExpectFunction (upval), CreateAppShellModule (upval), CreateTestDisplayStoreModule (upval)
		local StructureShellResult, StructureShellResult2, StructureShellResult3 = structureShell()
		ExpectFunction(StructureShellResult.navigationStructure.offer({
			version = 1,
			initial = "Badges",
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
				}
			}
		})).toBe(true)
		ExpectFunction(StructureShellResult.navigationStructure.applyAtSignIn()).toBe(true)
		StructureShellResult.commands.pressTab("Badges")
		ExpectFunction(StructureShellResult.active(false).activePage.name).toBe("Badges")
		ExpectFunction(StructureShellResult.active(false).activePage.routeParameters).toEqual({ filter = "new" })
		StructureShellResult.destroy()
		local AppShellModule = CreateAppShellModule({
			registry = StructureShellResult3.registry,
			navigationStructure = StructureShellResult3.structure,
			display = CreateTestDisplayStoreModule()
		})
		ExpectFunction(AppShellModule.active(false).activePage.name).toBe("Badges")
		ExpectFunction(AppShellModule.active(false).activePage.routeParameters).toEqual({ filter = "new" })
		ExpectFunction(StructureShellResult2.takeReportedErrors()).toEqual({})
		AppShellModule.destroy()
	end)
end)
DescribeFunction("layoutFeatures.splitPane", function()
	-- upvalues: List (ref), Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function noContentShell()
		-- upvalues: List (upval), Callback (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval)
		List = nil
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 720) })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } }
		})
		
		return CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
	end
	
	ItFunction("is off with the mode in force collapsed while nothing splits, whatever the requested mode", function()
		-- upvalues: noContentShell (copy), ExpectFunction (upval)
		local NoContentShellResult = noContentShell()
		ExpectFunction(NoContentShellResult.basePanes(false).mode).toBe("single")
		ExpectFunction(NoContentShellResult.layoutMode.requestedSupportPaneMode(false)).toBe("normal")
		ExpectFunction({
			isOn = NoContentShellResult.layoutFeatures.splitPane.isOn(false),
			mode = NoContentShellResult.layoutFeatures.splitPane.supportPaneMode(false)
		}).toEqual({ isOn = false, mode = "collapsed" })
		NoContentShellResult.destroy()
	end)
end)