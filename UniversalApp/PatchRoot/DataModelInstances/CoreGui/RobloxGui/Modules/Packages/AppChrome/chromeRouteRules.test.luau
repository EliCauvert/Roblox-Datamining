local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup(p1)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), CreateChromeLayoutStoreModule (copy), List (copy)
	local Header = { leadingAction = "back" }
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Home", labelKey = "Nav.Home" } },
		pageOptions = { Home = { header = { titleKey = "Home" } } },
		pages = {
			AppLayoutsModule.page("SubMenu", {
				header = Header,
				chrome = { shouldAlwaysShowBackButton = true }
			}),
			AppLayoutsModule.page("Wrapper", { header = Header, chrome = { isNativeWrapper = true } }),
			AppLayoutsModule.page("Details", { header = Header }),
			AppLayoutsModule.page("Inner", { header = Header, chrome = { isInnerBack = true } }),
			AppLayoutsModule.page("OwnBar", {
				chrome = {
					navBar = "hidden",
					doesOverrideAppRouterTabBarControl = true
				}
			})
		},
		transients = { AppLayoutsModule.transient("Sheet") }
	})
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector2.new(390, 844),
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(true)
	local Definition = {
		hasNavBar = true,
		isInnerNavigationAtRoot = function(_, p2)
			-- upvalues: Signal1 (copy)
			return Signal1(p2)
		end,
		getOwnNavBarVisible = Signal
	}
	local P0 = p1 or {}
	for i, value in P0 do
		Definition[i] = if value == false then nil else value
	end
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
		definition = Definition
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	
	return {
		host = CallbackResult,
		shell = AppShellModule,
		chrome = AppChromeModule,
		setOwnVisible = Signal2,
		setInnerAtRoot = Signal2_1
	}
end

DescribeFunction("alwaysShowBackButton", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("shows back at the stack root for a route that asks for it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.resetTo("SubMenu")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
	ItFunction("leaves the ordinary root rule for a route without it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.resetTo("Details")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("none")
	end)
end)
DescribeFunction("nativeWrapper", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("hides back when the first non-modal entry is a native wrapper", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Details")
		SetupResult.host.navigation.navigate("Wrapper")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("none")
		SetupResult.shell.commands.navigate("Sheet")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("none")
	end)
	ItFunction("shows back over it when the host allows it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ shouldShowBackOverNativeWrapper = true })
		SetupResult.host.navigation.navigate("Wrapper")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
	ItFunction("shows back below a page that is not a wrapper", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Wrapper")
		SetupResult.host.navigation.navigate("Details")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("back")
	end)
end)
DescribeFunction("innerBack", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("hides back on the inner root and shows it off the root, handled by the inner navigator", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Details")
		SetupResult.host.navigation.navigate("Inner")
		local v1 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v1.leadingAction).toBe("none")
		ExpectFunction(v1.backTarget).toBe("inner")
		SetupResult.setInnerAtRoot(false)
		local v2 = SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.leadingAction).toBe("back")
		ExpectFunction(v2.backTarget).toBe("inner")
	end)
	ItFunction("hands back to the stack for other routes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Details")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).backTarget).toBe("app")
	end)
	ItFunction("treats a host without the inner state as at the root", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ isInnerNavigationAtRoot = false })
		SetupResult.host.navigation.navigate("Inner")
		ExpectFunction(SetupResult.chrome.headerBarOf(SetupResult.chrome.activeHeaderKey(false))(false).leadingAction).toBe("none")
	end)
end)
DescribeFunction("overridesAppRouterTabBarControl", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("takes the visibility the route wrote instead of its navBar intent", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("OwnBar")
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
		SetupResult.setOwnVisible(false)
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(false)
	end)
	ItFunction("follows the navBar intent for other routes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Details")
		ExpectFunction(SetupResult.chrome.isNavBarVisible(false)).toBe(true)
	end)
end)