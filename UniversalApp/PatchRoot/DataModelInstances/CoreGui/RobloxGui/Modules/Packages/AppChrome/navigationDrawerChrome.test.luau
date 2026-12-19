local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function setup(p1, Viewport, p2)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateTransientRequestsModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), CreateChromeLayoutStoreModule (copy), List (copy)
	local ShellTestStructureModuleResult = if p2 then ShellTestStructureModule({
		bar = { { route = "Feed", labelKey = "Nav.Home" } },
		containers = { Feed = { initial = "Home", views = { "Home", "Games" } } },
		pages = {
			AppLayoutsModule.page("Details", {
				header = { titleKey = "Details.Title", leadingAction = "back" }
			})
		},
		pageOptions = {
			Feed = {
				header = {
					titleKey = "Home.Title",
					leadingAction = "navigationDrawer"
				}
			},
			Home = { header = { titleKey = "Home.Title" } },
			Games = {
				header = { titleKey = "Games.Title", leadingAction = "back" }
			}
		},
		transients = if p1 then {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		} else {}
	}) else ShellTestStructureModule({
		bar = { { route = "Home", labelKey = "Nav.Home" } },
		pageOptions = {
			Home = {
				header = {
					titleKey = "Home.Title",
					leadingAction = "navigationDrawer"
				},
				chrome = { shouldScrollAway = true }
			}
		},
		transients = if p1 then {
			AppLayoutsModule.transient("Drawer", { isAppWide = true, drawer = {} })
		} else {}
	})
	local CallbackResult, CallbackResult2 = Callback({ viewport = Viewport }, { createTransientRequests = CreateTransientRequestsModule })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		isSubtabVisible = if p2 then function(p3): boolean
			return p3 ~= "Games"
		end else nil
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModule(),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = CreateChromeLayoutStoreModule(),
		chromeLayoutOf = function()
			-- upvalues: CreateChromeLayoutStoreModule (upval)
			return CreateChromeLayoutStoreModule()
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		policy = {
			isScrollAwayEnabled = function(): boolean
				return true
			end
		},
		definition = {
			hasNavBar = true,
			contributions = {
				navigationLeading = {
					getShown = function(_)
						-- upvalues: p1 (copy)
						return p1
					end
				}
			}
		}
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	
	return AppShellModule, AppChromeModule, CallbackResult2
end

local _Vector2 = Vector2.new(390, 844)
local _Vector2_1 = Vector2.new(1280, 720)
DescribeFunction("NavigationDrawer chrome", function()
	-- upvalues: ItFunction (copy), setup (copy), _Vector2 (copy), ExpectFunction (copy), _Vector2_1 (copy)
	ItFunction("the header trigger shows only with a drawer route and a bottom bar; the rail item only on the rail", function()
		-- upvalues: setup (upval), _Vector2 (upval), ExpectFunction (upval), _Vector2_1 (upval)
		local _, SetupResult2, SetupResult3 = setup(true, _Vector2)
		ExpectFunction(SetupResult2.navPlacement(false)).toBe("bottom")
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("navigationDrawer")
		ExpectFunction(SetupResult2.navigationContributions(false).hasLeading).toBe(false)
		SetupResult3.setViewportSize(_Vector2_1)
		ExpectFunction(SetupResult2.navPlacement(false)).toBe("rail")
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("none")
		ExpectFunction(SetupResult2.navigationContributions(false).hasLeading).toBe(true)
		local _, SetupResult2_1 = setup(false, _Vector2)
		ExpectFunction(SetupResult2_1.headerBarOf(SetupResult2_1.activeHeaderKey(false))(false).leadingAction).toBe("none")
	end)
	ItFunction("scroll-away is off while open", function()
		-- upvalues: setup (upval), _Vector2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(true, _Vector2)
		ExpectFunction(SetupResult2.scrollAway(false)).toBe(true)
		SetupResult.requests.showDrawer("Home")
		ExpectFunction(SetupResult2.scrollAway(false)).toBe(false)
		SetupResult.requests.closeDrawer()
		ExpectFunction(SetupResult2.scrollAway(false)).toBe(true)
	end)
	ItFunction("a policy-hidden subtab pushed over its container takes the container's leading action, not Back", function()
		-- upvalues: setup (upval), _Vector2 (upval), ExpectFunction (upval), _Vector2_1 (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(true, _Vector2, true)
		
		local function _()
			-- upvalues: SetupResult2 (copy)
			return SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction
		end
		
		ExpectFunction(SetupResult.commands.navigate("Games")).toBe(true)
		ExpectFunction(SetupResult.navigationStructure.lookup(false).viewContainers.Games).toBeNil()
		ExpectFunction(SetupResult.active(false).activePage.name).toBe("Games")
		ExpectFunction(#SetupResult.state.pageStack(false)).toBe(2)
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("navigationDrawer")
		SetupResult3.setViewportSize(_Vector2_1)
		ExpectFunction(SetupResult2.navPlacement(false)).toBe("rail")
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("none")
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
	end)
	ItFunction("a page that is no subtab of the container below keeps Back", function()
		-- upvalues: setup (upval), _Vector2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(true, _Vector2, true)
		ExpectFunction(SetupResult.commands.navigate("Details")).toBe(true)
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
	ItFunction("a page pushed over the hidden subtab keeps Back (the page below is no container)", function()
		-- upvalues: setup (upval), _Vector2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(true, _Vector2, true)
		ExpectFunction(SetupResult.commands.navigate("Games")).toBe(true)
		ExpectFunction(SetupResult.commands.navigate("Details")).toBe(true)
		ExpectFunction(SetupResult2.headerBarOf(SetupResult2.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
end)