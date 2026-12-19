local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateScrollAwayModule = require(Parent.AppChrome.createScrollAway)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local UseScrollAwayDragModule = require(Parent.AppChrome.View.React.useScrollAwayDrag)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local ActFunction = ReactTestingLibraryModule.act
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local _Vector2 = Vector2.new(360, 700)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function NoTitleWidget()
	return nil
end

local function HeaderBarAction()
	return nil
end

local v2 = nil

local function DragProbe(p1)
	-- upvalues: UseScrollAwayDragModule (copy), v2 (ref)
	v2 = UseScrollAwayDragModule(p1.scrollAway)
	
	return nil
end

local function ActiveHeaderBar(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy)
	local Chrome = p1.chromeProps.chrome
	local MapResult = SignalsReactModule.useSignalBinding(Chrome.sharedInsets):map(function(p2)
		return p2.left
	end)
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Position = MapResult:map(function(XOffset): UDim2
			return UDim2.fromOffset(XOffset, 0)
		end),
		Size = MapResult:map(function(p2): UDim2
			return UDim2.new(1, -p2, 1, 0)
		end)
	}, {
		HeaderBar = TypedReactModule.createElement(p1.renderers.HeaderBar, {
			headerKey = SignalsReactModule.useSignalState(Chrome.activeHeaderKey)
		})
	})
end

local function render()
	-- upvalues: Callback (copy), _Vector2 (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateScrollAwayModule (copy), List (copy), HeaderBarAction (copy), NoTitleWidget (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ActiveHeaderBar (copy), AffixedChromeModule (copy), DragProbe (copy)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		userInputService = {
			StatusBarSize = Vector2.zero,
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, { localeTables = { ["en-us"] = { Avatar = "Avatar" } } })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Avatar" },
		pageOptions = {
			Avatar = {
				header = { titleKey = "Avatar" },
				chrome = {
					shouldScrollAway = true,
					shouldDisableGlobalScrollAwayTouch = true
				}
			}
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			return ChromeLayoutStoreModule
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = { hasNavBar = true },
		policy = {
			isScrollAwayEnabled = function(): boolean
				return true
			end
		}
	})
	local ScrollAwayModule = CreateScrollAwayModule({
		shell = AppShellModule,
		chrome = AppChromeModule,
		chromeLayoutOf = function()
			-- upvalues: ChromeLayoutStoreModule (copy)
			return ChromeLayoutStoreModule
		end,
		scrollSource = function()
			return nil
		end
	})
	table.insert(List, function()
		-- upvalues: ScrollAwayModule (copy), AppChromeModule (copy), AppShellModule (copy)
		ScrollAwayModule.destroy()
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		scrollAway = ScrollAwayModule,
		headerBarWidgets = {
			HeaderBarAction = HeaderBarAction,
			TitleWidget = NoTitleWidget
		}
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y) }, {
			HeaderBar = TypedReactModule.createElement(ActiveHeaderBar, {
				chromeProps = ChromeProps,
				renderers = TestChromeRenderersModule
			}),
			NavBar = TypedReactModule.createElement(AffixedChromeModule, {
				chromeProps = ChromeProps,
				navigationBar = TestChromeRenderersModule.NavigationBar,
				navigationRail = TestChromeRenderersModule.NavigationRail
			}),
			Page = TypedReactModule.createElement(DragProbe, { scrollAway = ScrollAwayModule })
		})
	})), AppChromeModule
end

DescribeFunction("useScrollAwayDrag", function()
	-- upvalues: ItFunction (copy), render (copy), v2 (ref), ExpectFunction (copy), ActFunction (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), DragProbe (copy)
	ItFunction("slides both bars out by a page's own drag", function()
		-- upvalues: render (upval), v2 (upval), ExpectFunction (upval), ActFunction (upval)
		local RenderResult, RenderResult2 = render()
		local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
		local AppBottomBarByTestId = RenderResult.getByTestId("AppBottomBar")
		local Top = RenderResult2.insetsOf(RenderResult2.activeHeaderKey(false))(false).top
		local Offset = AppBottomBarByTestId.Position.Y.Offset
		local v3 = v2
		ExpectFunction(v3).never.toBeNil()
		ExpectFunction(AppTopBarByTestId.Position.Y.Offset).toBe(0)
		ActFunction(function()
			-- upvalues: v3 (copy), Top (copy)
			v3.dragBy(-Top)
		end)
		ExpectFunction(AppTopBarByTestId.Position.Y.Offset).toBe(-Top)
		ExpectFunction(Offset < AppBottomBarByTestId.Position.Y.Offset).toBe(true)
	end)
	ItFunction("is nil without scroll-away", function()
		-- upvalues: v2 (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), DragProbe (upval), ExpectFunction (upval)
		v2 = nil
		ReactTestingLibraryModule.render(TypedReactModule.createElement(DragProbe, { scrollAway = nil }))
		ExpectFunction(v2).toBeNil()
	end)
end)