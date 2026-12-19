local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(Object)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Object.StatusBarSize.Y)
		local Connection = Object:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: Signal2 (copy), Object (copy)
			Signal2(Object.StatusBarSize.Y)
		end)
		
		return Signal, function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local SystemBarInsets = nil
local v2 = nil
local v3 = nil
local v4 = nil
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	-- upvalues: Jest (copy), Parent (copy), SystemBarInsets (ref)
	local RequireActualResult = Jest.requireActual(Parent.Adaptivity.Display.createSystemBarInsets)
	
	return function()
		-- upvalues: SystemBarInsets (upval), RequireActualResult (copy)
		if SystemBarInsets then
			return SystemBarInsets, function() end
		else
			return RequireActualResult()
		end
	end
end)
local Tbl = {}
Jest.mock(Parent.AppChrome.AppChromeAnalytics, function()
	-- upvalues: Jest (copy), Parent (copy), Tbl (copy)
	local Copy = table.clone((Jest.requireActual(Parent.AppChrome.AppChromeAnalytics)))
	
	function Copy.create()
		-- upvalues: Tbl (upval)
		local t = {}
		
		for _, value in {
			"switchTabStart",
			"switchTabEnd",
			"visibilityStart",
			"visibilityEnd",
			"placement"
		} do
			t[value] = function(...)
				-- upvalues: Tbl (upval), value (copy)
				table.insert(Tbl, { value, ... })
			end
		end
		return t
	end
	
	return Copy
end)
AfterEachFunction(function()
	-- upvalues: Tbl (copy)
	table.clear(Tbl)
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local NavigationTelemetryModule = require(Parent.AppShell.Generated.NavigationTelemetry)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local UsePreferredTextSizeModule = require(Parent.Adaptivity.View.React.usePreferredTextSize)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local FindOverflowModule = require(Parent.Dev.LayoutCoreDev.findOverflow)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local InstallFunction = v1.install
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local ActFunction = ReactTestingLibraryModule.act
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local v5 = nil

local function buttonClicks()
	-- upvalues: v5 (ref), NavigationTelemetryModule (copy)
	local List = {}
	
	for _, value in v5.recorded.telemetry do
		if value.config.eventName == NavigationTelemetryModule.eventNames.buttonClick then
			local ButtonClickHasData = assert(value.data, "buttonClick has data")
			local ButtonClickHasCustomFields = assert(ButtonClickHasData.customFields, "buttonClick has customFields")
			table.insert(List, {
				ButtonClickHasData.eventContext,
				ButtonClickHasCustomFields.btn,
				ButtonClickHasCustomFields.cstm
			})
		end
	end
	return List
end

local _Vector2 = Vector2.new(360, 700)
local _Vector2_1 = Vector2.new(700, 360)
local Flag = false
local Flag1 = false
local Flag2 = false
local Flag3 = false
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = {
	HeaderBarAction = function(p1)
		-- upvalues: TypedReactModule (copy)
		return TypedReactModule.createElement("TextLabel", {
			Text = `action:{p1.action}`,
			Size = UDim2.fromOffset(40, 40),
			TextTruncate = Enum.TextTruncate.AtEnd
		})
	end,
	TitleWidget = function(p1)
		-- upvalues: TypedReactModule (copy)
		return TypedReactModule.createElement("TextLabel", {
			Text = `widget:{p1.widget}`,
			Size = UDim2.fromOffset(40, 40)
		})
	end
}
local Tbl1 = {}

for _, value in {
	"Home.Title",
	"Chat.Title",
	"Details.Title",
	"Nav.Home",
	"Nav.Chat"
} do
	Tbl1[value] = `text:{value}`
end
local function PreferredTextSizeRoot(p1)
	-- upvalues: UsePreferredTextSizeModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		preferences = { preferredTextSize = UsePreferredTextSizeModule() }
	}, {
		Tree = TypedReactModule.createElement(TypedReactModule.Fragment, nil, p1.children)
	})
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

local NavigationBar = nil

local function render(Viewport, p1, Bumpers, p2, p3)
	-- upvalues: SystemBarInsets (ref), v2 (ref), v3 (ref), v4 (ref), Callback (copy), Tbl1 (copy), v5 (ref), AwaitFontsPreloadedModule (copy), ChromeExperimentsStateStoreModule (copy), Flag (ref), Flag1 (ref), Flag2 (ref), Flag3 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), InstallFunction (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), List (copy), config (copy), CreateTestChromeRenderersModule (copy), NavigationBar (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), PreferredTextSizeRoot (copy), ActiveHeaderBar (copy), AppBackgroundModule (copy), AffixedChromeModule (copy)
	SystemBarInsets = if p1 then p1.systemBarInsets else nil
	local v6 = v2
	v2 = nil
	local V6 = v3 or 1
	v3 = nil
	local Route = v4
	v4 = nil
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Viewport,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, { localeTables = { ["en-us"] = Tbl1 } })
	v5 = CallbackResult
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
	ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(Flag)
	ChromeExperimentsStateStoreModule.get().setIsFloatingBarEnabled(Flag1)
	ChromeExperimentsStateStoreModule.get().setIsLongNavNamesEnabled(Flag2)
	ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(Flag3)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = p3 or {
			{ route = "Home", labelKey = "Nav.Home", icon = "House" },
			{
				route = "Chat",
				labelKey = "Nav.Chat",
				icon = "SpeechBubbleAlignCenter"
			}
		},
		pageOptions = {
			Home = {
				header = { titleKey = "Home.Title", actions = { { id = "search" } } }
			},
			Chat = { header = { titleKey = "Chat.Title" } }
		},
		pages = {
			AppLayoutsModule.page("Details", {
				header = { titleKey = "Details.Title", leadingAction = "back" }
			}),
			AppLayoutsModule.page("Fullscreen", { chrome = { navBar = "hidden" } }),
			AppLayoutsModule.page("Branded", {
				header = {
					titleKey = "Details.Title",
					titleWidget = "brand",
					leadingAction = "back"
				}
			})
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(p4): boolean
			-- upvalues: Route (copy)
			return p4.route ~= Route
		end),
		display = CallbackResult2,
		input = InstallResult,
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
		headerWidgetsOf = function()
			return {
				titleWidgetWidth = function(): number
					return 0
				end
			}
		end,
		definition = {
			hasNavBar = true,
			getBadge = function(p4)
				return if p4 == "Chat" then { value = 5 } else nil
			end
		},
		safeArea = if p1 then p1.safeArea else nil
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = if p2 then nil else config,
		bumpers = Bumpers,
		scrollAway = if v6 then {
			getFooterRatio = function()
				-- upvalues: v6 (copy)
				return v6
			end,
			headerRatioOf = function()
				-- upvalues: V6 (copy)
				return function()
					-- upvalues: V6 (upval)
					return V6
				end
			end
		} else nil
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	NavigationBar = ChromeProps.chrome.backgroundFills(false).navigationBar
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(PreferredTextSizeRoot, { display = CallbackResult2 }, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(Viewport.X, Viewport.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			HeaderBar = TypedReactModule.createElement(ActiveHeaderBar, {
				chromeProps = ChromeProps,
				renderers = TestChromeRenderersModule
			}),
			AppBackground = TypedReactModule.createElement(AppBackgroundModule, { chromeProps = ChromeProps }),
			NavBar = TypedReactModule.createElement(AffixedChromeModule, {
				chromeProps = ChromeProps,
				navigationBar = TestChromeRenderersModule.NavigationBar,
				navigationRail = TestChromeRenderersModule.NavigationRail
			})
		})
	})), AppShellModule, ChromeLayoutStoreModule, CallbackResult, InstallResult
end

local function _(Frame, Frame1)
	return Frame.AbsolutePosition - Frame1.AbsolutePosition
end

DescribeFunction("top bar", function()
	-- upvalues: ItFunction (copy), render (copy), _Vector2 (copy), Callback1 (copy), ExpectFunction (copy), ActFunction (copy), v5 (ref), Callback2 (copy), buttonClicks (copy)
	ItFunction("draws the reserved top inset with the resolved title and host actions", function()
		-- upvalues: render (upval), _Vector2 (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult, _, RenderResult3 = render(_Vector2)
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppTopBarByTestId (copy), RenderResult3 (copy)
			ExpectFunction(AppTopBarByTestId.AbsoluteSize.Y).toBe(RenderResult3.getHeight(false))
		end)
		ExpectFunction(RenderResult3.getHeight(false)).toBe(76)
		ExpectFunction(AppTopBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).toEqual(Vector2.zero)
		ExpectFunction(RenderResult.getByText("text:Home.Title"):HasTag("text-heading-large")).toBe(true)
		ExpectFunction(RenderResult.getByText("action:search")).toBeDefined()
		ExpectFunction(RenderResult.queryByTestId("--foundation-header-bar--actions--back")).toBeNil()
	end)
	ItFunction("draws the app's title widget in the title's place when the header declares one", function()
		-- upvalues: render (upval), _Vector2 (upval), ExpectFunction (upval), ActFunction (upval)
		local RenderResult, RenderResult2 = render(_Vector2)
		ExpectFunction(RenderResult.queryByText("widget:brand")).toBeNil()
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Branded")
		end)
		ExpectFunction(RenderResult.getByText("widget:brand")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("text:Details.Title")).toBeNil()
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.commands.handleBackButton()
		end)
		ExpectFunction(RenderResult.getByText("text:Home.Title")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("widget:brand")).toBeNil()
	end)
	ItFunction("without app widgets, warns and reports each resolved widget once and draws the rest", function()
		-- upvalues: render (upval), _Vector2 (upval), v5 (upval), ExpectFunction (upval), ActFunction (upval)
		local List = {}
		local RenderResult, RenderResult2 = render(_Vector2, nil, nil, true)
		
		local function _()
			-- upvalues: v5 (upval), List (copy)
			for _, value in v5.takeReportedErrors() do
				table.insert(List, value)
			end
		end
		
		for _, value in v5.takeReportedErrors() do
			table.insert(List, value)
		end
		ExpectFunction(List).toEqual({
			"HeaderBar: the app action \"search\" resolved but the app passes no headerBarWidgets"
		})
		ExpectFunction(RenderResult.getByText("text:Home.Title")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("action:search")).toBeNil()
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Branded")
		end)
		
		for _, value1 in v5.takeReportedErrors() do
			table.insert(List, value1)
		end
		ExpectFunction(#List).toBe(2)
		ExpectFunction(List[2]).toBe("HeaderBar: the title widget \"brand\" resolved but the app passes no headerBarWidgets")
		ExpectFunction(RenderResult.getByTestId("--foundation-header-bar--actions--back")).toBeDefined()
	end)
	ItFunction("shows back above the stack root and pops on press", function()
		-- upvalues: render (upval), _Vector2 (upval), ActFunction (upval), ExpectFunction (upval), Callback2 (upval)
		local RenderResult, RenderResult2 = render(_Vector2)
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Details")
		end)
		ExpectFunction(RenderResult.getByText("text:Details.Title"):HasTag("text-heading-small")).toBe(true)
		Callback2((RenderResult.getByTestId("--foundation-header-bar--actions--back")))
		ExpectFunction(RenderResult.getByText("text:Home.Title")).toBeDefined()
		ExpectFunction(#RenderResult2.state.pageStack(false)).toBe(1)
	end)
	ItFunction("logs lua-apps' buttonClick btn back with the current page on the on-screen back press only", function()
		-- upvalues: render (upval), _Vector2 (upval), ActFunction (upval), ExpectFunction (upval), buttonClicks (upval), Callback2 (upval)
		local RenderResult, RenderResult2 = render(_Vector2)
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Details")
		end)
		ExpectFunction((buttonClicks())).toEqual({})
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.commands.handleBackButton()
		end)
		ExpectFunction((buttonClicks())).toEqual({})
		ActFunction(function()
			-- upvalues: RenderResult2 (copy)
			RenderResult2.navigation.navigate("Details")
		end)
		Callback2(RenderResult.getByTestId("--foundation-header-bar--actions--back"))
		ExpectFunction((buttonClicks())).toEqual({ { "Details", "back" } })
	end)
end)

local _ = function(p1, p2)
	local QueryByTestIdResult = p1.queryByTestId(`AppNavBar{p2}`)
	
	return QueryByTestIdResult ~= nil and QueryByTestIdResult.Visible
end

local _ = function(p1, p2)
	-- upvalues: ReactTestingLibraryModule (copy)
	return ReactTestingLibraryModule.within(p1).getAllByText(p2)[1]
end

local function fakeBumpers()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(true)
	
	return {
		isEnabled = Signal,
		target = function()
			return nil
		end,
		press = function(): boolean
			return false
		end
	}, Signal2
end

DescribeFunction("nav bar", function()
	-- upvalues: ItFunction (copy), render (copy), _Vector2 (copy), ExpectFunction (copy), CreateFoundationChromeMetricsModule (copy), Callback1 (copy), Callback2 (copy), _Vector2_1 (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), Tbl1 (copy), Tbl (copy), buttonClicks (copy), v4 (ref), ActFunction (copy), fakeBumpers (copy)
	ItFunction("is Foundation NavigationBar of the reserved height on touch in portrait; a press switches tabs", function()
		-- upvalues: render (upval), _Vector2 (upval), ExpectFunction (upval), CreateFoundationChromeMetricsModule (upval), Callback1 (upval), Callback2 (upval)
		local RenderResult, RenderResult2, RenderResult3, RenderResult4 = render(_Vector2)
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppBottomBarByTestId = RenderResult.getByTestId("AppBottomBar")
		local AppNavigationBarByTestId = RenderResult.getByTestId("AppNavigationBar")
		ExpectFunction(RenderResult3.getBottomInset(false)).toBe(CreateFoundationChromeMetricsModule(RenderResult4.getDisplayStore()).navigationBarHeight(false, false))
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppBottomBarByTestId (copy), RootByTestId (copy), _Vector2 (upval), RenderResult3 (copy), AppNavigationBarByTestId (copy)
			ExpectFunction((AppBottomBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y - RenderResult3.getBottomInset(false))
			ExpectFunction(AppBottomBarByTestId.AbsoluteSize.Y).toBe(RenderResult3.getBottomInset(false))
			ExpectFunction(AppNavigationBarByTestId.AbsoluteSize.Y > 0).toBe(true)
			ExpectFunction(RenderResult3.getBottomInset(false) - AppNavigationBarByTestId.AbsoluteSize.Y <= 1).toBe(true)
		end)
		local AppNavBarBottom = RenderResult.queryByTestId("AppNavBarBottom")
		ExpectFunction(AppNavBarBottom ~= nil and AppNavBarBottom.Visible).toBe(true)
		local AppNavBarRail = RenderResult.queryByTestId("AppNavBarRail")
		ExpectFunction(AppNavBarRail ~= nil and AppNavBarRail.Visible).toBe(false)
		Callback2(RenderResult.getByTestId("AppNavigationBar--item-Chat"))
		ExpectFunction(RenderResult2.state.pageStack(false)[1].name).toBe("Chat")
		ExpectFunction(RenderResult.getByText("text:Chat.Title")).toBeDefined()
	end)
	ItFunction("is the rail of the reserved width in landscape, with the top bar beside it", function()
		-- upvalues: render (upval), _Vector2_1 (upval), ExpectFunction (upval), Callback1 (upval), Callback2 (upval)
		local RenderResult, RenderResult2, RenderResult3 = render(_Vector2_1)
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppNavRailByTestId = RenderResult.getByTestId("AppNavRail")
		local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
		ExpectFunction(RenderResult3.getLeftInset(false)).toBe(72)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppNavRailByTestId (copy), RenderResult3 (copy), RenderResult (copy), AppTopBarByTestId (copy), RootByTestId (copy)
			ExpectFunction(AppNavRailByTestId.AbsoluteSize.X).toBe(RenderResult3.getLeftInset(false))
			ExpectFunction(RenderResult.getByTestId("AppNavigationRail").AbsoluteSize.X).toBe(72)
			ExpectFunction((AppTopBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).X).toBe(RenderResult3.getLeftInset(false))
		end)
		local AppNavBarRail = RenderResult.queryByTestId("AppNavBarRail")
		ExpectFunction(AppNavBarRail ~= nil and AppNavBarRail.Visible).toBe(true)
		local AppNavBarBottom = RenderResult.queryByTestId("AppNavBarBottom")
		ExpectFunction(AppNavBarBottom ~= nil and AppNavBarBottom.Visible).toBe(false)
		Callback2(RenderResult.getByTestId("AppNavigationRail--item-Chat--row"))
		ExpectFunction(RenderResult2.state.pageStack(false)[1].name).toBe("Chat")
	end)
	ItFunction("draws a secondary entry in the rail's footer items, still selectable, and in order on the bottom bar", function()
		-- upvalues: render (upval), _Vector2_1 (upval), ExpectFunction (upval), Callback2 (upval), _Vector2 (upval)
		local list = {
			{ route = "Home", labelKey = "Nav.Home", icon = "House" },
			{
				route = "Chat",
				labelKey = "Nav.Chat",
				icon = "SpeechBubbleAlignCenter",
				secondary = true
			}
		}
		local RenderResult, RenderResult2 = render(_Vector2_1, nil, nil, nil, list)
		local AppNavigationRailItemsByTestId = RenderResult.getByTestId("AppNavigationRail--items")
		local AppNavigationRailItemChatRowByTestId = RenderResult.getByTestId("AppNavigationRail--item-Chat--row")
		ExpectFunction(AppNavigationRailItemChatRowByTestId:IsDescendantOf((RenderResult.getByTestId("AppNavigationRail--footer-items")))).toBe(true)
		ExpectFunction(AppNavigationRailItemChatRowByTestId:IsDescendantOf(AppNavigationRailItemsByTestId)).toBe(false)
		ExpectFunction(RenderResult.getByTestId("AppNavigationRail--item-Home--row"):IsDescendantOf(AppNavigationRailItemsByTestId)).toBe(true)
		Callback2(AppNavigationRailItemChatRowByTestId)
		ExpectFunction(RenderResult2.state.pageStack(false)[1].name).toBe("Chat")
		ExpectFunction(RenderResult.getByTestId("AppNavigationRail--item-Chat--icon").FontFace.Weight).never.toBe(RenderResult.getByTestId("AppNavigationRail--item-Home--icon").FontFace.Weight)
		local RenderResult1 = render(_Vector2, nil, nil, nil, list)
		ExpectFunction(RenderResult1.queryByTestId("AppNavigationBar--item-Home")).never.toBeNil()
		ExpectFunction(RenderResult1.queryByTestId("AppNavigationBar--item-Chat")).never.toBeNil()
	end)
	
	for _, value in {
		{
			name = "bottom bar",
			prefix = "AppNavigationBar",
			viewport = _Vector2
		},
		{
			name = "rail",
			prefix = "AppNavigationRail",
			viewport = _Vector2_1
		}
	} do
		ItFunction(`{value.name}: each tab draws its IconName icon, filled when active, and its label`, function()
			-- upvalues: render (upval), value (copy), ExpectFunction (upval), FoundationModule (upval), ReactTestingLibraryModule (upval)
			local RenderResult = render(value.viewport)
			local ByTestId = RenderResult.getByTestId(`{value.prefix}--item-Home--icon`)
			local ByTestId1 = RenderResult.getByTestId(`{value.prefix}--item-Chat--icon`)
			ExpectFunction(ByTestId.Text).toBe(FoundationModule.Enums.IconName.House)
			ExpectFunction(ByTestId1.Text).toBe(FoundationModule.Enums.IconName.SpeechBubbleAlignCenter)
			ExpectFunction(ByTestId.FontFace.Weight).never.toBe(ByTestId1.FontFace.Weight)
			ExpectFunction(ReactTestingLibraryModule.within((RenderResult.getByTestId(`{value.prefix}--item-Home`))).getAllByText("text:Nav.Home")[1]).toBeDefined()
		end)
		ItFunction(`{value.name}: a 40-character label stays on one line inside its item, cut off`, function()
			-- upvalues: Tbl1 (upval), render (upval), value (copy), ReactTestingLibraryModule (upval), Callback1 (upval), ExpectFunction (upval)
			local NavChat = Tbl1["Nav.Chat"]
			Tbl1["Nav.Chat"] = string.rep("Wide", 10)
			Tbl1["Nav.Chat"] = NavChat
			local ByTestId = render(value.viewport).getByTestId(`{value.prefix}--item-Chat`)
			local AllByTextEntry = ReactTestingLibraryModule.within(ByTestId).getAllByText((string.rep("Wide", 10)))[1]
			Callback1(function()
				-- upvalues: ExpectFunction (upval), AllByTextEntry (copy), ByTestId (copy)
				ExpectFunction(AllByTextEntry:HasTag("text-truncate-end")).toBe(true)
				ExpectFunction(AllByTextEntry.TextWrapped).toBe(false)
				ExpectFunction(ByTestId.AbsolutePosition.X <= AllByTextEntry.AbsolutePosition.X).toBe(true)
				ExpectFunction(AllByTextEntry.AbsolutePosition.X + AllByTextEntry.AbsoluteSize.X <= ByTestId.AbsolutePosition.X + ByTestId.AbsoluteSize.X).toBe(true)
				ExpectFunction(AllByTextEntry.AbsoluteSize.Y < 2 * AllByTextEntry.TextSize).toBe(true)
			end)
		end)
		ItFunction(`{value.name}: a positive badge is a count indicator on the tab`, function()
			-- upvalues: render (upval), value (copy), ExpectFunction (upval), ReactTestingLibraryModule (upval)
			ExpectFunction(ReactTestingLibraryModule.within((render(value.viewport).getByTestId(`{value.prefix}--item-Chat`))).getAllByText("5")[1].Text).toBe("5")
		end)
	end
	ItFunction("logs lua-apps' BottomBarButton buttonClick and the switch-tab start on a press, its end on the draw", function()
		-- upvalues: render (upval), _Vector2 (upval), Tbl (upval), Callback2 (upval), ExpectFunction (upval), buttonClicks (upval)
		local RenderResult = render(_Vector2)
		table.clear(Tbl)
		Callback2(RenderResult.getByTestId("AppNavigationBar--item-Chat"))
		ExpectFunction((buttonClicks())).toEqual({ { "BottomBarButton", "Chat", "Home" } })
		ExpectFunction(Tbl).toEqual({
			{ "switchTabStart", "Home", "Chat" },
			{ "switchTabEnd", "Chat" }
		})
		table.clear(Tbl)
		Callback2(RenderResult.getByTestId("AppNavigationBar--item-Chat"))
		ExpectFunction(buttonClicks()[2]).toEqual({ "BottomBarButton", "Chat", "Chat" })
		ExpectFunction(Tbl).toEqual({})
	end)
	ItFunction("navigates on a press with no tab selected and logs no buttonClick or switch-tab start", function()
		-- upvalues: v4 (upval), render (upval), _Vector2 (upval), Tbl (upval), Callback2 (upval), ExpectFunction (upval), buttonClicks (upval)
		v4 = "Home"
		local RenderResult, RenderResult2 = render(_Vector2)
		table.clear(Tbl)
		Callback2(RenderResult.getByTestId("AppNavigationBar--item-Chat"))
		ExpectFunction(RenderResult2.state.pageStack(false)[1].name).toBe("Chat")
		ExpectFunction((buttonClicks())).toEqual({})
		
		for _, value in Tbl do
			ExpectFunction(value[1] ~= "switchTabStart").toBe(true)
		end
	end)
	ItFunction("logs the drawn placement", function()
		-- upvalues: render (upval), _Vector2 (upval), ExpectFunction (upval), Tbl (upval)
		render(_Vector2)
		ExpectFunction(Tbl).toEqual({ { "placement", "bottom" }, { "switchTabEnd", "Home" } })
	end)
	ItFunction("starts each visibility change at the change and ends it after the render that draws it", function()
		-- upvalues: render (upval), _Vector2 (upval), Tbl (upval), ActFunction (upval), ExpectFunction (upval)
		local _, RenderResult2 = render(_Vector2)
		
		for _, value in { "Fullscreen", "back", "Fullscreen" } do
			table.clear(Tbl)
			ActFunction(function()
				-- upvalues: value (copy), RenderResult2 (copy), ExpectFunction (upval), Tbl (upval)
				if value == "back" then
					RenderResult2.navigation.goBack()
				else
					RenderResult2.navigation.navigate(value)
				end
				ExpectFunction(Tbl).toEqual({ { "visibilityStart", value == "back" } })
			end)
			ExpectFunction(Tbl).toEqual({
				{ "visibilityStart", value == "back" },
				{ "visibilityEnd", value == "back" }
			})
		end
	end)
	ItFunction("shows bumper hints on the rail only with bumpers enabled, a viewport over 600 high and Directional input", function()
		-- upvalues: fakeBumpers (upval), render (upval), ActFunction (upval), ExpectFunction (upval), Callback1 (upval), FoundationModule (upval)
		local FakeBumpersResult, FakeBumpersResult2 = fakeBumpers()
		local RenderResult, _, _, _, RenderResult5 = render(Vector2.new(1200, 800), nil, FakeBumpersResult)
		local AppNavRailBumperHintLeftByTestId = RenderResult.getByTestId("AppNavRailBumperHintLeft")
		local AppNavRailBumperHintRightByTestId = RenderResult.getByTestId("AppNavRailBumperHintRight")
		
		local function hints()
			-- upvalues: RenderResult (copy)
			local List = {}
			
			for _, value in { "Left", "Right" } do
				local ByTestId = RenderResult.getByTestId(`AppNavRailBumperHint{value}--icon`)
				table.insert(List, RenderResult.getByTestId(`AppNavRail{value}HintSlot`).Visible and ByTestId.Visible)
			end
			return List
		end
		
		ActFunction(function()
			-- upvalues: RenderResult5 (copy)
			RenderResult5.setPreferredInput("Directional")
		end)
		ExpectFunction((hints())).toEqual({ true, true })
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), AppNavRailBumperHintLeftByTestId (copy), AppNavRailBumperHintRightByTestId (copy)
			local AppNavigationRailItemHomeByTestId = RenderResult.getByTestId("AppNavigationRail--item-Home")
			ExpectFunction(AppNavRailBumperHintLeftByTestId.AbsolutePosition.Y < AppNavigationRailItemHomeByTestId.AbsolutePosition.Y).toBe(true)
			ExpectFunction(AppNavigationRailItemHomeByTestId.AbsolutePosition.Y < AppNavRailBumperHintRightByTestId.AbsolutePosition.Y).toBe(true)
		end)
		ExpectFunction(RenderResult.getByTestId("AppNavRailBumperHintLeft--icon").Text).toBe(FoundationModule.Enums.IconName.XboxLb)
		ActFunction(function()
			-- upvalues: RenderResult5 (copy)
			RenderResult5.setPreferredInput("Pointer")
		end)
		ExpectFunction((hints())).toEqual({ false, false })
		ActFunction(function()
			-- upvalues: RenderResult5 (copy), FakeBumpersResult2 (copy)
			RenderResult5.setPreferredInput("Directional")
			FakeBumpersResult2(false)
		end)
		ExpectFunction((hints())).toEqual({ false, false })
	end)
	ItFunction("shows no bumper hints on a viewport 600 high or less, or without bumpers", function()
		-- upvalues: fakeBumpers (upval), render (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult, _, _, _, RenderResult5 = render(Vector2.new(1200, 600), nil, (fakeBumpers()))
		ActFunction(function()
			-- upvalues: RenderResult5 (copy)
			RenderResult5.setPreferredInput("Directional")
		end)
		ExpectFunction(RenderResult.getByTestId("AppNavRailLeftHintSlot").Visible).toBe(false)
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(render(Vector2.new(1200, 800)).queryByTestId("AppNavRailBumperHintLeft")).toBeNil()
	end)
end)

local _ = function(p1)
	return { p1.getByTestId("AppNavigationBar--item-Chat--status") }
end

DescribeFunction("at the largest preferred text size", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), SetTestPreferredTextSizeModule (copy), List (copy), render (copy), _Vector2 (copy), WaitForLayoutModule (copy), ExpectFunction (copy), FindOverflowModule (copy), FindLayoutShiftModule (copy), _Vector2_1 (copy), TokenScaleAtPreferenceModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("reserves the measured Foundation NavigationBar and nothing in the bar overflows in portrait", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), List (upval), render (upval), _Vector2 (upval), WaitForLayoutModule (upval), ExpectFunction (upval), FindOverflowModule (upval)
		table.insert(List, (SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)))
		local RenderResult, _, RenderResult3 = render(_Vector2)
		local AppNavBarBottomByTestId = RenderResult.getByTestId("AppNavBarBottom")
		local AppNavigationBarByTestId = RenderResult.getByTestId("AppNavigationBar")
		WaitForLayoutModule((RenderResult.getByTestId("Root")))
		local BottomInsetDelta = RenderResult3.getBottomInset(false) - AppNavigationBarByTestId.AbsoluteSize.Y
		ExpectFunction(BottomInsetDelta >= 0 and BottomInsetDelta <= 1).toBe(true)
		ExpectFunction(FindOverflowModule(AppNavBarBottomByTestId, {
			exempt = {
				RenderResult.getByTestId("AppNavigationBar--item-Chat--status")
			}
		})).toEqual({})
	end)
	ItFunction("keeps the chrome's first frame, the HeaderBar's rows included, its settled frame at every width", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), render (upval)
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: ReactTestingLibraryModule (upval), render (upval)
			ReactTestingLibraryModule.cleanup()
			
			return (render(Vector2.new(X, 700)).getByTestId("Root"))
		end, {
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
	ItFunction("draws the rail, and the top bar overflows nothing, in landscape", function()
		-- upvalues: SetTestPreferredTextSizeModule (upval), List (upval), render (upval), _Vector2_1 (upval), WaitForLayoutModule (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval), FindOverflowModule (upval)
		table.insert(List, (SetTestPreferredTextSizeModule(Enum.PreferredTextSize.Largest)))
		local RenderResult = render(_Vector2_1)
		WaitForLayoutModule((RenderResult.getByTestId("Root")))
		local AppNavBarRail = RenderResult.queryByTestId("AppNavBarRail")
		ExpectFunction(AppNavBarRail ~= nil and AppNavBarRail.Visible).toBe(true)
		local ScaledKenScaleAtPreferenceModule = 4 * TokenScaleAtPreferenceModule(1)
		local List1 = {}
		
		for _, value in FindOverflowModule(RenderResult.getByTestId("AppTopBar"), {}) do
			local Largest = math.max(value.parentRect.Min.X - value.rect.Min.X, value.rect.Max.X - value.parentRect.Max.X, value.parentRect.Min.Y - value.rect.Min.Y, value.rect.Max.Y - value.parentRect.Max.Y)
			
			if value.kind ~= "overflow" or (string.match(value.path, "/HeaderBar/Content/Content$") == nil or Largest ~= ScaledKenScaleAtPreferenceModule) then
				table.insert(List1, value)
			end
		end
		ExpectFunction(List1).toEqual({})
	end)
end)
DescribeFunction("expanded rail", function()
	-- upvalues: AfterEachFunction (copy), Flag (ref), Flag2 (ref), ReactTestingLibraryModule (copy), Tbl1 (copy), render (copy), Callback1 (copy), ExpectFunction (copy), ItFunction (copy), ChromeExperimentsStateStoreModule (copy), FindLayoutShiftModule (copy)
	local _Vector2 = Vector2.new(1280, 720)
	local _Vector2_1 = Vector2.new(1000, 700)
	AfterEachFunction(function()
		-- upvalues: Flag (upval), Flag2 (upval)
		Flag = false
		Flag2 = false
	end)
	
	local function railAt(Viewport, p1)
		-- upvalues: ReactTestingLibraryModule (upval), Tbl1 (upval), render (upval), Callback1 (upval), ExpectFunction (upval)
		ReactTestingLibraryModule.cleanup()
		local Copy = table.clone(Tbl1)
		local P22 = p1 or {}
		for i, value in P22 do
			Tbl1[i] = value
		end
		local RenderResult, _, RenderResult3 = render(Viewport)
		table.clear(Tbl1)
		
		for i1, value1 in Copy do
			Tbl1[i1] = value1
		end
		local LeftInset = RenderResult3.getLeftInset(false)
		local X = 0
		local X1 = 0
		Callback1(function()
			-- upvalues: RenderResult (copy), X (ref), X1 (ref), ExpectFunction (upval), LeftInset (copy)
			X = RenderResult.getByTestId("AppNavigationRail").AbsoluteSize.X
			X1 = (RenderResult.getByTestId("AppTopBar").AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).X
			ExpectFunction(X).toBe(LeftInset)
		end)
		
		return LeftInset, X, X1
	end
	
	ItFunction("expands past Medium width when a label does not fit its caption, with the experiment on", function()
		-- upvalues: Flag (upval), railAt (copy), _Vector2 (copy), ExpectFunction (upval)
		Flag = true
		local RailAtResult, RailAtResult2, RailAtResult3 = railAt(_Vector2)
		ExpectFunction(RailAtResult).toBe(256)
		ExpectFunction(RailAtResult2).toBe(256)
		ExpectFunction(RailAtResult3).toBe(256)
	end)
	ItFunction("stays collapsed at Medium width", function()
		-- upvalues: Flag (upval), ExpectFunction (upval), railAt (copy), _Vector2_1 (copy)
		Flag = true
		ExpectFunction((railAt(_Vector2_1))).toBe(72)
	end)
	ItFunction("stays collapsed when every label fits its caption", function()
		-- upvalues: Flag (upval), ExpectFunction (upval), railAt (copy), _Vector2 (copy)
		Flag = true
		ExpectFunction((railAt(_Vector2, { ["Nav.Home"] = "Home", ["Nav.Chat"] = "Chat" }))).toBe(72)
	end)
	ItFunction("expands with labels that fit their caption when Long Nav Names is on", function()
		-- upvalues: Flag (upval), Flag2 (upval), railAt (copy), _Vector2 (copy), ExpectFunction (upval)
		Flag = true
		Flag2 = true
		local RailAtResult, RailAtResult2 = railAt(_Vector2, { ["Nav.Home"] = "Home", ["Nav.Chat"] = "Chat" })
		ExpectFunction(RailAtResult).toBe(256)
		ExpectFunction(RailAtResult2).toBe(256)
	end)
	ItFunction("draws the nav labels with the long suffix only while Long Nav Names is on", function()
		-- upvalues: render (upval), _Vector2 (copy), ChromeExperimentsStateStoreModule (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(_Vector2)
		local GetResult = ChromeExperimentsStateStoreModule.get()
		
		local function _(p2): number
			-- upvalues: RenderResult (copy)
			return #RenderResult.queryAllByText(p2)
		end
		
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home")).toBeGreaterThan(0)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home with a long debug name")).toBe(0)
		end)
		GetResult.setIsLongNavNamesEnabled(true)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home with a long debug name")).toBeGreaterThan(0)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home")).toBe(0)
		end)
		GetResult.setIsLongNavNamesEnabled(false)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home")).toBeGreaterThan(0)
			ExpectFunction(#RenderResult.queryAllByText("text:Nav.Home with a long debug name")).toBe(0)
		end)
	end)
	ItFunction("stays collapsed with the experiment off", function()
		-- upvalues: ExpectFunction (upval), railAt (copy), _Vector2 (copy)
		ExpectFunction((railAt(_Vector2))).toBe(72)
	end)
	ItFunction("keeps Foundation's rail across a live flip, the container at the new width at once", function()
		-- upvalues: render (upval), _Vector2 (copy), Callback1 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), ChromeExperimentsStateStoreModule (upval)
		local RenderResult = render(_Vector2)
		local AppNavigationRailByTestId = RenderResult.getByTestId("AppNavigationRail")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppNavigationRailByTestId (copy)
			ExpectFunction(AppNavigationRailByTestId.AbsoluteSize.X).toBe(72)
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), AppNavigationRailByTestId (copy)
			ExpectFunction(RenderResult.getByTestId("AppNavRail").AbsoluteSize.X).toBe(256)
			ExpectFunction(RenderResult.getByTestId("AppNavigationRail")).toBe(AppNavigationRailByTestId)
		end)
	end)
	ItFunction("keeps the chrome's first frame its settled frame, expanded and collapsed", function()
		-- upvalues: Flag (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), render (upval), _Vector2_1 (copy), _Vector2 (copy)
		Flag = true
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: ReactTestingLibraryModule (upval), render (upval)
			ReactTestingLibraryModule.cleanup()
			
			return (render(Vector2.new(X, 700)).getByTestId("Root"))
		end, {
			widths = { _Vector2_1.X, _Vector2.X },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
end)
DescribeFunction("floating bar", function()
	-- upvalues: AfterEachFunction (copy), Flag1 (ref), ItFunction (copy), render (copy), _Vector2 (copy), CreateFoundationChromeMetricsModule (copy), ExpectFunction (copy), Callback1 (copy), FindLayoutShiftModule (copy), ReactTestingLibraryModule (copy)
	AfterEachFunction(function()
		-- upvalues: Flag1 (upval)
		Flag1 = false
	end)
	ItFunction("draws Foundation's capsule inside the bottom inset, with no bar fill around it", function()
		-- upvalues: Flag1 (upval), render (upval), _Vector2 (upval), CreateFoundationChromeMetricsModule (upval), ExpectFunction (upval), Callback1 (upval)
		Flag1 = true
		local RenderResult, _, RenderResult3, RenderResult4 = render(_Vector2)
		local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(RenderResult4.getDisplayStore())
		local BottomInset = RenderResult3.getBottomInset(false)
		ExpectFunction(BottomInset).toBe(FoundationChromeMetricsModule.navigationBarHeight(true, false))
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2 (upval), BottomInset (copy)
			local RootByTestId = RenderResult.getByTestId("Root")
			local AppBottomBarByTestId = RenderResult.getByTestId("AppBottomBar")
			local AppNavigationBarCapsuleByTestId = RenderResult.getByTestId("AppNavigationBar--capsule")
			ExpectFunction((AppBottomBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y - BottomInset)
			ExpectFunction(AppBottomBarByTestId.BackgroundTransparency).toBe(1)
			local NewY = (AppNavigationBarCapsuleByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y + AppNavigationBarCapsuleByTestId.AbsoluteSize.Y
			ExpectFunction(AppNavigationBarCapsuleByTestId.AbsoluteSize.Y > 0).toBe(true)
			ExpectFunction(NewY <= _Vector2.Y).toBe(true)
			ExpectFunction(math.abs((AppNavigationBarCapsuleByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y - (_Vector2.Y - BottomInset)) <= 1).toBe(true)
		end)
	end)
	ItFunction("keeps the chrome's first frame its settled frame, bar and rail", function()
		-- upvalues: Flag1 (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), render (upval)
		Flag1 = true
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: ReactTestingLibraryModule (upval), render (upval)
			ReactTestingLibraryModule.cleanup()
			
			return (render(Vector2.new(X, 700)).getByTestId("Root"))
		end, {
			widths = { 360, 1280 },
			act = ReactTestingLibraryModule.act
		})).toEqual({})
	end)
end)
DescribeFunction("behind the insets", function()
	-- upvalues: SignalsModule (copy), ItFunction (copy), render (copy), _Vector2 (copy), Callback1 (copy), ExpectFunction (copy), v2 (ref), v3 (ref), DescribeFunction (copy), AfterEachFunction (copy), Flag3 (ref), Flag1 (ref), _Vector2_1 (copy), NavigationBar (ref)
	local function notch()
		-- upvalues: SignalsModule (upval)
		return {
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 47,
				right = 0,
				bottom = 34,
				coreUiTop = 0
			}),
			systemBarInsets = SignalsModule.createSignal({ bottom = 34, right = 0 })
		}
	end
	
	ItFunction("paints the app surface over the device insets from the screen corner", function()
		-- upvalues: render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(_Vector2, (notch()))
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppInsetBackgroundByTestId = RenderResult.getByTestId("AppInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppInsetBackgroundByTestId (copy), _Vector2 (upval)
			ExpectFunction(AppInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, _Vector2.Y + 47 + 34))
		end)
		ExpectFunction(AppInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).toEqual(Vector2.new(0, -47))
	end)
	ItFunction("fills the bottom inset under the bottom bar with the nav bar color", function()
		-- upvalues: render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(_Vector2, (notch()))
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppBottomInsetBackgroundByTestId = RenderResult.getByTestId("AppBottomInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy), _Vector2 (upval)
			ExpectFunction(AppBottomInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 36))
		end)
		ExpectFunction((AppBottomInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y - 2)
	end)
	
	for _, value in { 1, 0.5 } do
		ItFunction(`overlaps the bar's bottom edge by 2 px under the bar at footer ratio {value}`, function()
			-- upvalues: v2 (upval), value (copy), render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
			v2 = value
			local RenderResult = render(_Vector2, (notch()))
			local RootByTestId = RenderResult.getByTestId("Root")
			local AppBottomInsetBackgroundByTestId = RenderResult.getByTestId("AppBottomInsetBackground")
			local AppBottomBarByTestId = RenderResult.getByTestId("AppBottomBar")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy), _Vector2 (upval)
				ExpectFunction(AppBottomInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 36))
			end)
			local Y: number = AppBottomBarByTestId.AbsoluteSize.Y
			ExpectFunction((AppBottomBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y + Y).toBe(_Vector2.Y + (1 - value) * (Y + 34))
			ExpectFunction(AppBottomInsetBackgroundByTestId.ZIndex < AppBottomBarByTestId.ZIndex).toBe(true)
			ExpectFunction((AppBottomInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y - 2)
		end)
	end
	ItFunction("adds no overlap at footer ratio 0: the bar is fully below the screen, its inset strip included", function()
		-- upvalues: v2 (upval), render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
		v2 = 0
		local RenderResult = render(_Vector2, (notch()))
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppBottomInsetBackgroundByTestId = RenderResult.getByTestId("AppBottomInsetBackground")
		local AppBottomBarByTestId = RenderResult.getByTestId("AppBottomBar")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy), _Vector2 (upval)
			ExpectFunction(AppBottomInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 34))
		end)
		ExpectFunction((AppBottomInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y)
		ExpectFunction((AppBottomBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y + 34)
	end)
	
	for _, value1 in { 0, 0.5 } do
		ItFunction(`covers the device top inset over the scrolled-away top bar at header ratio {value1}`, function()
			-- upvalues: v2 (upval), v3 (upval), value1 (copy), render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
			v2 = 1
			v3 = value1
			local RenderResult = render(_Vector2, (notch()))
			local RootByTestId = RenderResult.getByTestId("Root")
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			local HeaderTopInsetCoverByTestId = RenderResult.getByTestId("HeaderTopInsetCover")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), HeaderTopInsetCoverByTestId (copy), _Vector2 (upval)
				ExpectFunction(HeaderTopInsetCoverByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 47))
			end)
			ExpectFunction(HeaderTopInsetCoverByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).toEqual(Vector2.new(0, -47))
			
			if value1 == 0 then
				ExpectFunction((AppTopBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y + AppTopBarByTestId.AbsoluteSize.Y).toBe(0)
				ExpectFunction((AppTopBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y < -47).toBe(true)
				ExpectFunction(HeaderTopInsetCoverByTestId.ZIndex > 1).toBe(true)
			end
			ExpectFunction(HeaderTopInsetCoverByTestId.BackgroundTransparency).toBe(value1)
		end)
	end
	DescribeFunction("with content under insets", function()
		-- upvalues: AfterEachFunction (upval), Flag3 (upval), ItFunction (upval), v3 (upval), render (upval), _Vector2 (upval), notch (copy), ExpectFunction (upval), v2 (upval), Callback1 (upval)
		AfterEachFunction(function()
			-- upvalues: Flag3 (upval)
			Flag3 = false
		end)
		ItFunction("draws no top inset cover over the scrolled-away top bar", function()
			-- upvalues: Flag3 (upval), v3 (upval), render (upval), _Vector2 (upval), notch (upval), ExpectFunction (upval)
			Flag3 = true
			v3 = 0
			ExpectFunction(render(_Vector2, (notch())).queryByTestId("HeaderTopInsetCover")).toBe(nil)
		end)
		ItFunction("hides the scrolled-away top bar above the screen's top, not behind the clear notch strip", function()
			-- upvalues: Flag3 (upval), v2 (upval), v3 (upval), render (upval), _Vector2 (upval), notch (upval), Callback1 (upval), ExpectFunction (upval)
			Flag3 = true
			v2 = 1
			v3 = 0
			local RenderResult = render(_Vector2, (notch()))
			local RootByTestId = RenderResult.getByTestId("Root")
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), AppTopBarByTestId (copy), RootByTestId (copy)
				ExpectFunction((AppTopBarByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y + AppTopBarByTestId.AbsoluteSize.Y).toBe(-47)
			end)
		end)
		ItFunction("leaves the hidden bar's bottom inset strip clear", function()
			-- upvalues: Flag3 (upval), v2 (upval), render (upval), _Vector2 (upval), notch (upval), Callback1 (upval), ExpectFunction (upval)
			Flag3 = true
			v2 = 0
			local AppBottomInsetBackgroundByTestId = render(_Vector2, (notch())).getByTestId("AppBottomInsetBackground")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy)
				ExpectFunction(AppBottomInsetBackgroundByTestId.BackgroundTransparency).toBe(1)
			end)
		end)
		ItFunction("keeps the strip under a shown bar the bar's fill", function()
			-- upvalues: Flag3 (upval), v2 (upval), render (upval), _Vector2 (upval), notch (upval), Callback1 (upval), ExpectFunction (upval)
			Flag3 = true
			v2 = 1
			local AppBottomInsetBackgroundByTestId = render(_Vector2, (notch())).getByTestId("AppBottomInsetBackground")
			Callback1(function()
				-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy)
				ExpectFunction(AppBottomInsetBackgroundByTestId.BackgroundTransparency < 1).toBe(true)
			end)
		end)
	end)
	ItFunction("draws no top inset cover over a shown bar's empty strip without a device top inset", function()
		-- upvalues: render (upval), _Vector2 (upval), ExpectFunction (upval)
		ExpectFunction(render(_Vector2).queryByTestId("HeaderTopInsetCover")).toBe(nil)
	end)
	ItFunction("adds no overlap under the floating capsule: it has no fill to cover it, so the strip abuts the page's end", function()
		-- upvalues: Flag1 (upval), v2 (upval), render (upval), _Vector2 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval)
		Flag1 = true
		v2 = 1
		local RenderResult = render(_Vector2, (notch()))
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppBottomInsetBackgroundByTestId = RenderResult.getByTestId("AppBottomInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppBottomInsetBackgroundByTestId (copy), _Vector2 (upval)
			ExpectFunction(AppBottomInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 34))
		end)
		ExpectFunction((AppBottomInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(_Vector2.Y)
		Flag1 = false
	end)
	ItFunction("fills the rail's top inset and draws no bottom bar fill in landscape", function()
		-- upvalues: render (upval), _Vector2_1 (upval), notch (copy), Callback1 (upval), ExpectFunction (upval), NavigationBar (upval)
		local RenderResult = render(_Vector2_1, (notch()))
		local RootByTestId = RenderResult.getByTestId("Root")
		local AppRailTopInsetBackgroundByTestId = RenderResult.getByTestId("AppRailTopInsetBackground")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), AppRailTopInsetBackgroundByTestId (copy)
			ExpectFunction(AppRailTopInsetBackgroundByTestId.AbsoluteSize).toEqual(Vector2.new(72, 47))
		end)
		ExpectFunction((AppRailTopInsetBackgroundByTestId.AbsolutePosition - RootByTestId.AbsolutePosition).Y).toBe(-47)
		local NavigationBar1 = NavigationBar
		ExpectFunction(AppRailTopInsetBackgroundByTestId.BackgroundColor3).toBe(NavigationBar1.Color3)
		ExpectFunction(AppRailTopInsetBackgroundByTestId.BackgroundTransparency).toBe(NavigationBar1.Transparency)
		ExpectFunction(RenderResult.queryByTestId("AppBottomInsetBackground")).toBe(nil)
		local AppNavBarBottom = RenderResult.queryByTestId("AppNavBarBottom")
		ExpectFunction(AppNavBarBottom ~= nil and AppNavBarBottom.Visible).toBe(false)
	end)
end)

local _ = function(p2, Key, p3)
	local v6 = p2[Key]
	
	p2[Key] = function(...)
		-- upvalues: p3 (copy), v6 (copy)
		p3()
		
		return v6(...)
	end
	
	return function()
		-- upvalues: p2 (copy), Key (copy), v6 (copy)
		p2[Key] = v6
	end
end

DescribeFunction("HeaderBar budget", function()
	-- upvalues: ItFunction (copy), SignalsReactModule (copy), render (copy), _Vector2 (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold at most 2 subscriptions (its props and one travel binding), lua-apps' ceiling", function()
		-- upvalues: SignalsReactModule (upval), render (upval), _Vector2 (upval), ExpectFunction (upval)
		local t = {}
		local Count = 0
		
		local function _(p2)
			-- upvalues: t (copy), Count (ref)
			return function()
				-- upvalues: p2 (copy), t (upval), Count (upval)
				local Flag = false
				local Flag1 = false
				local Text: string = p2
				
				for i = 3, 5 do
					local DebugInfo, DebugInfo2 = debug.info(i, "sl")
					Text ..= `{DebugInfo}:{DebugInfo2}`
				end
				for i1 = 3, 12 do
					local DebugInfo1: string = debug.info(i1, "s")
					
					if DebugInfo1 == nil then break end
					if string.match(DebugInfo1, "%.AppComposition%.") then
						Flag1 = true
					elseif string.match(DebugInfo1, "%.Components%.HeaderBar%.") then
						Flag = true
					end
				end
				if Flag and not Flag1 and not t[Text] then
					t[Text] = true
					Count += 1
				end
			end
		end
		
		local v6 = "state"
		
		local function v229()
			-- upvalues: v6 (copy), t (copy), Count (ref)
			local Flag = false
			local Flag1 = false
			local Text: string = v6
			
			for i = 3, 5 do
				local DebugInfo, DebugInfo2 = debug.info(i, "sl")
				Text ..= `{DebugInfo}:{DebugInfo2}`
			end
			for i1 = 3, 12 do
				local DebugInfo1: string = debug.info(i1, "s")
				
				if DebugInfo1 == nil then break end
				if string.match(DebugInfo1, "%.AppComposition%.") then
					Flag1 = true
				elseif string.match(DebugInfo1, "%.Components%.HeaderBar%.") then
					Flag = true
				end
			end
			if Flag and not Flag1 and not t[Text] then
				t[Text] = true
				Count += 1
			end
		end
		
		local UseSignalState = SignalsReactModule.useSignalState
		
		function SignalsReactModule.useSignalState(...)
			-- upvalues: v229 (copy), UseSignalState (copy)
			v229()
			
			return UseSignalState(...)
		end
		
		local v7 = "useSignalState"
		
		local function v232()
			-- upvalues: SignalsReactModule (copy), v7 (copy), UseSignalState (copy)
			SignalsReactModule[v7] = UseSignalState
		end
		
		local v8 = "binding"
		
		local function v234()
			-- upvalues: v8 (copy), t (copy), Count (ref)
			local Flag = false
			local Flag1 = false
			local Text: string = v8
			
			for i = 3, 5 do
				local DebugInfo, DebugInfo2 = debug.info(i, "sl")
				Text ..= `{DebugInfo}:{DebugInfo2}`
			end
			for i1 = 3, 12 do
				local DebugInfo1: string = debug.info(i1, "s")
				
				if DebugInfo1 == nil then break end
				if string.match(DebugInfo1, "%.AppComposition%.") then
					Flag1 = true
				elseif string.match(DebugInfo1, "%.Components%.HeaderBar%.") then
					Flag = true
				end
			end
			if Flag and not Flag1 and not t[Text] then
				t[Text] = true
				Count += 1
			end
		end
		
		local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
		
		function SignalsReactModule.useSignalBinding(...)
			-- upvalues: v234 (copy), UseSignalBindingFunction (copy)
			v234()
			
			return UseSignalBindingFunction(...)
		end
		
		local v9 = "useSignalBinding"
		
		local function v236()
			-- upvalues: SignalsReactModule (copy), v9 (copy), UseSignalBindingFunction (copy)
			SignalsReactModule[v9] = UseSignalBindingFunction
		end
		
		local RenderResult = render(_Vector2)
		v232()
		v236()
		ExpectFunction(RenderResult.getByTestId("AppTopBar")).toBeDefined()
		ExpectFunction(Count).toBeLessThanOrEqual(2)
	end)
end)