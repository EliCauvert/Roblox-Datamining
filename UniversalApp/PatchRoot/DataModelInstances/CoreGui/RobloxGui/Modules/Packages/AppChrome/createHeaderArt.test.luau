local Parent = script:FindFirstAncestor("AppChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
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
local config = {
	left = 44,
	top = 24,
	right = 44,
	bottom = 20,
	coreUiTop = 0
}
local config1 = {
	header = {
		image = "classic.png",
		gradientColor = Color3.new(0.8, 0.9, 1)
	}
}
local config2 = { pageImage = "halloween.jpg" }
local t = {}

local function setup(p1, p2, p3, p4)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), config (copy), CreateRootLayoutModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy)
	local _, CallbackResult2 = Callback({ viewport = p3 or Vector2.new(1280, 800) })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(false)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Plain" },
		roles = {
			Home = { region = "content" },
			Plain = { region = "content" }
		},
		support = { "Profile" },
		pageOptions = {
			Home = {
				header = { titleKey = "Home", hasThemeArt = true },
				chrome = { hasThemeBackground = true }
			},
			Plain = { header = { titleKey = "Plain" } },
			Profile = {
				header = { titleKey = "Profile", hasThemeArt = true },
				chrome = { hasThemeBackground = true }
			}
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Computed = SignalsModule.createComputed(function()
		-- upvalues: p4 (copy), config (upval)
		return p4 or config
	end)
	local P1 = p2 or 0
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		overscanMargin = SignalsModule.createSignal({ left = P1, top = P1, right = P1, bottom = P1 }),
		safeArea = Computed
	})
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local AppChromeModule = CreateAppChromeModule({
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
		paneRectOf = RootLayoutModule.paneRectOf,
		beyondAppArea = RootLayoutModule.beyondAppArea,
		definition = { hasNavBar = true, themeArt = Signal },
		safeArea = Computed
	})
	
	return AppShellModule, RootLayoutModule, AppChromeModule, Signal2, function()
		-- upvalues: RootLayoutModule (copy), AppChromeModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		RootLayoutModule.destroy()
		AppChromeModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end
end

DescribeFunction("header art", function()
	-- upvalues: ItFunction (copy), setup (copy), config1 (copy), ExpectFunction (copy), t (copy), config (copy), Callback (copy), CreateFakeInputStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateRootLayoutModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy)
	ItFunction("is set for an opted-in header while the theme has header art, and follows a theme change", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval), t (upval)
		local SetupResult, _, SetupResult3, SetupResult4, SetupResult5 = setup(config1)
		local HeaderArtOfResult = SetupResult3.headerArtOf(SetupResult.active(false).activePage.key)
		ExpectFunction(HeaderArtOfResult(false)).never.toBeNil()
		ExpectFunction(HeaderArtOfResult(false).art.image).toBe("classic.png")
		SetupResult4(t)
		ExpectFunction(HeaderArtOfResult(false)).toBeNil()
		SetupResult4(config1)
		ExpectFunction(HeaderArtOfResult(false)).never.toBeNil()
		SetupResult5()
	end)
	ItFunction("is nil for a header that does not declare hasThemeArt", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, _, SetupResult5 = setup(config1)
		SetupResult.navigation.navigate("Plain")
		ExpectFunction(SetupResult3.headerArtOf(SetupResult.active(false).activePage.key)(false)).toBeNil()
		SetupResult5()
	end)
	ItFunction("reaches under the device insets where the pane meets the screen's edge", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval), config (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5 = setup(config1, 0)
		local Key = SetupResult.active(false).activePage.key
		local v1 = SetupResult3.headerArtOf(Key)(false)
		ExpectFunction(v1.frame.x + v1.frame.width).toBe(math.round(SetupResult2.appArea(false).width) - math.round(SetupResult2.paneRectOf(Key, false).x) + config.right)
		ExpectFunction(v1.frame.y).toBe(-config.top - SetupResult3.headerFrameOf(Key)(false).top)
		SetupResult5()
	end)
	ItFunction("is nil for a page that is no live header key", function()
		-- upvalues: setup (upval), config1 (upval), ExpectFunction (upval)
		local _, _, SetupResult3, _, SetupResult5 = setup(config1)
		ExpectFunction(SetupResult3.headerArtOf("nobody")(false)).toBeNil()
		SetupResult5()
	end)
	ItFunction("draws none when the chrome has no art seams", function()
		-- upvalues: Callback (upval), CreateFakeInputStoreModule (upval), ShellTestStructureModule (upval), CreateAppShellModule (upval), CreateChromeLayoutStoreModule (upval), SignalsModule (upval), config1 (upval), CreateRootLayoutModule (upval), CreateAppChromeModule (upval), TestMetricsModule (upval), CreateVisibleTabsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1280, 800) })
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } },
			pageOptions = {
				Home = { header = { titleKey = "Home", hasThemeArt = true } }
			}
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		local Computed = SignalsModule.createComputed(function()
			-- upvalues: config1 (upval)
			return config1
		end)
		local Computed1 = SignalsModule.createComputed(function()
			return {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}
		end)
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = ChromeLayoutStoreModule,
			overscanMargin = Computed1,
			safeArea = Computed1
		})
		local AppChromeModule = CreateAppChromeModule({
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
			definition = { hasNavBar = true, themeArt = Computed }
		})
		ExpectFunction(AppChromeModule.headerArtOf(AppShellModule.active(false).activePage.key)(false)).toBeNil()
		ExpectFunction(AppChromeModule.themeBackground(false)).toBeNil()
		RootLayoutModule.destroy()
		AppChromeModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
end)
DescribeFunction("theme background", function()
	-- upvalues: ItFunction (copy), setup (copy), config2 (copy), ExpectFunction (copy), t (copy)
	ItFunction("shows the theme's page image over the app area and what lies beyond it, on a page that declares it", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, _, SetupResult5 = setup(config2, 0)
		local Box = SetupResult3.themeBackground(false).box
		local AppAreaResult = SetupResult2.appArea(false)
		local BeyondAppAreaResult = SetupResult2.beyondAppArea(false)
		ExpectFunction(Box.left).toBe(AppAreaResult.x - BeyondAppAreaResult.left)
		ExpectFunction(Box.top).toBe(AppAreaResult.y - BeyondAppAreaResult.top)
		ExpectFunction(Box.right).toBe(AppAreaResult.x + math.round(AppAreaResult.width) + BeyondAppAreaResult.right)
		ExpectFunction(Box.bottom).toBe(AppAreaResult.y + math.round(AppAreaResult.height) + BeyondAppAreaResult.bottom)
		SetupResult5()
	end)
	ItFunction("is nil for a page that does not declare it, and for a theme with no page image", function()
		-- upvalues: setup (upval), config2 (upval), t (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4, SetupResult5 = setup(config2)
		SetupResult4(t)
		ExpectFunction(SetupResult3.themeBackground(false)).toBeNil()
		SetupResult4(config2)
		ExpectFunction(SetupResult3.themeBackground(false)).never.toBeNil()
		SetupResult.navigation.navigate("Plain")
		ExpectFunction(SetupResult3.themeBackground(false)).toBeNil()
		SetupResult5()
	end)
	ItFunction("stops at the content region's edge beside a support pane while the inset fill is hidden", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5 = setup(config2, 0, nil, {
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
		SetupResult.navigation.navigate("Profile")
		local Content = SetupResult2.composition(false).regions.content
		local AppAreaResult = SetupResult2.appArea(false)
		ExpectFunction(SetupResult3.insetBackground(false).visible).toBe(false)
		ExpectFunction(SetupResult3.themeBackground(false).box.right).toBe(AppAreaResult.x + math.round(Content.x + Content.width))
		SetupResult5()
	end)
	ItFunction("stops at the content region's edge beside a support pane, and is gone while the pane is expanded", function()
		-- upvalues: setup (upval), config2 (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3, _, SetupResult5 = setup(config2, 0)
		SetupResult.navigation.navigate("Profile")
		ExpectFunction(SetupResult2.composition(false).variant).toBe("splitRight")
		local ThemeBackgroundResult = SetupResult3.themeBackground(false)
		local ContentRight: number = SetupResult3.insetBackground(false).contentRight
		ExpectFunction(ContentRight).never.toBeNil()
		ExpectFunction(ThemeBackgroundResult.box.right).toBe((math.round(ContentRight)))
		SetupResult.layoutMode.setTemporarySupportPaneMode("expanded")
		ExpectFunction(SetupResult3.themeBackground(false)).toBeNil()
		SetupResult5()
	end)
end)