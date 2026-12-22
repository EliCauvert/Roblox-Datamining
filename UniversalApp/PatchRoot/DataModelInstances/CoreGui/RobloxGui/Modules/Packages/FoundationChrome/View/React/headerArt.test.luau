local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CountSubscriptionsModule = require(Parent.Dev.PageRuntimeDev.View.React.countSubscriptions)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local AppThemeModulesRobloxAppAppHeaderBarSrcComponentsAppHeaderBarClassicThemeBackgroundLua = ParityCostsModule["app-theme:modules/roblox-app/app-header-bar/src/Components/AppHeaderBarClassicThemeBackground.lua"]
local config = {
	header = {
		image = "classic.png",
		gradientColor = Color3.new(0.8, 0.9, 1)
	}
}
local t = {}
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function NoWidget()
	return nil
end

local function ActiveHeaderBar(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	return TypedReactModule.createElement(p1.renderers.HeaderBar, {
		headerKey = SignalsReactModule.useSignalState(p1.chromeProps.chrome.activeHeaderKey)
	})
end

local function render(p1, Callback1: () -> ())
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), List (copy), NoWidget (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ActiveHeaderBar (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1280, 720) }, {})
	
	if Callback1 then
		Callback1()
	end
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Plain" },
		pageOptions = {
			Home = { header = { titleKey = "Home", hasThemeArt = true } },
			Plain = { header = { titleKey = "Plain" } }
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(false)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }),
		safeArea = SignalsModule.createComputed(function()
			return {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}
		end)
	})
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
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
		definition = { hasNavBar = true, themeArt = Signal }
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = { HeaderBarAction = NoWidget, TitleWidget = NoWidget }
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(1280, 720) }, {
			HeaderBar = TypedReactModule.createElement(ActiveHeaderBar, {
				chromeProps = ChromeProps,
				renderers = TestChromeRenderersModule
			})
		})
	})), AppShellModule, Signal2, AppChromeModule
end

DescribeFunction("header art", function()
	-- upvalues: ItFunction (copy), render (copy), config (copy), Callback1 (copy), ExpectFunction (copy), ActFunction (copy), t (copy), ChromeExperimentsStateStoreModule (copy), CountSubscriptionsModule (copy), ReactTestingLibraryModule (copy), AssertWithinCostModule (copy), AppThemeModulesRobloxAppAppHeaderBarSrcComponentsAppHeaderBarClassicThemeBackgroundLua (copy)
	ItFunction("draws the image under a gradient into the surface fill, clipped to the bar's frame", function()
		-- upvalues: render (upval), config (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(config)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderArt")).never.toBeNil()
		end)
		local HeaderArtByTestId = RenderResult.getByTestId("HeaderArt")
		local ImageLabel = HeaderArtByTestId:FindFirstChildOfClass("ImageLabel")
		local UIGradient = HeaderArtByTestId:FindFirstChildOfClass("UIGradient")
		local UISizeConstraint = ImageLabel:FindFirstChildOfClass("UISizeConstraint")
		ExpectFunction(HeaderArtByTestId.ClipsDescendants).toBe(true)
		ExpectFunction(ImageLabel.Image).toBe("classic.png")
		ExpectFunction(UISizeConstraint.MinSize.X).toBe(960)
		ExpectFunction(UISizeConstraint.MaxSize.X).toBe(1920)
		ExpectFunction(UIGradient.Color.Keypoints[1].Value).toEqual(Color3.new(0.8, 0.9, 1))
		ExpectFunction(UIGradient.Color.Keypoints[2].Time).toBeCloseTo(0.33)
		ExpectFunction(HeaderArtByTestId.AbsolutePosition.Y).toBe(0)
		ExpectFunction(HeaderArtByTestId.AbsoluteSize.X).toBeGreaterThan(0)
		ExpectFunction(HeaderArtByTestId.AbsoluteSize.X).toBeLessThanOrEqual(1280)
	end)
	ItFunction("follows a theme change and is absent for a header that does not declare it", function()
		-- upvalues: render (upval), config (upval), Callback1 (upval), ExpectFunction (upval), ActFunction (upval), t (upval)
		local RenderResult, RenderResult2, RenderResult3 = render(config)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderArt")).never.toBeNil()
		end)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), t (upval)
			RenderResult3(t)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderArt")).toBeNil()
		end)
		ActFunction(function()
			-- upvalues: RenderResult3 (copy), config (upval), RenderResult2 (copy)
			RenderResult3(config)
			RenderResult2.navigation.navigate("Plain")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderArt")).toBeNil()
		end)
	end)
	ItFunction("draws the image above a gradient fill of the image's size while the contained layout draws", function()
		-- upvalues: render (upval), config (upval), ChromeExperimentsStateStoreModule (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(config, function()
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderArtImage")).never.toBeNil()
		end)
		local HeaderArtImageByTestId = RenderResult.getByTestId("HeaderArtImage")
		local HeaderArtFillByTestId = RenderResult.getByTestId("HeaderArtFill")
		ExpectFunction(HeaderArtImageByTestId.ZIndex).toBeGreaterThan(HeaderArtFillByTestId.ZIndex)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), HeaderArtFillByTestId (copy), HeaderArtImageByTestId (copy)
			ExpectFunction(HeaderArtFillByTestId.AbsoluteSize).toEqual(HeaderArtImageByTestId.AbsoluteSize)
		end)
	end)
	ItFunction("holds the signal subscriptions the opted-in Classic bar's art adds under lua-apps' count", function()
		-- upvalues: CountSubscriptionsModule (upval), render (upval), t (upval), ReactTestingLibraryModule (upval), config (upval), Callback1 (upval), ExpectFunction (upval), AssertWithinCostModule (upval), AppThemeModulesRobloxAppAppHeaderBarSrcComponentsAppHeaderBarClassicThemeBackgroundLua (upval)
		local CountSubscriptionsModuleResult = CountSubscriptionsModule(function()
			-- upvalues: render (upval), t (upval)
			render(t)
		end)
		ReactTestingLibraryModule.cleanup()
		AssertWithinCostModule(AppThemeModulesRobloxAppAppHeaderBarSrcComponentsAppHeaderBarClassicThemeBackgroundLua.mount, {
			subscriptions = CountSubscriptionsModule(function()
				-- upvalues: render (upval), config (upval), Callback1 (upval), ExpectFunction (upval)
				local RenderResult = render(config)
				Callback1(function()
					-- upvalues: ExpectFunction (upval), RenderResult (copy)
					ExpectFunction(RenderResult.queryByTestId("HeaderArt")).never.toBeNil()
				end)
			end) - CountSubscriptionsModuleResult
		})
	end)
end)