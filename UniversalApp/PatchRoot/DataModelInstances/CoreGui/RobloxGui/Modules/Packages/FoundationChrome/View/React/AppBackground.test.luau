local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CountSubscriptionsModule = require(Parent.Dev.PageRuntimeDev.View.React.countSubscriptions)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local AppThemeSrcInternalLuaAppModulesLuaAppComponentsAppThemeBackgroundLayerLua = ParityCostsModule["app-theme:src/internal/LuaApp/Modules/LuaApp/Components/AppThemeBackgroundLayer.lua"]
local config = {
	left = 0,
	top = 0,
	right = 0,
	bottom = 0,
	coreUiTop = 0
}
local _Vector2 = Vector2.new(1280, 720)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Metrics = nil

local function render(Signal, Enabled1, Vector, p1, p2, ShouldOpenPagesInWindows, PageImage, Enabled)
	-- upvalues: Callback (copy), _Vector2 (copy), ChromeExperimentsStateStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), config (copy), CreateRootLayoutModule (copy), Metrics (ref), CreateFoundationChromeMetricsModule (copy), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppBackgroundModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector or _Vector2 }, {})
	ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(Enabled == true)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Avatar" },
		roles = if p1 then { Home = { region = "content" } } else nil,
		support = if p1 then { "Profile" } else nil,
		pageOptions = {
			Profile = {
				header = { titleKey = "Home.Title" },
				chrome = { hasThemeBackground = true }
			},
			Home = { header = { titleKey = "Home.Title" } },
			Avatar = {
				header = { titleKey = "Home.Title" },
				chrome = { doesRevealSceneBehind = true }
			}
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	
	if p1 then
		AppShellModule.navigation.navigate("Profile")
	end
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(Enabled1 == true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Computed = SignalsModule.createComputed(function()
		-- upvalues: p2 (copy), config (upval)
		return p2 or config
	end)
	local RootLayoutModule = if p1 then CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		overscanMargin = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		safeArea = Computed
	}) else nil
	Metrics = CreateFoundationChromeMetricsModule(CallbackResult2)
	local AppChromeModule = CreateAppChromeModule({
		metrics = Metrics,
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		composition = if RootLayoutModule then RootLayoutModule.composition else nil,
		appArea = if RootLayoutModule then RootLayoutModule.appArea else nil,
		paneRectOf = if RootLayoutModule then RootLayoutModule.paneRectOf else nil,
		beyondAppArea = if RootLayoutModule then RootLayoutModule.beyondAppArea else nil,
		safeArea = Computed,
		chromeLayoutOf = function()
			-- upvalues: CreateChromeLayoutStoreModule (upval)
			return CreateChromeLayoutStoreModule()
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = {
			hasNavBar = true,
			themeArt = if PageImage then SignalsModule.createComputed(function()
				-- upvalues: PageImage (copy)
				return { pageImage = PageImage }
			end) else nil
		}
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		
		if RootLayoutModule then
			RootLayoutModule.destroy()
		end
		AppShellModule.destroy()
	end)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		AppBackground = TypedReactModule.createElement(AppBackgroundModule, {
			chromeProps = {
				shell = AppShellModule,
				chrome = AppChromeModule,
				headerBarWidgets = {}
			},
			windowFrame = Signal or (if ShouldOpenPagesInWindows and RootLayoutModule then RootLayoutModule.windowFrame else nil)
		})
	})), AppShellModule, AppChromeModule
end

DescribeFunction("AppBackground", function()
	-- upvalues: ItFunction (copy), render (copy), Callback1 (copy), ExpectFunction (copy), ActFunction (copy), SignalsModule (copy), SignalsReactModule (copy), CountSubscriptionsModule (copy), AssertWithinCostModule (copy), AppThemeSrcInternalLuaAppModulesLuaAppComponentsAppThemeBackgroundLayerLua (copy), _Vector2 (copy), Metrics (ref)
	ItFunction("draws the theme's page image, cropped over the surface, on a page that opts in, and not while the support pane is expanded", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local HalloweenJpg, HalloweenJpg2 = render(nil, true, Vector2.new(1280, 720), true, nil, nil, "halloween.jpg")
		local AppThemeBackgroundByTestId = HalloweenJpg.getByTestId("AppThemeBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppThemeBackgroundByTestId (copy)
			ExpectFunction(AppThemeBackgroundByTestId.Visible).toBe(true)
		end)
		local ImageLabel = AppThemeBackgroundByTestId:FindFirstChildOfClass("ImageLabel")
		ExpectFunction(ImageLabel.Image).toBe("halloween.jpg")
		ExpectFunction(ImageLabel.ScaleType).toBe(Enum.ScaleType.Crop)
		ExpectFunction(AppThemeBackgroundByTestId.AbsoluteSize.X).toBeGreaterThan(0)
		ExpectFunction(AppThemeBackgroundByTestId.AbsoluteSize.X).toBeLessThan(1280)
		ActFunction(function()
			-- upvalues: HalloweenJpg2 (copy)
			HalloweenJpg2.layoutMode.setTemporarySupportPaneMode("expanded")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppThemeBackgroundByTestId (copy)
			ExpectFunction(AppThemeBackgroundByTestId.Visible).toBe(false)
		end)
	end)
	ItFunction("holds the theme layer's signal subscriptions under lua-apps' count", function()
		-- upvalues: SignalsModule (upval), SignalsReactModule (upval), CountSubscriptionsModule (upval), render (upval), AssertWithinCostModule (upval), AppThemeSrcInternalLuaAppModulesLuaAppComponentsAppThemeBackgroundLayerLua (upval), ExpectFunction (upval)
		local Signal = SignalsModule.createSignal(nil)
		local List = {}
		local v1 = nil
		local CountSubscriptionsModuleResult: number = CountSubscriptionsModule(function()
			-- upvalues: SignalsReactModule (copy), List (copy), render (upval), Signal (copy), v1 (ref)
			local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
			
			function SignalsReactModule.useSignalBinding(p1, ...)
				-- upvalues: List (upval), UseSignalBindingFunction (copy)
				table.insert(List, p1)
				
				return UseSignalBindingFunction(p1, ...)
			end
			
			local Success, Result = pcall(function()
				-- upvalues: render (upval), Signal (upval)
				local _, _, HalloweenJpg3 = render(Signal, true, Vector2.new(1280, 720), true, nil, nil, "halloween.jpg")
				
				return HalloweenJpg3
			end)
			SignalsReactModule.useSignalBinding = UseSignalBindingFunction
			
			if not Success then
				error(Result, 0)
			end
			v1 = Result
		end)
		local config = {
			[v1.isRevealingSceneBehind] = true,
			[v1.insetBackground] = true,
			[v1.backgroundFills] = true,
			[v1.containedPanelBox] = true,
			[Signal] = true
		}
		local Count = 0
		
		for _, value in List do
			if config[value] then
				Count += 1
			end
		end
		local CountSubscriptionsModuleResultDelta = CountSubscriptionsModuleResult - Count
		AssertWithinCostModule(AppThemeSrcInternalLuaAppModulesLuaAppComponentsAppThemeBackgroundLayerLua.mount, { subscriptions = CountSubscriptionsModuleResultDelta })
		ExpectFunction(CountSubscriptionsModuleResultDelta).toBe(2)
	end)
	ItFunction("keeps the theme's page image inside the window's rectangle while a window is open", function()
		-- upvalues: SignalsModule (upval), render (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local HalloweenJpg = render(Signal, true, Vector2.new(1280, 720), true, nil, nil, "halloween.jpg")
		local AppThemeBackgroundByTestId = HalloweenJpg.getByTestId("AppThemeBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppThemeBackgroundByTestId (copy)
			ExpectFunction(AppThemeBackgroundByTestId.Visible).toBe(true)
		end)
		ExpectFunction(AppThemeBackgroundByTestId.ClassName).toBe("Frame")
		local AbsoluteSize = AppThemeBackgroundByTestId.AbsoluteSize
		local AbsolutePosition = AppThemeBackgroundByTestId.AbsolutePosition
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				fillsArea = false,
				rect = { x = 218, y = 58, width = 300, height = 400 }
			})
		end)
		Callback1(function()
			-- upvalues: HalloweenJpg (copy), ExpectFunction (upval), AbsoluteSize (copy), AbsolutePosition (copy)
			local AppThemeBackgroundByTestId = HalloweenJpg.getByTestId("AppThemeBackground")
			local ImageLabel = AppThemeBackgroundByTestId:FindFirstChildOfClass("ImageLabel")
			ExpectFunction(ImageLabel.AbsoluteSize).toEqual(AbsoluteSize)
			ExpectFunction(ImageLabel.AbsolutePosition).toEqual(AbsolutePosition)
			ExpectFunction(AppThemeBackgroundByTestId.ClassName).toBe("CanvasGroup")
			ExpectFunction(AppThemeBackgroundByTestId:FindFirstChildOfClass("UICorner").CornerRadius).never.toEqual(UDim.new(0, 0))
			ExpectFunction(AppThemeBackgroundByTestId.AbsolutePosition.X).toBeGreaterThanOrEqual(218)
			ExpectFunction(AppThemeBackgroundByTestId.AbsolutePosition.Y).toBeGreaterThanOrEqual(58)
			ExpectFunction(AppThemeBackgroundByTestId.AbsolutePosition.X + AppThemeBackgroundByTestId.AbsoluteSize.X).toBeLessThanOrEqual(518)
			ExpectFunction(AppThemeBackgroundByTestId.AbsolutePosition.Y + AppThemeBackgroundByTestId.AbsoluteSize.Y).toBeLessThanOrEqual(458)
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				fillsArea = true,
				rect = { x = 218, y = 58, width = 300, height = 400 }
			})
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HalloweenJpg (copy)
			ExpectFunction(HalloweenJpg.getByTestId("AppThemeBackground").ClassName).toBe("Frame")
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end)
		Callback1(function()
			-- upvalues: HalloweenJpg (copy), ExpectFunction (upval), AbsoluteSize (copy)
			local AppThemeBackgroundByTestId = HalloweenJpg.getByTestId("AppThemeBackground")
			ExpectFunction(AppThemeBackgroundByTestId.ClassName).toBe("Frame")
			ExpectFunction(AppThemeBackgroundByTestId.AbsoluteSize).toEqual(AbsoluteSize)
		end)
	end)
	ItFunction("draws the contained panel over the surface and the theme layer, a panel margin in from the area's edges", function()
		-- upvalues: render (upval), _Vector2 (upval), Callback1 (upval), ExpectFunction (upval), Metrics (upval), ActFunction (upval)
		local RenderResult, RenderResult2 = render(nil, true, _Vector2, true, nil, nil, nil, true)
		local AppContainedPanelByTestId = RenderResult.getByTestId("AppContainedPanel")
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		local AppThemeBackgroundByTestId = RenderResult.getByTestId("AppThemeBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppContainedPanelByTestId (copy), Metrics (upval), _Vector2 (upval)
			ExpectFunction(AppContainedPanelByTestId.Visible).toBe(true)
			ExpectFunction(AppContainedPanelByTestId.AbsolutePosition.Y).toBe(Metrics.panelMargin(false))
			ExpectFunction(AppContainedPanelByTestId.AbsolutePosition.Y + AppContainedPanelByTestId.AbsoluteSize.Y).toBe(_Vector2.Y - Metrics.panelMargin(false))
		end)
		ExpectFunction(AppContainedPanelByTestId.ZIndex).toBeGreaterThan(AppSurfaceByTestId.ZIndex)
		ExpectFunction(AppContainedPanelByTestId.ZIndex).toBeGreaterThan(AppThemeBackgroundByTestId.ZIndex)
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Avatar")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppContainedPanelByTestId (copy)
			ExpectFunction(AppContainedPanelByTestId.Visible).toBe(false)
		end)
	end)
	ItFunction("draws no theme image for a theme without one", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render(nil, false, Vector2.new(1280, 720), true).getByTestId("AppThemeBackground").Visible).toBe(false)
	end)
	ItFunction("paints the opaque base fill on desktop with no insets, where the inset background is hidden", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render()
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.Visible).toBe(true)
		end)
		ExpectFunction(AppSurfaceByTestId.BackgroundTransparency).toBe(0)
		ExpectFunction(RenderResult.getByTestId("AppInsetBackground").Visible).toBe(false)
	end)
	ItFunction("is hidden while the active route reveals the scene behind", function()
		-- upvalues: render (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult, RenderResult2 = render()
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Avatar")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.Visible).toBe(false)
		end)
	end)
	ItFunction("paints only the window's rectangle while a window is open, even where the route reveals the scene", function()
		-- upvalues: SignalsModule (upval), render (upval), ActFunction (upval), Callback1 (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local RenderResult, RenderResult2 = render(Signal)
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Avatar")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.Visible).toBe(false)
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				fillsArea = false,
				rect = { x = 218, y = 58, width = 844, height = 754 }
			})
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.Visible).toBe(true)
			ExpectFunction(AppSurfaceByTestId.AbsolutePosition).toEqual(Vector2.new(218, 58))
			ExpectFunction(AppSurfaceByTestId.AbsoluteSize).toEqual(Vector2.new(844, 754))
			ExpectFunction(AppSurfaceByTestId:FindFirstChildOfClass("UICorner")).never.toBeNil()
		end)
		ExpectFunction(RenderResult.getByTestId("AppInsetBackground").Visible).toBe(false)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				fillsArea = true,
				rect = { x = 0, y = 58, width = 500, height = 900 }
			})
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.AbsoluteSize).toEqual(Vector2.new(500, 900))
			ExpectFunction(AppSurfaceByTestId:FindFirstChildOfClass("UICorner").CornerRadius).toEqual(UDim.new(0, 0))
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppSurfaceByTestId (copy)
			ExpectFunction(AppSurfaceByTestId.Visible).toBe(false)
		end)
	end)
	ItFunction("paints no inset background around an open window, and the whole one again when it closes", function()
		-- upvalues: SignalsModule (upval), render (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local AppInsetBackgroundByTestId = render(Signal, true, Vector2.new(900, 1200)).getByTestId("AppInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(true)
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				fillsArea = false,
				rect = { x = 218, y = 58, width = 844, height = 754 }
			})
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(false)
		end)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(true)
		end)
	end)
	ItFunction("stops the inset background at the content region while a SupportRegion shows beside it", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval)
		local RenderResult, RenderResult2 = render(nil, true, Vector2.new(1280, 720), true)
		local AppInsetBackgroundByTestId = RenderResult.getByTestId("AppInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(true)
			ExpectFunction(AppInsetBackgroundByTestId.Size.X.Scale).toBe(0)
			ExpectFunction(AppInsetBackgroundByTestId.Size.X.Offset > 0 and AppInsetBackgroundByTestId.Size.X.Offset < 1280).toBe(true)
		end)
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.layoutMode.setTemporarySupportPaneMode("collapsed")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Size.X).toEqual(UDim.new(1, 0))
		end)
	end)
	ItFunction("paints the base surface over the top, bottom and right device insets while the inset frame stops at the content edge", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(nil, false, Vector2.new(1280, 720), true, {
			left = 0,
			top = 24,
			right = 44,
			bottom = 20,
			coreUiTop = 0
		})
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		local AppInsetBackgroundByTestId = RenderResult.getByTestId("AppInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy), AppSurfaceByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(true)
			ExpectFunction(AppInsetBackgroundByTestId.Size.X.Scale).toBe(0)
			ExpectFunction(AppInsetBackgroundByTestId.Position.X.Offset + AppInsetBackgroundByTestId.Size.X.Offset < 1280).toBe(true)
			ExpectFunction(AppSurfaceByTestId.Position).toEqual(UDim2.fromOffset(0, -24))
			ExpectFunction(AppSurfaceByTestId.Size).toEqual(UDim2.new(1, 44, 1, 44))
		end)
	end)
	ItFunction("paints no bleed and runs the inset frame full width while a window is open on a support route", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local config = {
			left = 0,
			top = 24,
			right = 44,
			bottom = 20,
			coreUiTop = 0
		}
		local RenderResult = render(nil, false, Vector2.new(1280, 720), true, config, true)
		local AppSurfaceByTestId = RenderResult.getByTestId("AppSurface")
		local AppInsetBackgroundByTestId = RenderResult.getByTestId("AppInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy), config (copy), AppSurfaceByTestId (copy)
			ExpectFunction(AppInsetBackgroundByTestId.Visible).toBe(false)
			ExpectFunction(AppInsetBackgroundByTestId.Size.X).toEqual(UDim.new(1, config.left + config.right))
			ExpectFunction(AppSurfaceByTestId.Position.X.Scale).toBe(0)
			ExpectFunction(AppSurfaceByTestId.Position.Y.Offset >= 0).toBe(true)
			ExpectFunction(AppSurfaceByTestId.Size.X.Scale).toBe(0)
			ExpectFunction(AppSurfaceByTestId.Size.X.Offset).toBe(1280)
		end)
	end)
end)