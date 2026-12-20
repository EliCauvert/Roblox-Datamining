local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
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
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateBumperNavigationModule = require(script.Parent.createBumperNavigation)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)

local function setup(Initial, IsSubtabVisible)
	-- upvalues: List (ref), Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy)
	local t = {}
	List = t
	local CallbackResult, CallbackResult2 = Callback(nil)
	local List1 = {}
	
	local function hooked()
		-- upvalues: List1 (copy)
		return {
			onActivated = function(p1)
				-- upvalues: List1 (upval)
				table.insert(List1, `+{p1.entry.name}:{p1.cause}`)
			end,
			onDeactivated = function(p1)
				-- upvalues: List1 (upval)
				table.insert(List1, `-{p1.entry.name}:{p1.cause}`)
			end
		}
	end
	
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Feed", "Chat", "Avatar" },
		containers = {
			Feed = {
				initial = "Home",
				views = { "Home", "Games", "Campaign" }
			}
		},
		initial = Initial,
		pages = {
			AppLayoutsModule.page("Feed", (hooked())),
			AppLayoutsModule.page("Chat", (hooked())),
			AppLayoutsModule.page("Avatar", (hooked())),
			AppLayoutsModule.page("Home", (hooked())),
			AppLayoutsModule.page("Games", (hooked())),
			AppLayoutsModule.page("Campaign", (hooked())),
			AppLayoutsModule.page("Details", (hooked())),
			AppLayoutsModule.page("GamesList", { parent = "Games" }),
			AppLayoutsModule.page("DetailsChild", { parent = "Details" })
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		isSubtabVisible = IsSubtabVisible
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	return AppShellModule, CallbackResult, List1, t
end

local function names(Shell)
	local List = {}
	
	for _, value in Shell.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local function _(p1)
	local ActiveContextResult = p1.state.activeContext(false)
	local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
	
	return if SubtabState then SubtabState.visited else {}
end

local _ = function(p1)
	local List = {}
	local ActiveContextResult = p1.state.activeContext(false)
	local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
	local Visited = if SubtabState then SubtabState.visited else {}
	for _, value in Visited do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("visibleSubtabs", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("lists the container's subtabs the app policy shows, in declared order; every view without a policy", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(nil, function(p2): boolean
			return p2 ~= "Games"
		end)
		
		local function _(p2)
			-- upvalues: SetupResult (copy)
			local List = {}
			
			for _, value in SetupResult.visibleSubtabs(p2) do
				table.insert(List, value.route)
			end
			return List
		end
		
		local List = {}
		
		for _, value in SetupResult.visibleSubtabs("Feed") do
			table.insert(List, value.route)
		end
		ExpectFunction(List).toEqual({ "Home", "Campaign" })
		local List1 = {}
		
		for _, value1 in SetupResult.visibleSubtabs("Avatar") do
			table.insert(List1, value1.route)
		end
		ExpectFunction(List1).toEqual({})
		ExpectFunction(#setup().visibleSubtabs("Feed")).toBe(3)
	end)
end)
DescribeFunction("view switching", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("shows the initial view on the first visit; the view is the ActivePage and the container stays the Screen", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		local ActiveResult = SetupResult.active(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(ActiveResult.screen and ActiveResult.screen.name).toBe("Feed")
		ExpectFunction(ActiveResult.subtab and ActiveResult.subtab.name).toBe("Home")
		ExpectFunction(ActiveResult.activePage.name).toBe("Home")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(SetupResult2.navigation.isOnScreen("Home")(false)).toBe(true)
		ExpectFunction(SetupResult2.navigation.isOnScreen("Games")(false)).toBe(false)
		SetupResult.destroy()
	end)
	ItFunction("switches in place: no PageStack entry, no Back entry, hooks with the cause", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local Chat, Chat2 = setup("Chat")
		Chat.commands.navigate("Games")
		ExpectFunction((names(Chat))).toEqual({ "Feed" })
		ExpectFunction(Chat.active(false).activePage.name).toBe("Games")
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Games")
		ExpectFunction(Chat2.navigation.isOnScreen("Home")(false)).toBe(false)
		ExpectFunction(Chat2.navigation.isOnScreen("Games")(false)).toBe(true)
		ExpectFunction(Chat.state.lastCause(false)).toBe("navigate")
		Chat.destroy()
	end)
	ItFunction("fires onDeactivated(old) then onActivated(new) for the subtabs", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, _, SetupResult3 = setup()
		table.clear(SetupResult3)
		SetupResult.commands.navigate("Games")
		ExpectFunction(SetupResult3).toEqual({ "-Home:navigate", "+Games:navigate" })
		SetupResult.commands.navigate("Campaign")
		ExpectFunction(SetupResult3).toEqual({
			"-Home:navigate",
			"+Games:navigate",
			"-Games:navigate",
			"+Campaign:navigate"
		})
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		SetupResult.destroy()
	end)
	ItFunction("does nothing for the view already shown with nothing above it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		table.clear(SetupResult3)
		local Subtab = SetupResult.active(false).subtab
		ExpectFunction(SetupResult.commands.navigate("Home")).toBe(false)
		ExpectFunction(SetupResult3).toEqual({})
		ExpectFunction(SetupResult.active(false).subtab).toBe(Subtab)
		SetupResult.destroy()
	end)
	ItFunction("merges routeParameters into the view entry, keeping its key and scope", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Games")
		local Subtab = SetupResult.active(false).subtab
		SetupResult.commands.navigate("Games", { pageTimer = 1 })
		local Subtab1 = SetupResult.active(false).subtab
		ExpectFunction(Subtab1.key).toBe(Subtab.key)
		ExpectFunction(Subtab1.scope).toBe(Subtab.scope)
		ExpectFunction(Subtab1.routeParameters).toEqual({ pageTimer = 1 })
		SetupResult.destroy()
	end)
	ItFunction("switches the container in from another tab, with the view set", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Chat")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.commands.navigate("Games")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult.active(false).subtab and SetupResult.active(false).subtab.name).toBe("Games")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("pops the pages above the container root, then switches", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Details")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Details" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Details")
		SetupResult.commands.navigate("Games")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("keeps a visited view and its scope until the context is disposed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Games")
		SetupResult.commands.navigate("Home")
		local List = {}
		local ActiveContextResult = SetupResult.state.activeContext(false)
		local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
		local Visited = if SubtabState then SubtabState.visited else {}
		for _, value in Visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Home", "Games" })
		local ActiveContextResult1 = SetupResult.state.activeContext(false)
		local SubtabState1 = ActiveContextResult1.subtabStates[ActiveContextResult1.pageStack[1].key]
		local VisitedEntry = (if SubtabState1 then SubtabState1.visited else {})[2]
		ExpectFunction(VisitedEntry.scope.isDisposed()).toBe(false)
		SetupResult.commands.navigate("Games")
		local ActiveContextResult2 = SetupResult.state.activeContext(false)
		local SubtabState2 = ActiveContextResult2.subtabStates[ActiveContextResult2.pageStack[1].key]
		ExpectFunction((if SubtabState2 then SubtabState2.visited else {})[2]).toBe(VisitedEntry)
		local ActiveContextResult3 = SetupResult.state.activeContext(false)
		local SubtabState3 = ActiveContextResult3.subtabStates[ActiveContextResult3.pageStack[1].key]
		ExpectFunction((if SubtabState3 then SubtabState3.visited else {})[1].scope.isDisposed()).toBe(false)
		SetupResult.commands.navigate("Chat")
		ExpectFunction(VisitedEntry.scope.isDisposed()).toBe(false)
		SetupResult.commands.resetTo("Chat")
		ExpectFunction(VisitedEntry.scope.isDisposed()).toBe(true)
		SetupResult.destroy()
	end)
	ItFunction("keeps the view across Screen Switching away and back (resetOnBlur false)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Games")
		SetupResult.commands.navigate("Chat")
		SetupResult.commands.navigate("Feed")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("keeps the pages above the container root across Screen Switching away and back (NAV-009)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Games")
		SetupResult.commands.navigate("Details")
		local ActivePage = SetupResult.active(false).activePage
		SetupResult.commands.navigate("Chat")
		SetupResult.commands.navigate("Feed")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Details" })
		ExpectFunction(SetupResult.active(false).activePage).toBe(ActivePage)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Details")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("shows a view navigated to from another tab, popping the pages kept above its container root", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Chat")
		SetupResult.commands.navigate("Games")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("rejects replace to a view", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		ExpectFunction(SetupResult.commands.replace("Games")).toBe(false)
		ExpectFunction(#SetupResult4).toBe(1)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		SetupResult.destroy()
	end)
end)
DescribeFunction("Back", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("does not consume Back on a non-initial view of the initial container", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Games")
		ExpectFunction(SetupResult.commands.goBack()).toBe(false)
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(false)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("does not consume Back on a view of a non-initial container tab: no hop to the initial tab (NAV-051)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local Chat, Chat2 = setup("Chat")
		Chat.commands.navigate("Games")
		ExpectFunction((names(Chat))).toEqual({ "Feed" })
		ExpectFunction(Chat.commands.goBack()).toBe(false)
		ExpectFunction(Chat.commands.handleBackButton()).toBe(false)
		ExpectFunction((names(Chat))).toEqual({ "Feed" })
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Games")
		Chat.destroy()
	end)
	ItFunction("pops a page above the view first, leaving the view shown", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Games")
		SetupResult.commands.navigate("Details")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
end)
DescribeFunction("pressTab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("lands on the first shown view when the policy hides the initial one", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Chat, Chat2 = setup("Chat", function(p3): boolean
			return p3 ~= "Home"
		end)
		Chat.commands.pressTab("Feed")
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Games")
		Chat.destroy()
	end)
	ItFunction("re-taps the initial view when nothing is above it, with no navigation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		local Causes = {}
		SetupResult.state.setRetapTarget(SetupResult.active(false).subtab.key, {
			scrollToTop = function(): boolean
				return false
			end,
			refresh = function(p3)
				-- upvalues: Causes (copy)
				table.insert(Causes, p3.cause)
			end
		})
		table.clear(SetupResult3)
		SetupResult.commands.pressTab("Feed")
		ExpectFunction(Causes).toEqual({ "tab-retap" })
		ExpectFunction(SetupResult3).toEqual({})
		SetupResult.destroy()
	end)
	ItFunction("navigates to the initial view from a non-initial view, cause tab-press", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.commands.navigate("Games")
		table.clear(SetupResult3)
		SetupResult.commands.pressTab("Feed")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(SetupResult3).toEqual({ "-Games:tab-press", "+Home:tab-press" })
		SetupResult.destroy()
	end)
	ItFunction("restores the container's view and pages from another tab (NAV-009), cause tab-press", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Campaign")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Chat")
		SetupResult.commands.pressTab("Feed")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Details" })
		ExpectFunction(SetupResult.active(false).subtab.name).toBe("Campaign")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Details")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		SetupResult.destroy()
	end)
	ItFunction("resets to the initial view and the root when pressed on the active container tab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Campaign")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.pressTab("Feed")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		SetupResult.destroy()
	end)
	ItFunction("pops pages above the initial view instead of re-tapping", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local Count = 0
		SetupResult.state.setRetapTarget(SetupResult.active(false).subtab.key, {
			refresh = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		})
		SetupResult.commands.navigate("Details")
		SetupResult.commands.pressTab("Feed")
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(Count).toBe(0)
		SetupResult.destroy()
	end)
end)
DescribeFunction("pressSubtab", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("switches to another view with cause tab-press", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		table.clear(SetupResult3)
		SetupResult.commands.pressSubtab("Games")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		ExpectFunction(SetupResult3).toEqual({ "-Home:tab-press", "+Games:tab-press" })
		ExpectFunction(SetupResult.state.lastCause(false)).toBe("tab-press")
		SetupResult.destroy()
	end)
	
	for _, value in {
		{
			name = "scrolls a scrolled view to top",
			isScrolled = true,
			scrolls = 1,
			refreshes = {}
		},
		{
			name = "refreshes a view at the top",
			isScrolled = false,
			scrolls = 1,
			refreshes = { "tab-retap" }
		}
	} do
		ItFunction(`re-taps the active view: {value.name}, with no hooks`, function()
			-- upvalues: setup (upval), value (copy), ExpectFunction (upval)
			local SetupResult, SetupResult2, SetupResult3 = setup()
			local Count = 0
			local Causes = {}
			SetupResult.state.setRetapTarget(SetupResult.active(false).subtab.key, {
				scrollToTop = function()
					-- upvalues: Count (ref), value (upval)
					Count += 1
					
					return value.isScrolled
				end,
				refresh = function(p3)
					-- upvalues: Causes (copy)
					table.insert(Causes, p3.cause)
				end
			})
			table.clear(SetupResult3)
			SetupResult.commands.pressSubtab("Home")
			ExpectFunction(Count).toBe(value.scrolls)
			ExpectFunction(Causes).toEqual(value.refreshes)
			ExpectFunction(SetupResult3).toEqual({})
			ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
			SetupResult.destroy()
		end)
	end
	ItFunction("reports a route that is not a view of the active Screen", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local Chat, Chat2, _, Chat4 = setup("Chat")
		Chat.commands.pressSubtab("Games")
		ExpectFunction(#Chat4).toBe(1)
		ExpectFunction((names(Chat))).toEqual({ "Chat" })
		Chat.commands.pressSubtab("Details")
		ExpectFunction(#Chat4).toBe(2)
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Chat")
		Chat.destroy()
	end)
end)
DescribeFunction("deep links", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("opens the container on the view (GamesPageDeepLinkPattern -> { Games })", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local Chat, Chat2 = setup("Chat")
		ExpectFunction(Chat.commands.openDeepLink({ route = "Games" })).toBe(true)
		ExpectFunction((names(Chat))).toEqual({ "Feed" })
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Games")
		local List = {}
		local ActiveContextResult = Chat.state.activeContext(false)
		local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
		local Visited = if SubtabState then SubtabState.visited else {}
		for _, value in Visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Games" })
		Chat.destroy()
	end)
	ItFunction("cold: builds the view and the page above it from the tree, the initial view staying mounted", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "GamesList" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "GamesList" })
		local List = {}
		local ActiveContextResult = SetupResult.state.activeContext(false)
		local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
		local Visited = if SubtabState then SubtabState.visited else {}
		for _, value in Visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Home", "Games" })
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		SetupResult.destroy()
	end)
	ItFunction("puts the base beneath a declared chain rooted at a page with no parent", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "DetailsChild" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Details", "DetailsChild" })
		SetupResult.commands.goBack()
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		SetupResult.destroy()
	end)
	ItFunction("opens a page with no parent over the current tab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.pressSubtab("Campaign")
		SetupResult.commands.pressTab("Chat")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Details" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Details" })
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Chat")
		SetupResult.destroy()
	end)
end)
DescribeFunction("a deep link under a page with no parent, the initial view hidden by the app policy", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("puts the first shown view of the initial container beneath it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Feed, Feed2 = setup("Feed", function(p3): boolean
			return p3 ~= "Home"
		end)
		ExpectFunction(Feed.commands.openDeepLink({ route = "Details" })).toBe(true)
		Feed.commands.goBack()
		ExpectFunction(Feed2.navigation.currentRoute(false)).toBe("Games")
		Feed.destroy()
	end)
end)
DescribeFunction("a subtab the app policy hides", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), names (copy)
	ItFunction("is a page: navigate pushes it over the container, which stays the Screen on its view; Back pops it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup(nil, function(p3): boolean
			return p3 ~= "Games"
		end)
		ExpectFunction(SetupResult.navigationStructure.lookup(false).viewContainers.Games).toBeNil()
		ExpectFunction(SetupResult.commands.navigate("Games")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games" })
		local ActiveResult = SetupResult.active(false)
		ExpectFunction(ActiveResult.screen and ActiveResult.screen.name).toBe("Feed")
		ExpectFunction(ActiveResult.subtab and ActiveResult.subtab.name).toBe("Home")
		ExpectFunction(ActiveResult.activePage.name).toBe("Games")
		local List = {}
		local ActiveContextResult = SetupResult.state.activeContext(false)
		local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
		local Visited = if SubtabState then SubtabState.visited else {}
		for _, value in Visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Home" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		SetupResult.destroy()
	end)
	ItFunction("opens by a deep link as a page, and a child page builds under it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(nil, function(p3): boolean
			return p3 ~= "Games"
		end)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Games" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games" })
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "GamesList" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games", "GamesList" })
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games" })
		SetupResult.destroy()
	end)
	ItFunction("cold deep link to a child page: Back lands on the hidden subtab, then on Home", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup(nil, function(p3): boolean
			return p3 ~= "Games"
		end)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "GamesList" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games", "GamesList" })
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed", "Games" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Feed" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Home")
		SetupResult.destroy()
	end)
	ItFunction("is reported, not opened, when a call names it as the container's starting subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Chat, Chat2, _, Chat4 = setup("Chat", function(p3): boolean
			return p3 ~= "Games"
		end)
		ExpectFunction(Chat.commands.navigate("Feed", { subtab = "Games" })).toBe(true)
		ExpectFunction(Chat2.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(#Chat4).toBe(1)
		Chat.destroy()
	end)
end)
DescribeFunction("bumpers and nav items", function()
	-- upvalues: ItFunction (copy), setup (copy), CreateVisibleTabsModule (copy), CreateBumperNavigationModule (copy), SignalsModule (copy), ExpectFunction (copy), names (copy)
	ItFunction("treat the container as the tab while a view is shown", function()
		-- upvalues: setup (upval), CreateVisibleTabsModule (upval), CreateBumperNavigationModule (upval), SignalsModule (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		local BumperNavigationModule = CreateBumperNavigationModule({
			shell = SetupResult,
			visibleTabs = CreateVisibleTabsModule(SetupResult.navigationStructure.structure, function(): boolean
				return true
			end),
			navBarVisible = SignalsModule.createSignal(true),
			navBarIsRail = SignalsModule.createSignal(true),
			inputMode = SignalsModule.createSignal("Focus"),
			textBoxFocused = SignalsModule.createSignal(false),
			usesSpatialLayout = SignalsModule.createSignal(false)
		})
		SetupResult.commands.navigate("Games")
		ExpectFunction(SetupResult.active(false).screen.name).toBe("Feed")
		ExpectFunction(BumperNavigationModule.target("next")).toBe("Chat")
		ExpectFunction(BumperNavigationModule.target("previous")).toBe("Avatar")
		ExpectFunction(BumperNavigationModule.press("next")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		SetupResult.destroy()
	end)
end)