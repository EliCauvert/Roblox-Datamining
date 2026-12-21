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
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local HeaderKeyOfModule = require(script.Parent.headerKeyOf)
local ValidateNavigationStructureModule = require(script.Parent.Generated.validateNavigationStructure)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreatePageRouteModule = require(Parent.Host.createPageRoute)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List1 = {}
AfterEachFunction(function()
	-- upvalues: List1 (copy), List (ref)
	for i = #List1, 1, -1 do
		List1[i]()
	end
	table.clear(List1)
	List = nil
end)

local function setup(IsSubtabVisible, ShouldOpenPagesInWindows)
	-- upvalues: List (ref), Callback (copy), v1 (ref), CreateFakeInputStoreModule (copy), AppLayoutsModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List1 (copy)
	local t = {}
	List = t
	local CallbackResult, CallbackResult2 = Callback(nil)
	v1 = CreateFakeInputStoreModule()
	local t1 = {}
	local List2 = {}
	local t2 = {}
	
	local function _(Key)
		-- upvalues: t1 (copy)
		t1[Key] = (t1[Key] or 0) + 1
	end
	
	local _ = function(p1, p2)
		-- upvalues: AppLayoutsModule (upval), t1 (copy)
		return AppLayoutsModule.page(p1, p2, nil, function(_, _)
			-- upvalues: p1 (copy), t1 (upval)
			t1[p1] = (t1[p1] or 0) + 1
		end, function(p3, p4)
			-- upvalues: p1 (copy), t1 (upval)
			local OnReenteredFunction = p4.onReentered
			
			if OnReenteredFunction ~= nil then
				p3.scope.onDispose(OnReenteredFunction(function(_)
					-- upvalues: p1 (upval), t1 (upval)
					t1[p1] = (t1[p1] or 0) + 1
				end))
			end
			return {}
		end)
	end
	
	local function hooked()
		-- upvalues: List2 (copy)
		return {
			onActivated = function(p1)
				-- upvalues: List2 (upval)
				table.insert(List2, `+{p1.entry.name}:{p1.cause}`)
			end,
			onDeactivated = function(p1)
				-- upvalues: List2 (upval)
				table.insert(List2, `-{p1.entry.name}:{p1.cause}`)
			end
		}
	end
	
	local Hub = AppLayoutsModule.page("Hub", { parent = "Chat" }, nil, nil, function(p1, p2)
		-- upvalues: t2 (copy)
		t2[p1.key] = p2.subtabs
		
		return {}
	end)
	local v2 = "Add"
	local v3 = "Add"
	local Add = AppLayoutsModule.page("Add", hooked(), nil, function(_, _)
		-- upvalues: v2 (copy), t1 (copy)
		t1[v2] = (t1[v2] or 0) + 1
	end, function(p1, p2)
		-- upvalues: v3 (copy), t1 (copy)
		local OnReenteredFunction = p2.onReentered
		
		if OnReenteredFunction ~= nil then
			p1.scope.onDispose(OnReenteredFunction(function(_)
				-- upvalues: v3 (upval), t1 (upval)
				t1[v3] = (t1[v3] or 0) + 1
			end))
		end
		return {}
	end)
	local v4 = "My"
	local v5 = "My"
	local My = AppLayoutsModule.page("My", hooked(), nil, function(_, _)
		-- upvalues: v4 (copy), t1 (copy)
		t1[v4] = (t1[v4] or 0) + 1
	end, function(p1, p2)
		-- upvalues: v5 (copy), t1 (copy)
		local OnReenteredFunction = p2.onReentered
		
		if OnReenteredFunction ~= nil then
			p1.scope.onDispose(OnReenteredFunction(function(_)
				-- upvalues: v5 (upval), t1 (upval)
				t1[v5] = (t1[v5] or 0) + 1
			end))
		end
		return {}
	end)
	local v6 = "Activity"
	local v7 = "Activity"
	local Activity = AppLayoutsModule.page("Activity", hooked(), nil, function(_, _)
		-- upvalues: v6 (copy), t1 (copy)
		t1[v6] = (t1[v6] or 0) + 1
	end, function(p1, p2)
		-- upvalues: v7 (copy), t1 (copy)
		local OnReenteredFunction = p2.onReentered
		
		if OnReenteredFunction ~= nil then
			p1.scope.onDispose(OnReenteredFunction(function(_)
				-- upvalues: v7 (upval), t1 (upval)
				t1[v7] = (t1[v7] or 0) + 1
			end))
		end
		return {}
	end)
	local v8 = "Home"
	local v9 = "Home"
	local Home = AppLayoutsModule.page("Home", nil, nil, function(_, _)
		-- upvalues: v8 (copy), t1 (copy)
		t1[v8] = (t1[v8] or 0) + 1
	end, function(p1, p2)
		-- upvalues: v9 (copy), t1 (copy)
		local OnReenteredFunction = p2.onReentered
		
		if OnReenteredFunction ~= nil then
			p1.scope.onDispose(OnReenteredFunction(function(_)
				-- upvalues: v9 (upval), t1 (upval)
				t1[v9] = (t1[v9] or 0) + 1
			end))
		end
		return {}
	end)
	local v10 = "Games"
	local v11 = "Games"
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Chat", "Feed" },
		containers = {
			Hub = { initial = "Add", views = { "Add", "My", "Activity" } },
			Social = { initial = "Mutuals", views = { "Mutuals", "Friends" } },
			Feed = { initial = "Home", views = { "Home", "Games" } },
			Pocket = { initial = "Mine", views = { "Mine", "Theirs" } }
		},
		pages = {
			Hub,
			Add,
			My,
			Activity,
			Home,
			AppLayoutsModule.page("Games", nil, nil, function(_, _)
				-- upvalues: v10 (copy), t1 (copy)
				t1[v10] = (t1[v10] or 0) + 1
			end, function(p1, p2)
				-- upvalues: v11 (copy), t1 (copy)
				local OnReenteredFunction = p2.onReentered
				
				if OnReenteredFunction ~= nil then
					p1.scope.onDispose(OnReenteredFunction(function(_)
						-- upvalues: v11 (upval), t1 (upval)
						t1[v11] = (t1[v11] or 0) + 1
					end))
				end
				return {}
			end),
			AppLayoutsModule.page("Details"),
			AppLayoutsModule.page("Social", {
				parent = "Chat",
				parameters = { profileId = { type = "string", isRequired = true } }
			}),
			AppLayoutsModule.page("Mutuals"),
			AppLayoutsModule.page("Friends"),
			AppLayoutsModule.page("UnderMutuals", { parent = "Mutuals" }),
			AppLayoutsModule.page("Friend", { parent = "My" }),
			AppLayoutsModule.page("Pocket", {
				parent = "My",
				parameters = { pocketId = { type = "string", isRequired = true } }
			}),
			AppLayoutsModule.page("Mine"),
			AppLayoutsModule.page("Theirs")
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		isSubtabVisible = IsSubtabVisible,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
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
	table.insert(List1, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return AppShellModule, CallbackResult, t1, List2, t, t2
end

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

local function stateOf(p2, Name)
	local ActiveContextResult = p2.state.activeContext(false)
	local PageStackEntry = nil
	
	for i = #ActiveContextResult.pageStack, 1, -1 do
		PageStackEntry = ActiveContextResult.pageStack[i]
		
		if PageStackEntry.name == Name then
			return PageStackEntry, ActiveContextResult.subtabStates[PageStackEntry.key]
		end
	end
	error(`no {Name} entry`)
end

local function rowOf(p3, p4)
	-- upvalues: stateOf (copy)
	local List = {}
	local v2 = p4[stateOf(p3, "Hub").key]
	assert(v2, "the Hub entry has its subtabs")
	
	for _, value in v2.visible() do
		table.insert(List, value.route)
	end
	return List
end

local function _(p5)
	local List = {}
	
	for _, value in p5.visited do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("a pushed container", function()
	-- upvalues: ItFunction (copy), setup (copy), stateOf (copy), ExpectFunction (copy), names (copy), HeaderKeyOfModule (copy), rowOf (copy), CreatePageRouteModule (copy), ValidateNavigationStructureModule (copy)
	ItFunction("starts on its initial subtab: one PageStack entry, the subtab the ActivePage", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval), names (upval), HeaderKeyOfModule (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Hub")
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(Hub2.selected.name).toBe("Add")
		local List = {}
		
		for _, value in Hub2.visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Add" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Add")
		ExpectFunction(HeaderKeyOfModule(SetupResult.state.contexts(false), Hub2.selected.key)).toBe(Hub.key)
	end)
	ItFunction("starts on the subtab the call names, the subtab parameter consumed by the call", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { subtab = "My", source = "carousel" })
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("My")
		ExpectFunction(Hub.routeParameters).toEqual({ source = "carousel" })
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ source = "carousel" })
		SetupResult.commands.navigate("My")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Activity")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Details", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Activity")
	end)
	ItFunction("reports an unknown starting subtab and starts on its initial one", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval)
		local SetupResult, _, _, _, SetupResult5 = setup()
		SetupResult.commands.navigate("Hub", { subtab = "Nope" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Add")
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("Nope")
	end)
	ItFunction("switches in place on a subtab press: no PageStack entry, no Back entry, no fetch", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval), names (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup()
		SetupResult.commands.navigate("Hub")
		local PageStackResult = SetupResult.state.pageStack(false)
		ExpectFunction(SetupResult3).toEqual({ Add = 1 })
		table.clear(SetupResult4)
		SetupResult.commands.pressSubtab("My")
		SetupResult.commands.pressSubtab("Add")
		ExpectFunction(SetupResult.state.pageStack(false)).toBe(PageStackResult)
		ExpectFunction(SetupResult4).toEqual({
			"-Add:tab-press",
			"+My:tab-press",
			"-My:tab-press",
			"+Add:tab-press"
		})
		ExpectFunction(SetupResult3).toEqual({ Add = 1 })
		local List = {}
		
		for _, value in select(2, stateOf(SetupResult, "Hub")).visited do
			table.insert(List, value.name)
		end
		ExpectFunction(List).toEqual({ "Add", "My" })
		SetupResult.commands.navigate("Activity")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Activity")
		local Visited = select(2, stateOf(SetupResult, "Hub")).visited
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Chat")
		
		for _, value1 in Visited do
			ExpectFunction(value1.scope.isDisposed()).toBe(true)
		end
	end)
	ItFunction("runs no fetch and no re-entry when a navigate switches to a visited subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult.commands.navigate("Hub")
		SetupResult.commands.navigate("My")
		ExpectFunction(SetupResult3).toEqual({ Add = 1, My = 1 })
		SetupResult.commands.navigate("Add")
		SetupResult.commands.navigate("My")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		ExpectFunction(SetupResult3).toEqual({ Add = 1, My = 1 })
	end)
	ItFunction("shows the subtabs its `subtabs` parameter lists, in that order, within the app policy's", function()
		-- upvalues: setup (upval), ExpectFunction (upval), rowOf (upval), stateOf (upval)
		local SetupResult, _, _, _, SetupResult5, SetupResult6 = setup(function(p6): boolean
			return p6 ~= "Activity"
		end)
		SetupResult.commands.navigate("Hub")
		ExpectFunction((rowOf(SetupResult, SetupResult6))).toEqual({ "Add", "My" })
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Hub", { subtabs = "My,Nope,Activity,Add", source = "profile" })
		ExpectFunction((rowOf(SetupResult, SetupResult6))).toEqual({ "My", "Add" })
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("Nope")
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("Add")
		ExpectFunction(Hub.routeParameters).toEqual({ subtabs = "My,Nope,Activity,Add", source = "profile" })
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ source = "profile" })
	end)
	ItFunction("starts a hidden or unlisted starting subtab on its initial one if shown, else the first shown", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval), names (upval)
		local SetupResult, _, _, _, SetupResult5 = setup(function(p6): boolean
			return p6 ~= "Activity"
		end)
		SetupResult.commands.navigate("Hub", { subtabs = "Activity,My", subtab = "Add" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Hub", { subtabs = "My,Add", subtab = "Activity" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Add")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Activity")
		ExpectFunction((names(SetupResult))).toEqual({
			"Chat", "Hub", "Details", "Hub", "Details", "Activity"
		})
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Add")
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("subtab Activity is not one of its views")
	end)
	
	for _, value in { false, true } do
		ItFunction(`holds a subtab-route token's payload on the subtab's own entry, not the container's ({if value then "window" else "pushed"})`, function()
			-- upvalues: setup (upval), value (copy), CreatePageRouteModule (upval), stateOf (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, value)
			local My = CreatePageRouteModule("My")
			SetupResult.navigation.navigateRoute(My, nil, "payload")
			local Hub, Hub2 = stateOf(SetupResult, "Hub")
			ExpectFunction(Hub2.selected.name).toBe("My")
			ExpectFunction(My.payloadOf(Hub2.selected.key)).toBe("payload")
			ExpectFunction(My.payloadOf(Hub.key)).toBeNil()
			SetupResult.navigation.goBack()
			ExpectFunction(My.payloadOf(Hub2.selected.key)).toBeNil()
		end)
	end
	ItFunction("holds a subtab-route token's payload when a switch in place makes the subtab's entry, not for a visited one", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval), CreatePageRouteModule (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub")
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("Add")
		local My = CreatePageRouteModule("My")
		SetupResult.navigation.navigateRoute(My, nil, "first")
		local _, Hub2_1 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2_1.selected.name).toBe("My")
		ExpectFunction(My.payloadOf(Hub2_1.selected.key)).toBe("first")
		ExpectFunction(My.payloadOf(Hub.key)).toBeNil()
		local Add = CreatePageRouteModule("Add")
		SetupResult.navigation.navigateRoute(Add, nil, "second")
		local _, Hub2_2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2_2.selected.name).toBe("Add")
		ExpectFunction(Add.payloadOf(Hub2_2.selected.key)).toBeNil()
	end)
	ItFunction("drops a subtab-route token's payload when the named subtab is not one the entry shows", function()
		-- upvalues: setup (upval), CreatePageRouteModule (upval), stateOf (upval), ExpectFunction (upval)
		local SetupResult, _, _, _, SetupResult5 = setup()
		SetupResult.commands.navigate("Hub", { subtabs = "My" })
		local Add = CreatePageRouteModule("Add")
		SetupResult.navigation.navigateRoute(Add, nil, "payload")
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("My")
		ExpectFunction(Add.payloadOf(Hub.key)).toBeNil()
		ExpectFunction(Add.payloadOf(Hub2.selected.key)).toBeNil()
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("Add is not a subtab it shows")
	end)
	
	for _, value1 in { false, true } do
		ItFunction(`holds a container-route token's payload on the container's entry when the call names a starting subtab ({if value1 then "window" else "pushed"})`, function()
			-- upvalues: setup (upval), value1 (copy), CreatePageRouteModule (upval), stateOf (upval), ExpectFunction (upval)
			local SetupResult = setup(nil, value1)
			local Hub = CreatePageRouteModule("Hub")
			SetupResult.navigation.navigateRoute(Hub, { subtab = "Add" }, "payload")
			local Hub1, Hub2 = stateOf(SetupResult, "Hub")
			ExpectFunction(Hub2.selected.name).toBe("Add")
			ExpectFunction(Hub.payloadOf(Hub1.key)).toBe("payload")
			ExpectFunction(Hub.payloadOf(Hub2.selected.key)).toBeNil()
		end)
	end
	ItFunction("opens every subtab it first visits, by press or by navigate, with its parameters under the call's", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { userId = 5 })
		SetupResult.commands.pressSubtab("My")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 5 })
		SetupResult.commands.navigate("Activity", { userId = 5 })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 5 })
	end)
	ItFunction("refuses a subtab-route call that would open its container without the container's required parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, SetupResult2, _, _, SetupResult5 = setup()
		ExpectFunction(SetupResult.commands.navigate("Mutuals")).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("profileId")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Mutuals" })).toBe(false)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "UnderMutuals" })).toBe(false)
		SetupResult2.navigation.resetTo("Mutuals")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction(SetupResult.commands.navigate("Mutuals", { profileId = "p" })).toBe(true)
		ExpectFunction(SetupResult.commands.navigate("Friends")).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Social" })
		ExpectFunction(select(2, stateOf(SetupResult, "Social")).selected.routeParameters).toEqual({ profileId = "p" })
	end)
	ItFunction("takes a subject-less link to a subtab of the open container, which keeps its subject", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.navigate("Mutuals", { profileId = "p" })).toBe(true)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Friends" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Social" })
		ExpectFunction(select(2, stateOf(SetupResult, "Social")).selected.name).toBe("Friends")
	end)
	ItFunction("takes a subject-less link to a subtab of the open container from another tab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.navigate("Mutuals", { profileId = "p" })).toBe(true)
		SetupResult.commands.pressTab("Feed")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Friends" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Social" })
		ExpectFunction(select(2, stateOf(SetupResult, "Social")).selected.name).toBe("Friends")
	end)
	ItFunction("refuses a subject-less link whose kept Hub switches subtab, popping the container above it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.commands.navigate("Hub")).toBe(true)
		ExpectFunction(SetupResult.commands.navigate("Mine", { pocketId = "p" })).toBe(true)
		local NamesResult = names(SetupResult)
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Theirs" })).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual(NamesResult)
	end)
	ItFunction("refuses a subtab-route call that would open its container in a window without its required parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, _, _, _, SetupResult5 = setup(nil, true)
		ExpectFunction(SetupResult.commands.navigate("Mutuals")).toBe(false)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction((tostring(SetupResult5[1]))).toContain("profileId")
		ExpectFunction(SetupResult.commands.navigate("Mutuals", { profileId = "p" })).toBe(true)
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		ExpectFunction(stateOf(SetupResult, "Social").routeParameters).toEqual({ profileId = "p" })
	end)
	ItFunction("checks a pushed subtab past the first page of a reset against its container's parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, _, _, _, SetupResult5 = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Mutuals" })).toBe(false)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat" })
		ExpectFunction((tostring(SetupResult5[1]))).toContain("its container Social")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Mutuals", routeParameters = { profileId = "p" } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Social" })
		ExpectFunction(select(2, stateOf(SetupResult, "Social")).selected.routeParameters).toEqual({ profileId = "p" })
	end)
	ItFunction("switches the open entry in place for a container-route call with the same parameters and a subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "My,Add" })
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "My,Add", subtab = "My" })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
	end)
	ItFunction("pushes a new entry for a container-route call naming only a subtab over an entry with parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "Add" })
		SetupResult.commands.navigate("Hub", { subtab = "My" })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Hub" })
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub.routeParameters).toEqual({})
		ExpectFunction(Hub2.selected.name).toBe("My")
	end)
	ItFunction("pushes a new entry when a container-route call gives another subtabs list for the same subject", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "My,Add" })
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "Activity,My", subtab = "Activity" })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Hub" })
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub.routeParameters).toEqual({ userId = 5, subtabs = "Activity,My" })
		ExpectFunction(Hub2.selected.name).toBe("Activity")
		SetupResult.commands.navigate("My", { userId = 5, subtabs = "My" })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
	end)
	ItFunction("takes a subtab-route call that gives only a subtabs list as naming no subject: the open entry switches", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub", { userId = 5, subtabs = "Add,My" })
		SetupResult.commands.navigate("My", { subtabs = "Add,My" })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		local _, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("My")
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ userId = 5 })
	end)
	ItFunction("pushes a new entry when a subtab route names another subject, and switches in place for the same one", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("My", { userId = 5 })
		SetupResult.commands.navigate("My", { userId = 6 })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Hub" })
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub.routeParameters).toEqual({ userId = 6 })
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ userId = 6 })
		SetupResult.commands.navigate("Add")
		SetupResult.commands.navigate("Activity", { userId = 6 })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Activity")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 6 })
	end)
	ItFunction("parses its `subtabs` list once: names trimmed, empty ones skipped, unknown and repeated ones reported", function()
		-- upvalues: setup (upval), ExpectFunction (upval), rowOf (upval)
		local SetupResult, _, _, _, SetupResult5, SetupResult6 = setup()
		SetupResult.commands.navigate("Hub", { subtabs = "My , Nope,, Add,My" })
		ExpectFunction((rowOf(SetupResult, SetupResult6))).toEqual({ "My", "Add" })
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("Nope is no subtab of it")
		ExpectFunction((tostring(SetupResult5[1]))).toContain("My is listed twice")
	end)
	ItFunction("never selects a subtab its row does not draw: a navigate to one on the open entry falls back as a start does", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, _, _, _, SetupResult5 = setup(function(p6): boolean
			return p6 ~= "Activity"
		end)
		SetupResult.commands.navigate("Hub", { subtabs = "My,Add", subtab = "My" })
		SetupResult.commands.navigate("Activity")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Activity" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Hub", { subtabs = "Activity,My" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		ExpectFunction(SetupResult.commands.navigate("Add")).toBe(false)
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		ExpectFunction(#SetupResult5).toBe(1)
		ExpectFunction((tostring(SetupResult5[1]))).toContain("Add is not a subtab it shows")
	end)
	ItFunction("re-enters the shown subtab a navigate gives new parameters, as navigate re-enters any open entry it merges parameters into", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult.commands.navigate("Feed")
		ExpectFunction(SetupResult3).toEqual({ Home = 1 })
		SetupResult.commands.navigate("Home", { sort = "new" })
		ExpectFunction(SetupResult3).toEqual({ Home = 2 })
		ExpectFunction(SetupResult.state.activeContext(false).subtabStates[SetupResult.state.pageStack(false)[1].key].selected.routeParameters).toEqual({ sort = "new" })
	end)
	ItFunction("switches the entry whose row is pressed, not the topmost entry of that container", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval)
		local SetupResult, _, _, _, _, SetupResult6 = setup()
		SetupResult.commands.navigate("Hub")
		local Hub = stateOf(SetupResult, "Hub")
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Hub")
		local SetupResultEntry = SetupResult6[Hub.key]
		assert(SetupResultEntry, "the lower Hub entry has its subtabs")
		SetupResultEntry.pressSubtab("My")
		ExpectFunction(SetupResult.state.activeContext(false).subtabStates[Hub.key].selected.name).toBe("My")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Add")
	end)
	ItFunction("is active through the shell while its selected subtab is, not while a page covers it", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Hub")
		local IsEntryActive = SetupResult.isEntryActive(stateOf(SetupResult, "Hub").key)
		ExpectFunction(IsEntryActive(false)).toBe(true)
		SetupResult.commands.navigate("Details")
		ExpectFunction(IsEntryActive(false)).toBe(false)
	end)
	ItFunction("pushes a hidden subtab route as its own page, with the call's parameters and no container entry", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup(function(p6): boolean
			return p6 ~= "Activity"
		end)
		SetupResult.commands.navigate("Activity", { userId = 5 })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Activity" })
		ExpectFunction(SetupResult.state.activeContext(false).pageStack[2].routeParameters).toEqual({ userId = 5 })
	end)
	ItFunction("opens in a window by a subtab route, the window's container entry taking the call's parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), stateOf (upval)
		local SetupResult = setup(nil, true)
		SetupResult.commands.navigate("My", { userId = 5 })
		ExpectFunction(SetupResult.state.activeContext(false).isWindow).toBe(true)
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub.routeParameters).toEqual({ userId = 5 })
		ExpectFunction(Hub2.selected.name).toBe("My")
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ userId = 5 })
		SetupResult.commands.pressSubtab("Add")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 5 })
	end)
	ItFunction("pushes a hidden subtab route over an open container entry, which keeps its subtab and fetches nothing again", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, _, SetupResult3 = setup(function(p6): boolean
			return p6 ~= "Activity"
		end)
		SetupResult.commands.navigate("Hub", { userId = 5 })
		SetupResult.commands.navigate("Activity", { userId = 5 })
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Activity" })
		local _, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub2.selected.name).toBe("Add")
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ userId = 5 })
		ExpectFunction(SetupResult3).toEqual({ Add = 1, Activity = 1 })
	end)
	ItFunction("takes the call's parameters when a subtab route opens it, so every subtab shows the same subject", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("My", { userId = 5 })
		local Hub, Hub2 = stateOf(SetupResult, "Hub")
		ExpectFunction(Hub.routeParameters).toEqual({ userId = 5 })
		ExpectFunction(Hub2.selected.routeParameters).toEqual({ userId = 5 })
		SetupResult.commands.pressSubtab("Add")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 5 })
	end)
	ItFunction("takes a deep link's or a reset's parameters when its subtab route opens it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "My", routeParameters = { userId = 5 } })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(stateOf(SetupResult, "Hub").routeParameters).toEqual({ userId = 5 })
		SetupResult.commands.pressSubtab("Add")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 5 })
		SetupResult2.navigation.resetTo("My", { userId = 6 })
		ExpectFunction((names(SetupResult))).toEqual({ "Hub" })
		ExpectFunction(stateOf(SetupResult, "Hub").routeParameters).toEqual({ userId = 6 })
		SetupResult.commands.pressSubtab("Activity")
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.routeParameters).toEqual({ userId = 6 })
	end)
	ItFunction("keeps separate subtab state for the same page pushed twice", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("My")
		local Selected = select(2, stateOf(SetupResult, "Hub"))
		SetupResult.commands.navigate("Details")
		SetupResult.commands.navigate("Hub")
		SetupResult.commands.pressSubtab("Activity")
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Details", "Hub" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("Activity")
		SetupResult.commands.goBack()
		SetupResult.commands.goBack()
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected).toBe(Selected.selected)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("My")
	end)
	ItFunction("opens a deep link to a subtab route on that subtab, under the container's parent chain", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Feed")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "My" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("My")
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Chat")
	end)
	ItFunction("switches the pushed container on top in place for a link to its other subtab; a page above pops first", function()
		-- upvalues: setup (upval), stateOf (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("My")
		local Hub = stateOf(SetupResult, "Hub")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Activity" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction((stateOf(SetupResult, "Hub"))).toBe(Hub)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Activity")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
		SetupResult.commands.navigate("Details")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Add" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction((stateOf(SetupResult, "Hub"))).toBe(Hub)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Add")
		ExpectFunction(SetupResult.state.lastMotion()).toEqual({ kind = "lateral" })
	end)
	ItFunction("keeps a subtab the kept container's row does not draw from being selected by a link", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Hub", { subtabs = "My,Add" })
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Activity" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).never.toBe("Activity")
	end)
	ItFunction("roots no tree: a page under its subtab records the root its container's chain ends at", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local Index = setup().navigationStructure.index
		ExpectFunction(Index.parentRoots.Friend).toBe("Chat")
		ExpectFunction(Index.parentRoots.Hub).toBe("Chat")
		
		for _, parentRoot in Index.parentRoots do
			ExpectFunction(parentRoot).never.toBe("My")
		end
	end)
	ItFunction("opens a deep link to a page under its subtab as its container's chain, the container on that subtab, then the page", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval), stateOf (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Feed")
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Friend" })).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "Chat", "Hub", "Friend" })
		ExpectFunction(select(2, stateOf(SetupResult, "Hub")).selected.name).toBe("My")
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Friend")
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("My")
	end)
	ItFunction("lets the validator refuse an override that drops a subtab from its container or puts the container on the bar", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ValidateNavigationStructureModule (upval)
		local NavigationStructure = setup().navigationStructure
		local StructureResult = NavigationStructure.structure(false)
		ExpectFunction(ValidateNavigationStructureModule.validate(StructureResult, NavigationStructure.index).ok).toBe(true)
		local Hub = StructureResult.containers.Hub
		local Subtabs = {}
		
		for _, subtab in Hub.subtabs do
			if subtab.route ~= "My" then
				table.insert(Subtabs, subtab)
			end
		end
		local Copy = table.clone(StructureResult.containers)
		Copy.Hub = { subtabs = Subtabs, initial = Hub.initial }
		local Copy1 = table.clone(StructureResult)
		Copy1.containers = Copy
		local ValidateResult = ValidateNavigationStructureModule.validate(Copy1, NavigationStructure.index)
		ExpectFunction(ValidateResult.ok).toBe(false)
		ExpectFunction(table.concat(ValidateResult.problems, "\n")).toContain("My is no longer a subtab of Hub")
		local Copy2 = table.clone(StructureResult.bar)
		table.insert(Copy2, {
			id = "hub",
			route = "Hub",
			labelKey = "Hub",
			icon = "House"
		})
		local Copy21 = table.clone(StructureResult)
		Copy21.bar = Copy2
		local ValidateResult1 = ValidateNavigationStructureModule.validate(Copy21, NavigationStructure.index)
		ExpectFunction(ValidateResult1.ok).toBe(false)
		ExpectFunction(table.concat(ValidateResult1.problems, "\n")).toContain("no longer a subtab of Hub")
	end)
	ItFunction("shares one frozen empty subtab table across stacks with no container", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ActiveContextResult = SetupResult.state.activeContext(false)
		SetupResult.commands.navigate("Details")
		ExpectFunction(SetupResult.state.activeContext(false).subtabStates).toBe(ActiveContextResult.subtabStates)
		ExpectFunction(ActiveContextResult.subtabStates).toEqual({})
		ExpectFunction(table.isfrozen(ActiveContextResult.subtabStates)).toBe(true)
	end)
end)
DescribeFunction("a bar entry's container", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("opens a deep link to it with the subtab parameter on that subtab, the parameter consumed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		ExpectFunction(SetupResult.commands.openDeepLink({ route = "Feed", routeParameters = { subtab = "Games" } })).toBe(true)
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		ExpectFunction(SetupResult.state.pageStack(false)[1].routeParameters).toEqual({})
	end)
	ItFunction("keeps the list of subtabs an open entry shows: a later call's `subtabs` is not merged", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("Feed")
		SetupResult.commands.navigate("Feed", { subtab = "Games", subtabs = "Games" })
		local PageStackResultEntry = SetupResult.state.pageStack(false)[1]
		ExpectFunction(PageStackResultEntry.routeParameters).toEqual({})
		local List = {}
		
		for _, value in SetupResult.state.shownSubtabs(PageStackResultEntry) do
			table.insert(List, value.route)
		end
		ExpectFunction(List).toEqual({ "Home", "Games" })
	end)
	ItFunction("drops an unknown subtab parameter, reported, and reports a press on a route that is no subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, _, SetupResult5 = setup()
		SetupResult.commands.navigate("Feed", { subtab = "Nope" })
		ExpectFunction(SetupResult.state.pageStack(false)[1].routeParameters).toEqual({})
		ExpectFunction(#SetupResult5).toBe(1)
		SetupResult.commands.pressSubtab("Details")
		ExpectFunction(#SetupResult5).toBe(2)
		ExpectFunction((tostring(SetupResult5[2]))).toContain("Details is not a subtab")
	end)
	ItFunction("keeps the call's other parameters on the container it creates when navigated with a subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Feed", { subtab = "Games", subtabs = "Games" })
		ExpectFunction(SetupResult2.navigation.currentRoute(false)).toBe("Games")
		local PageStackResultEntry = SetupResult.state.pageStack(false)[1]
		ExpectFunction(PageStackResultEntry.routeParameters).toEqual({ subtabs = "Games" })
		local List = {}
		
		for _, value in SetupResult.state.shownSubtabs(PageStackResultEntry) do
			table.insert(List, value.route)
		end
		ExpectFunction(List).toEqual({ "Games" })
	end)
	ItFunction("runs no fetch and no re-entry when a press or a navigate switches to a visited subtab", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult.commands.navigate("Feed")
		ExpectFunction(SetupResult3).toEqual({ Home = 1 })
		SetupResult.commands.pressSubtab("Games")
		SetupResult.commands.pressSubtab("Home")
		SetupResult.commands.navigate("Games")
		SetupResult.commands.navigate("Home")
		ExpectFunction(SetupResult.state.activeContext(false).pageStack[1].name).toBe("Feed")
		ExpectFunction(SetupResult3).toEqual({ Home = 1 })
	end)
end)

local function setupSupport()
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), AppLayoutsModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), List1 (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local t = {}
	local v3 = "Panel"
	local v4 = "PanelA"
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		defaultSupport = "Avatar",
		bar = { "Home" },
		support = { "PanelA", "PanelB" },
		roles = { Home = { region = "content" } },
		containers = {
			Panel = { initial = "PanelA", views = { "PanelA", "PanelB" } }
		},
		pages = {
			AppLayoutsModule.page("Panel", nil, nil, nil, function(_, p6)
				-- upvalues: t (copy), v3 (copy)
				local WidthFunction = p6.width
				
				if WidthFunction ~= nil then
					t[v3] = function()
						-- upvalues: WidthFunction (copy)
						return WidthFunction(false)
					end
				end
				return {}
			end),
			AppLayoutsModule.page("PanelA", nil, nil, nil, function(_, p6)
				-- upvalues: t (copy), v4 (copy)
				local WidthFunction = p6.width
				
				if WidthFunction ~= nil then
					t[v4] = function()
						-- upvalues: WidthFunction (copy)
						return WidthFunction(false)
					end
				end
				return {}
			end),
			(function(p6)
				-- upvalues: AppLayoutsModule (upval), t (copy)
				return AppLayoutsModule.page(p6, nil, nil, nil, function(_, p7)
					-- upvalues: t (upval), p6 (copy)
					local WidthFunction = p7.width
					
					if WidthFunction ~= nil then
						t[p6] = function()
							-- upvalues: WidthFunction (copy)
							return WidthFunction(false)
						end
					end
					return {}
				end)
			end)("PanelB")
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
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
	table.insert(List1, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	
	return AppShellModule, t
end

DescribeFunction("a pushed container in the SupportRegion", function()
	-- upvalues: ItFunction (copy), setupSupport (copy), ExpectFunction (copy), names (copy)
	ItFunction("closes with the SupportRegion and goes with Back there, its subtab showing in the support pane", function()
		-- upvalues: setupSupport (upval), ExpectFunction (upval), names (upval)
		local SetupSupportResult = setupSupport()
		SetupSupportResult.commands.navigate("Panel")
		ExpectFunction((names(SetupSupportResult))).toEqual({ "Home", "Panel" })
		ExpectFunction(SetupSupportResult.commands.goBack({ region = "support" })).toBe(true)
		ExpectFunction((names(SetupSupportResult))).toEqual({ "Home" })
		SetupSupportResult.commands.navigate("Panel")
		ExpectFunction(SetupSupportResult.commands.close({ region = "support" })).toBe(true)
		ExpectFunction((names(SetupSupportResult))).toEqual({ "Home" })
	end)
	ItFunction("lays out at the support pane's width, its selected subtab's", function()
		-- upvalues: setupSupport (upval), ExpectFunction (upval)
		local SetupSupportResult, SetupSupportResult2 = setupSupport()
		SetupSupportResult.commands.navigate("Panel")
		ExpectFunction(SetupSupportResult2.PanelA()).toBeGreaterThan(0)
		ExpectFunction(SetupSupportResult2.Panel()).toBe(SetupSupportResult2.PanelA())
	end)
end)