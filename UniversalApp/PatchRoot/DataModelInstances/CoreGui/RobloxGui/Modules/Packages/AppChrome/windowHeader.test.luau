local Parent = script:FindFirstAncestor("AppChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
	end
end)
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup(ShouldOpenPagesInWindows)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), List (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Surface", labelKey = "Nav.Surface" } },
		pages = {
			AppLayoutsModule.page("Charts", { header = { titleKey = "Charts" } }),
			AppLayoutsModule.page("SortDetail", { header = { titleKey = "Sort", leadingAction = "back" } }),
			AppLayoutsModule.page("Bare", {})
		}
	})
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector2.new(1000, 900),
		userInputService = {
			StatusBarSize = Vector2.new(0, 58),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local Counting = { isOn = false, reads = 0 }
	local State = AppShellModule.state
	local ContextsFunction = State.contexts
	
	function State.contexts(p1)
		-- upvalues: Counting (copy), ContextsFunction (copy)
		if Counting.isOn then
			Counting.reads += 1
		end
		return ContextsFunction(p1)
	end
	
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
		definition = { hasNavBar = false }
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
		bar = function()
			-- upvalues: AppChromeModule (copy)
			return AppChromeModule.headerBarOf(AppChromeModule.activeHeaderKey(false))(false)
		end,
		counting = Counting
	}
end

DescribeFunction("a window's header", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), NavigationTelemetryModule (copy)
	ItFunction("leads with close at the window root and back one page deeper", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.bar().leadingAction).toBe("close")
		SetupResult.host.navigation.navigate("SortDetail")
		ExpectFunction(SetupResult.bar().leadingAction).toBe("back")
		SetupResult.host.navigation.goBack()
		ExpectFunction(SetupResult.bar().leadingAction).toBe("close")
	end)
	ItFunction("changes nothing without a window: the same page at a context root declares no leading action", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(false)
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.shell.active(false).context.isWindow).toBe(false)
		ExpectFunction(SetupResult.bar().leadingAction).toBe("none")
	end)
	ItFunction("shows the return control at a hidden-header window root, never beside a shown bar", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		SetupResult.host.navigation.navigate("Bare")
		ExpectFunction(SetupResult.chrome.isReturnAffordanceShown(SetupResult.chrome.activeHeaderKey(false))(false)).toBe(true)
		SetupResult.host.navigation.goBack()
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.chrome.isReturnAffordanceShown(SetupResult.chrome.activeHeaderKey(false))(false)).toBe(false)
	end)
	ItFunction("presses Back: close at the root closes the window", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		local Key = SetupResult.shell.active(false).context.key
		SetupResult.host.navigation.navigate("Charts")
		SetupResult.chrome.activateLeading(SetupResult.chrome.activeHeaderKey(false))
		ExpectFunction(SetupResult.shell.active(false).context.key).toBe(Key)
		ExpectFunction(SetupResult.shell.active(false).context.isWindow).toBe(false)
	end)
	ItFunction("logs no buttonClick for Close at the window root, and the usual one for Back deeper", function()
		-- upvalues: setup (upval), NavigationTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		
		local function _(): number
			-- upvalues: SetupResult (copy), NavigationTelemetryModule (upval)
			local Count = 0
			
			for _, value in SetupResult.host.recorded.telemetry do
				if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
					Count += 1
				end
			end
			return Count
		end
		
		SetupResult.host.navigation.navigate("Charts")
		SetupResult.host.navigation.navigate("SortDetail")
		SetupResult.chrome.activateLeading(SetupResult.chrome.activeHeaderKey(false))
		local Count = 0
		
		for _, value in SetupResult.host.recorded.telemetry do
			if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		SetupResult.chrome.activateLeading(SetupResult.chrome.activeHeaderKey(false))
		ExpectFunction(SetupResult.shell.active(false).context.isWindow).toBe(false)
		local Count1 = 0
		
		for _, value1 in SetupResult.host.recorded.telemetry do
			if value1.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
	ItFunction("reads no top-bar strip: the window already sits below it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		ExpectFunction(SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false).statusBar).toBe(58)
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.chrome.headerFrameOf((SetupResult.chrome.activeHeaderKey(false)))(false).statusBar).toBe(0)
		ExpectFunction(SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false).statusBar).toBe(58)
	end)
	ItFunction("reads no contexts list for a header key's frame, or a non-window Close form, on a navigation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(true)
		local Chrome = SetupResult.chrome
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
		SetupResult.host.navigation.navigate("Bare")
		local ActiveHeaderKeyResult1 = Chrome.activeHeaderKey(false)
		
		local function readFrames()
			-- upvalues: ActiveHeaderKeyResult (copy), ActiveHeaderKeyResult1 (copy), Chrome (copy), SetupResult (copy)
			for _, value in { ActiveHeaderKeyResult, ActiveHeaderKeyResult1 } do
				Chrome.insetsOf(value)(false)
				SetupResult.counting.isOn = true
				Chrome.headerFrameOf(value)(false)
				SetupResult.counting.isOn = false
			end
			SetupResult.counting.isOn = true
			Chrome.isReturnAffordanceClose(ActiveHeaderKeyResult)(false)
			SetupResult.counting.isOn = false
		end
		
		readFrames()
		SetupResult.counting.reads = 0
		SetupResult.host.navigation.navigate("SortDetail")
		readFrames()
		SetupResult.host.navigation.goBack()
		readFrames()
		ExpectFunction(SetupResult.counting.reads).toBe(0)
		ExpectFunction(Chrome.isReturnAffordanceClose(ActiveHeaderKeyResult1)(false)).toBe(true)
		ExpectFunction(Chrome.isReturnAffordanceClose(ActiveHeaderKeyResult)(false)).toBe(false)
	end)
end)