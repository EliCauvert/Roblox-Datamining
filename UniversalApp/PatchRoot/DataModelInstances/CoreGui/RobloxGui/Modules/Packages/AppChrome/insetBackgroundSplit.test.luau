local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
local _Vector2 = Vector2.new(1280, 800)
local config = {
	left = 0,
	top = 24,
	right = 0,
	bottom = 20,
	coreUiTop = 0
}

local function setup(p1, p2, p3)
	-- upvalues: Callback (copy), _Vector2 (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), config (copy), CreateRootLayoutModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy)
	local _, CallbackResult2 = Callback({ viewport = _Vector2 })
	CallbackResult2.setTokenScale(p2)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(false)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		roles = { Home = { region = "content" } },
		support = { "Profile" },
		pageOptions = {
			Home = { header = { titleKey = "Home" } },
			Profile = { header = { titleKey = "Profile" } }
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	
	if p1 then
		AppShellModule.navigation.navigate("Profile")
	end
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Computed = SignalsModule.createComputed(function()
		-- upvalues: config (upval)
		return config
	end)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		overscanMargin = SignalsModule.createSignal({ top = 0, right = 0, bottom = 0, left = p3 or 0 }),
		safeArea = Computed
	})
	
	return AppShellModule, RootLayoutModule, CreateAppChromeModule({
		metrics = TestMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		composition = RootLayoutModule.composition,
		appArea = RootLayoutModule.appArea,
		definition = { hasNavBar = true },
		safeArea = Computed
	}), CallbackResult2
end

DescribeFunction("inset background beside a SupportRegion", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), _Vector2 (copy)
	for _, value in { 1, 1.5 } do
		ItFunction(`ends at the content region's right edge, token scale {value}`, function()
			-- upvalues: setup (upval), value (copy), ExpectFunction (upval), _Vector2 (upval)
			local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(true, value)
			local CompositionResult = SetupResult2.composition(false)
			local Content = CompositionResult.regions.content
			ExpectFunction(CompositionResult.variant).toBe("splitRight")
			ExpectFunction(SetupResult3.insetBackground(false).visible).toBe(true)
			ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBe(Content.x + Content.width)
			ExpectFunction(SetupResult3.insetBackground(false).contentRight < _Vector2.X).toBe(true)
			SetupResult4.setViewportSize(Vector2.new(1600, 800))
			local Content1 = SetupResult2.composition(false).regions.content
			ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBe(Content1.x + Content1.width)
			SetupResult2.destroy()
			SetupResult3.destroy()
			SetupResult.destroy()
			SetupResult4.destroy()
		end)
	end
	ItFunction("follows a user-resized and a clamped SupportRegion width", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(true, 1)
		local ContentRight = SetupResult3.insetBackground(false).contentRight
		SetupResult.layoutMode.setSupportWidth(500)
		local Content = SetupResult2.composition(false).regions.content
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBe(Content.x + Content.width)
		ExpectFunction(SetupResult3.insetBackground(false).contentRight ~= ContentRight).toBe(true)
		SetupResult.layoutMode.setSupportWidth(100000)
		local Content1 = SetupResult2.composition(false).regions.content
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBe(Content1.x + Content1.width)
		ExpectFunction(Content1.width >= 0).toBe(true)
		SetupResult2.destroy()
		SetupResult3.destroy()
		SetupResult.destroy()
		SetupResult4.destroy()
	end)
	ItFunction("ends at the content region's edge in gui coordinates beside an overscan margin", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(true, 1, 64)
		local Content = SetupResult2.composition(false).regions.content
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBe(64 + Content.x + Content.width)
		SetupResult2.destroy()
		SetupResult3.destroy()
		SetupResult.destroy()
		SetupResult4.destroy()
	end)
	ItFunction("covers the whole width with no support route, a collapsed pane or an expanded pane", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, SetupResult4 = setup(false, 1)
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBeNil()
		SetupResult.navigation.navigate("Profile")
		ExpectFunction(SetupResult3.insetBackground(false).contentRight ~= nil).toBe(true)
		SetupResult.layoutMode.setTemporarySupportPaneMode("collapsed")
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBeNil()
		SetupResult.layoutMode.setTemporarySupportPaneMode("expanded")
		ExpectFunction(SetupResult3.insetBackground(false).contentRight).toBeNil()
		SetupResult.layoutMode.setTemporarySupportPaneMode("normal")
		ExpectFunction(SetupResult3.insetBackground(false).contentRight ~= nil).toBe(true)
		SetupResult2.destroy()
		SetupResult3.destroy()
		SetupResult.destroy()
		SetupResult4.destroy()
	end)
end)