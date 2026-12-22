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

local function setup()
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), List (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Home", labelKey = "Nav.Home" } },
		pageOptions = { Home = { header = { titleKey = "Home" } } },
		pages = {
			AppLayoutsModule.page("Bare", {}),
			AppLayoutsModule.page("BarOff", {
				header = { leadingAction = "back" },
				chrome = { hasHeaderBar = false }
			}),
			AppLayoutsModule.page("OwnReturn", { chrome = { hasReturnAffordance = false } }),
			AppLayoutsModule.page("Details", { header = { leadingAction = "back" } })
		}
	})
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390, 844) })
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModule(),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = CreateFakeInputStoreModule(),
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
		definition = { hasNavBar = true }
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
		isShown = function()
			-- upvalues: AppChromeModule (copy)
			return AppChromeModule.isReturnAffordanceShown(AppChromeModule.activeHeaderKey(false))(false)
		end
	}
end

DescribeFunction("deriveReturnAffordance", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("shows for a pushed page with no header or its bar off", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.isShown()).toBe(false)
		SetupResult.host.navigation.navigate("Bare")
		ExpectFunction(SetupResult.isShown()).toBe(true)
		SetupResult.host.navigation.navigate("BarOff")
		ExpectFunction(SetupResult.isShown()).toBe(true)
	end)
	ItFunction("does not show while the header shows, at the stack root, or for a route that opts out", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Details")
		ExpectFunction(SetupResult.isShown()).toBe(false)
		SetupResult.host.navigation.navigate("OwnReturn")
		ExpectFunction(SetupResult.isShown()).toBe(false)
		SetupResult.host.navigation.resetTo("Bare")
		ExpectFunction(SetupResult.isShown()).toBe(false)
	end)
	ItFunction("presses Back through the shell's one Back request, from both header controls", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local Count = 0
		SetupResult.shell.setFocusBack(function(): boolean
			-- upvalues: Count (ref)
			Count += 1
			
			return true
		end)
		SetupResult.host.navigation.navigate("Bare")
		SetupResult.chrome.activateReturn(SetupResult.chrome.activeHeaderKey(false))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(SetupResult.shell.active(false).activePage.name).toBe("Bare")
		SetupResult.host.navigation.navigate("Details")
		SetupResult.chrome.activateLeading(SetupResult.chrome.activeHeaderKey(false))
		ExpectFunction(Count).toBe(2)
		ExpectFunction(SetupResult.shell.active(false).activePage.name).toBe("Details")
		SetupResult.host.navigation.goBack()
		ExpectFunction(Count).toBe(2)
		ExpectFunction(SetupResult.shell.active(false).activePage.name).toBe("Bare")
	end)
	ItFunction("runs Back when pressed, and nothing while it does not show", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.host.navigation.navigate("Bare")
		SetupResult.chrome.activateReturn((SetupResult.chrome.activeHeaderKey(false)))
		ExpectFunction(SetupResult.shell.active(false).activePage.name).toBe("Home")
		SetupResult.chrome.activateReturn(SetupResult.chrome.activeHeaderKey(false))
		ExpectFunction(SetupResult.shell.active(false).activePage.name).toBe("Home")
	end)
end)