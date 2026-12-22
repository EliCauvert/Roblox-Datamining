local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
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
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	local config = { bottom = 0, right = 0 }
	
	return function()
		-- upvalues: config (copy)
		return function()
			-- upvalues: config (upval)
			return config
		end, function() end
	end
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local Callback2 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local _Vector2 = Vector2.new(360, 700)
local _Vector2_1 = Vector2.new(700, 360)

local function _(p1): number
	return (if p1.X <= 600 then 56 else 64) + 20
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local _ = function(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local Tbl = {}

local _ = function(p1)
	-- upvalues: TypedReactModule (copy), Tbl (copy)
	return function()
		-- upvalues: TypedReactModule (upval), Tbl (upval), p1 (copy)
		return TypedReactModule.createElement("TextButton", {
			Text = "",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			[TypedReactModule.Event.Activated] = function()
				-- upvalues: Tbl (upval), p1 (upval)
				Tbl[p1] = (Tbl[p1] or 0) + 1
			end,
			[TypedReactModule.Tag] = `data-testid={p1}`
		})
	end
end

local v1 = "FakeHeaderBelowRow"

local function HeaderBelowRow()
	-- upvalues: TypedReactModule (copy), Tbl (copy), v1 (copy)
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Tbl (upval), v1 (upval)
			Tbl[v1] = (Tbl[v1] or 0) + 1
		end,
		[TypedReactModule.Tag] = `data-testid={v1}`
	})
end

local v2 = "FakeViews"

local function Subtab()
	-- upvalues: TypedReactModule (copy), Tbl (copy), v2 (copy)
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Tbl (upval), v2 (upval)
			Tbl[v2] = (Tbl[v2] or 0) + 1
		end,
		[TypedReactModule.Tag] = `data-testid={v2}`
	})
end

local v3 = "FakeScreenTop"

local function ScreenTop()
	-- upvalues: TypedReactModule (copy), Tbl (copy), v3 (copy)
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Tbl (upval), v3 (upval)
			Tbl[v3] = (Tbl[v3] or 0) + 1
		end,
		[TypedReactModule.Tag] = `data-testid={v3}`
	})
end

local v4 = "FakeNavigationTrailing"

local function NavigationTrailing()
	-- upvalues: TypedReactModule (copy), Tbl (copy), v4 (copy)
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Tbl (upval), v4 (upval)
			Tbl[v4] = (Tbl[v4] or 0) + 1
		end,
		[TypedReactModule.Tag] = `data-testid={v4}`
	})
end

local v5 = "FakeNavigationLeading"

local function NavigationLeading()
	-- upvalues: TypedReactModule (copy), Tbl (copy), v5 (copy)
	return TypedReactModule.createElement("TextButton", {
		Text = "",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Event.Activated] = function()
			-- upvalues: Tbl (upval), v5 (upval)
			Tbl[v5] = (Tbl[v5] or 0) + 1
		end,
		[TypedReactModule.Tag] = `data-testid={v5}`
	})
end

local v6 = "FakeScreenBottom"
local ContributionRenderers = {
	headerBelowRow = HeaderBelowRow,
	subtab = Subtab,
	screenTop = ScreenTop,
	navigationTrailing = NavigationTrailing,
	navigationLeading = NavigationLeading,
	screenBottom = function()
		-- upvalues: TypedReactModule (copy), Tbl (copy), v6 (copy)
		return TypedReactModule.createElement("TextButton", {
			Text = "",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			[TypedReactModule.Event.Activated] = function()
				-- upvalues: Tbl (upval), v6 (upval)
				Tbl[v6] = (Tbl[v6] or 0) + 1
			end,
			[TypedReactModule.Tag] = `data-testid={v6}`
		})
	end
}
local TextNames = {}

for _, value in { "Home.Title", "Chat.Title", "Nav.Home", "Nav.Chat" } do
	TextNames[value] = `text:{value}`
end
local function NoTitleWidget()
	return nil
end

local function HeaderBarAction()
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

local Top = 0
local BackgroundFills = nil
local v7 = nil

local function render(Viewport, Contributions, p1, Callback1: () -> ())
	-- upvalues: Callback (copy), TextNames (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateFoundationChromeMetricsModule (copy), v7 (ref), CreateAppChromeModule (copy), CreateVisibleTabsModule (copy), CreateChromeLayoutStoreModule (copy), Top (ref), BackgroundFills (ref), List (copy), HeaderBarAction (copy), NoTitleWidget (copy), ContributionRenderers (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AffixedChromeModule (copy), ActiveHeaderBar (copy)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Viewport,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, { localeTables = { ["en-us"] = TextNames } })
	
	if Callback1 then
		Callback1()
	end
	local config = { route = "Home", labelKey = "Nav.Home" }
	local config1 = { route = "Chat", labelKey = "Nav.Chat" }
	local config2 = { route = "Library", labelKey = "Nav.Chat" }
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = if p1 then { config, config1, config2 } else { config, config1 },
		containers = if p1 then {
			Library = {
				views = { { route = "ShelfView", labelKey = "Library.Shelf" } }
			}
		} else nil,
		pageOptions = {
			Home = { header = { titleKey = "Home.Title" } },
			Chat = { header = { titleKey = "Chat.Title" } },
			ShelfView = { header = { titleKey = "Home.Title" } }
		},
		initial = if p1 then "Library" else "Home"
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(CallbackResult2)
	v7 = FoundationChromeMetricsModule
	local config3 = {
		left = 0,
		right = 0,
		bottom = 0,
		coreUiTop = 0,
		top = Top
	}
	local AppChromeModule = CreateAppChromeModule({
		metrics = FoundationChromeMetricsModule,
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
		definition = { hasNavBar = true, contributions = Contributions },
		safeArea = function()
			-- upvalues: config3 (copy)
			return config3
		end
	})
	BackgroundFills = AppChromeModule.backgroundFills
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = {
			HeaderBarAction = HeaderBarAction,
			TitleWidget = NoTitleWidget
		},
		contributionRenderers = ContributionRenderers
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return (ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(Viewport.X, Viewport.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			Affixed = TypedReactModule.createElement(AffixedChromeModule, {
				chromeProps = ChromeProps,
				navigationBar = TestChromeRenderersModule.NavigationBar,
				navigationRail = TestChromeRenderersModule.NavigationRail
			}),
			HeaderBar = TypedReactModule.createElement(ActiveHeaderBar, {
				chromeProps = ChromeProps,
				renderers = TestChromeRenderersModule
			})
		})
	})))
end

local _ = function(p1, p2)
	local ByTestId = p1.getByTestId(p2)
	
	return ByTestId.AbsolutePosition - p1.getByTestId("Root").AbsolutePosition, ByTestId.AbsoluteSize
end

local list = {
	"FakeHeaderBelowRow", "FakeViews", "FakeScreenTop", "FakeNavigationTrailing",
	"FakeNavigationLeading", "FakeScreenBottom"
}
DescribeFunction("empty positions", function()
	-- upvalues: ItFunction (copy), _Vector2 (copy), _Vector2_1 (copy), render (copy), list (copy), ExpectFunction (copy), Callback1 (copy), ReactTestingLibraryModule (copy)
	ItFunction("draw no renderer and keep the bars' geometry", function()
		-- upvalues: _Vector2 (upval), _Vector2_1 (upval), render (upval), list (upval), ExpectFunction (upval), Callback1 (upval), ReactTestingLibraryModule (upval)
		for _, value in { _Vector2, _Vector2_1 } do
			local RenderResult = render(value, nil)
			
			for _, value1 in list do
				ExpectFunction(RenderResult.queryByTestId(value1)).toBeNil()
			end
			Callback1(function()
				-- upvalues: RenderResult (copy), ExpectFunction (upval), value (copy)
				local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
				local AbsoluteSize = AppTopBarByTestId.AbsoluteSize
				ExpectFunction((AppTopBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe(0)
				ExpectFunction(AbsoluteSize.Y).toBe((if value.X <= 600 then 56 else 64) + 20)
			end)
			ReactTestingLibraryModule.cleanup()
		end
	end)
end)
DescribeFunction("header and screen top", function()
	-- upvalues: ItFunction (copy), render (copy), _Vector2 (copy), Callback1 (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), _Vector2_1 (copy)
	ItFunction("draws headerBelowRow below the bar's row, inside a taller bar", function()
		-- upvalues: render (upval), _Vector2 (upval), Callback1 (upval), ExpectFunction (upval)
		local v8 = 30
		local RenderResult = render(_Vector2, {
			headerBelowRow = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
		})
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2 (upval)
			local FakeHeaderBelowRowByTestId = RenderResult.getByTestId("FakeHeaderBelowRow")
			local AbsoluteSize = FakeHeaderBelowRowByTestId.AbsoluteSize
			ExpectFunction(FakeHeaderBelowRowByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(0, (if _Vector2.X <= 600 then 56 else 64) + 20))
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 30))
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			local _ = AppTopBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			ExpectFunction(AppTopBarByTestId.AbsoluteSize.Y).toBe((if _Vector2.X <= 600 then 56 else 64) + 20 + 30)
		end)
	end)
	ItFunction("draws subtab directly under headerBelowRow, inside a taller bar, only on a container", function()
		-- upvalues: render (upval), _Vector2 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval), Callback1 (upval)
		local function contributions()
			local v8 = 30
			local HeaderBelowRow = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
			local v9 = 40
			
			return {
				headerBelowRow = HeaderBelowRow,
				subtab = {
					getHeight = function()
						-- upvalues: v9 (copy)
						return v9
					end
				}
			}
		end
		
		ExpectFunction(render(_Vector2, (contributions())).queryByTestId("FakeViews")).toBeNil()
		ReactTestingLibraryModule.cleanup()
		local RenderResult = render(_Vector2, contributions(), true)
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2 (upval)
			local FakeHeaderBelowRowByTestId = RenderResult.getByTestId("FakeHeaderBelowRow")
			local _ = FakeHeaderBelowRowByTestId.AbsoluteSize
			ExpectFunction(FakeHeaderBelowRowByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(0, (if _Vector2.X <= 600 then 56 else 64) + 20))
			local HeaderSubtabsSlotByTestId = RenderResult.getByTestId("HeaderSubtabsSlot")
			local AbsolutePositionDelta = HeaderSubtabsSlotByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local AbsoluteSize = HeaderSubtabsSlotByTestId.AbsoluteSize
			ExpectFunction(AbsolutePositionDelta).toEqual(Vector2.new(0, (if _Vector2.X <= 600 then 56 else 64) + 20 + 30))
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2.X, 40))
			local FakeViewsByTestId = RenderResult.getByTestId("FakeViews")
			local AbsoluteSize1 = FakeViewsByTestId.AbsoluteSize
			ExpectFunction((FakeViewsByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe(AbsolutePositionDelta.Y)
			ExpectFunction(AbsoluteSize1.Y).toBe(40)
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			local _ = AppTopBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			ExpectFunction(AppTopBarByTestId.AbsoluteSize.Y).toBe((if _Vector2.X <= 600 then 56 else 64) + 20 + 30 + 40)
		end)
	end)
	ItFunction("draws screenTop from the screen top with the top bar and rail below it", function()
		-- upvalues: render (upval), _Vector2_1 (upval), Callback1 (upval), ExpectFunction (upval)
		local v8 = 40
		local RenderResult = render(_Vector2_1, {
			screenTop = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
		})
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2_1 (upval)
			local FakeScreenTopByTestId = RenderResult.getByTestId("FakeScreenTop")
			local AbsoluteSize = FakeScreenTopByTestId.AbsoluteSize
			ExpectFunction(FakeScreenTopByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.zero)
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2_1.X, 60))
			local AppTopBarByTestId = RenderResult.getByTestId("AppTopBar")
			local AbsoluteSize1 = AppTopBarByTestId.AbsoluteSize
			ExpectFunction(AppTopBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(72, 40))
			ExpectFunction(AbsoluteSize1.Y).toBe((if _Vector2_1.X <= 600 then 56 else 64) + 20)
			local AppNavRailByTestId = RenderResult.getByTestId("AppNavRail")
			local AbsoluteSize2 = AppNavRailByTestId.AbsoluteSize
			ExpectFunction((AppNavRailByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe(40)
			ExpectFunction(AbsoluteSize2.Y).toBe(_Vector2_1.Y - 40)
		end)
	end)
end)
DescribeFunction("navigation contributions", function()
	-- upvalues: ItFunction (copy), render (copy), _Vector2 (copy), ExpectFunction (copy), _Vector2_1 (copy), Callback1 (copy)
	local v8 = true
	local NavigationLeading = {
		getShown = function()
			-- upvalues: v8 (copy)
			return v8
		end
	}
	local v9 = true
	local Contributions = {
		navigationLeading = NavigationLeading,
		navigationTrailing = {
			getShown = function()
				-- upvalues: v9 (copy)
				return v9
			end
		}
	}
	ItFunction("draws neither item on the bottom bar", function()
		-- upvalues: render (upval), _Vector2 (upval), Contributions (copy), ExpectFunction (upval)
		local RenderResult = render(_Vector2, Contributions)
		ExpectFunction(RenderResult.queryByTestId("FakeNavigationLeading")).toBeNil()
		ExpectFunction(RenderResult.queryByTestId("FakeNavigationTrailing")).toBeNil()
	end)
	ItFunction("puts the leading item in the rail's header above the tabs and the trailing item in its footer below them", function()
		-- upvalues: render (upval), _Vector2_1 (upval), Contributions (copy), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(_Vector2_1, Contributions)
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			local NavigationLeadingSlotByTestId = RenderResult.getByTestId("NavigationLeadingSlot")
			local AbsolutePositionDelta = NavigationLeadingSlotByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = NavigationLeadingSlotByTestId.AbsoluteSize
			local AppNavigationRailItemHomeByTestId = RenderResult.getByTestId("AppNavigationRail--item-Home")
			local AbsolutePositionDelta1 = AppNavigationRailItemHomeByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = AppNavigationRailItemHomeByTestId.AbsoluteSize
			local AppNavigationRailItemChatByTestId = RenderResult.getByTestId("AppNavigationRail--item-Chat")
			local AbsolutePositionDelta2 = AppNavigationRailItemChatByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = AppNavigationRailItemChatByTestId.AbsoluteSize
			local NavigationTrailingSlotByTestId = RenderResult.getByTestId("NavigationTrailingSlot")
			local AbsolutePositionDelta3 = NavigationTrailingSlotByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = NavigationTrailingSlotByTestId.AbsoluteSize
			local AppNavRailByTestId = RenderResult.getByTestId("AppNavRail")
			local AbsolutePositionDelta4 = AppNavRailByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local AbsoluteSize = AppNavRailByTestId.AbsoluteSize
			ExpectFunction(AbsolutePositionDelta.Y < AbsolutePositionDelta1.Y).toBe(true)
			ExpectFunction(AbsolutePositionDelta2.Y < AbsolutePositionDelta3.Y).toBe(true)
			ExpectFunction(AbsolutePositionDelta3.Y < AbsolutePositionDelta4.Y + AbsoluteSize.Y).toBe(true)
		end)
	end)
end)
DescribeFunction("contained navigation contributions", function()
	-- upvalues: ItFunction (copy), Tbl (copy), render (copy), _Vector2_1 (copy), ChromeExperimentsStateStoreModule (copy), Callback1 (copy), v7 (ref), ExpectFunction (copy), Callback2 (copy)
	ItFunction("draws the leading and trailing items as floating buttons that fire their actions", function()
		-- upvalues: Tbl (upval), render (upval), _Vector2_1 (upval), ChromeExperimentsStateStoreModule (upval), Callback1 (upval), v7 (upval), ExpectFunction (upval), Callback2 (upval)
		table.clear(Tbl)
		local v8 = true
		local NavigationLeading = {
			getShown = function()
				-- upvalues: v8 (copy)
				return v8
			end
		}
		local v9 = true
		local RenderResult = render(_Vector2_1, {
			navigationLeading = NavigationLeading,
			navigationTrailing = {
				getShown = function()
					-- upvalues: v9 (copy)
					return v9
				end
			}
		}, nil, function()
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
		end)
		Callback1(function()
			-- upvalues: v7 (upval), RenderResult (copy), ExpectFunction (upval)
			local PanelMarginResult = v7.panelMargin(false)
			local AppNavContainedButtonsByTestId = RenderResult.getByTestId("AppNavContainedButtons")
			local AbsolutePositionDelta = AppNavContainedButtonsByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local AbsoluteSize = AppNavContainedButtonsByTestId.AbsoluteSize
			local NavigationLeadingSlotByTestId = RenderResult.getByTestId("NavigationLeadingSlot")
			local AbsolutePositionDelta1 = NavigationLeadingSlotByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local AbsoluteSize1 = NavigationLeadingSlotByTestId.AbsoluteSize
			local NavigationTrailingSlotByTestId = RenderResult.getByTestId("NavigationTrailingSlot")
			local AbsolutePositionDelta2 = NavigationTrailingSlotByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = NavigationTrailingSlotByTestId.AbsoluteSize
			local AppNavContainedBarByTestId = RenderResult.getByTestId("AppNavContainedBar")
			local AbsolutePositionDelta3 = AppNavContainedBarByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition
			local _ = AppNavContainedBarByTestId.AbsoluteSize
			ExpectFunction(AbsolutePositionDelta).toEqual(Vector2.new(PanelMarginResult, PanelMarginResult))
			ExpectFunction(AbsoluteSize.X).toBe(v7.containedNavWidth(false))
			ExpectFunction(AbsolutePositionDelta1.Y).toBe(PanelMarginResult)
			ExpectFunction(AbsolutePositionDelta2.Y).toBe(AbsolutePositionDelta1.Y + AbsoluteSize1.Y + PanelMarginResult)
			ExpectFunction(AbsolutePositionDelta3.X).toBe(PanelMarginResult)
			ExpectFunction(AbsolutePositionDelta3.Y).toBeGreaterThan(AbsolutePositionDelta2.Y)
		end)
		Callback2(RenderResult.getByTestId("FakeNavigationLeading"))
		Callback2(RenderResult.getByTestId("FakeNavigationTrailing"))
		ExpectFunction(Tbl.FakeNavigationLeading).toBe(1)
		ExpectFunction(Tbl.FakeNavigationTrailing).toBe(1)
	end)
end)
DescribeFunction("contained screen slots and top bar", function()
	-- upvalues: ChromeExperimentsStateStoreModule (copy), AfterEachFunction (copy), Top (ref), ItFunction (copy), render (copy), _Vector2_1 (copy), Callback1 (copy), v7 (ref), ExpectFunction (copy), BackgroundFills (ref), ReactTestingLibraryModule (copy)
	local function contained()
		-- upvalues: ChromeExperimentsStateStoreModule (upval)
		ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
	end
	
	AfterEachFunction(function()
		-- upvalues: Top (upval)
		Top = 0
	end)
	ItFunction("starts screenTop at the panel's top-left corner, below the status bar but not the device top inset", function()
		-- upvalues: Top (upval), render (upval), _Vector2_1 (upval), contained (copy), Callback1 (upval), v7 (upval), ExpectFunction (upval)
		Top = 12
		local v8 = 40
		local RenderResult = render(_Vector2_1, {
			screenTop = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
		}, nil, contained)
		Callback1(function()
			-- upvalues: RenderResult (copy), v7 (upval), ExpectFunction (upval), _Vector2_1 (upval)
			local FakeScreenTopByTestId = RenderResult.getByTestId("FakeScreenTop")
			local AbsoluteSize = FakeScreenTopByTestId.AbsoluteSize
			local PanelMarginResult: number = v7.panelMargin(false)
			local NewPanelMarginResult = 2 * PanelMarginResult + v7.containedNavWidth(false)
			ExpectFunction(FakeScreenTopByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(NewPanelMarginResult, PanelMarginResult))
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2_1.X - NewPanelMarginResult - PanelMarginResult, 60))
		end)
	end)
	ItFunction("lifts screenBottom a panel margin off the bottom edge and stops short of the right edge", function()
		-- upvalues: render (upval), _Vector2_1 (upval), contained (copy), Callback1 (upval), v7 (upval), ExpectFunction (upval)
		local v8 = true
		
		local function GetShown()
			-- upvalues: v8 (copy)
			return v8
		end
		
		local v9 = 48
		local RenderResult = render(_Vector2_1, {
			screenBottom = {
				getShown = GetShown,
				getHeight = function()
					-- upvalues: v9 (copy)
					return v9
				end
			}
		}, nil, contained)
		Callback1(function()
			-- upvalues: RenderResult (copy), v7 (upval), ExpectFunction (upval), _Vector2_1 (upval)
			local FakeScreenBottomByTestId = RenderResult.getByTestId("FakeScreenBottom")
			local AbsoluteSize = FakeScreenBottomByTestId.AbsoluteSize
			local PanelMarginResult: number = v7.panelMargin(false)
			local NewPanelMarginResult = 2 * PanelMarginResult + v7.containedNavWidth(false)
			ExpectFunction(FakeScreenBottomByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(NewPanelMarginResult, _Vector2_1.Y - PanelMarginResult - 48))
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2_1.X - NewPanelMarginResult - PanelMarginResult, 48))
		end)
	end)
	ItFunction("keeps the status bar cover over a subtab row in the panel's own fill, so it still masks the bar row", function()
		-- upvalues: render (upval), _Vector2_1 (upval), contained (copy), Callback1 (upval), ExpectFunction (upval), BackgroundFills (upval)
		local v8 = 40
		local RenderResult = render(_Vector2_1, {
			subtab = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
		}, true, contained)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.queryByTestId("HeaderStatusBarCover")).never.toBeNil()
		end)
		local HeaderStatusBarCoverByTestId = RenderResult.getByTestId("HeaderStatusBarCover")
		local Panel = BackgroundFills(false).panel
		ExpectFunction(HeaderStatusBarCoverByTestId.BackgroundTransparency).toBe(Panel.Transparency)
		ExpectFunction(HeaderStatusBarCoverByTestId.BackgroundColor3).toEqual(Panel.Color3)
	end)
	ItFunction("starts the rail's column at the panel's top, beside a screenTop banner rather than below it", function()
		-- upvalues: render (upval), _Vector2_1 (upval), contained (copy), Callback1 (upval), v7 (upval), ExpectFunction (upval)
		local v8 = 40
		local RenderResult = render(_Vector2_1, {
			screenTop = {
				getHeight = function()
					-- upvalues: v8 (copy)
					return v8
				end
			}
		}, nil, contained)
		Callback1(function()
			-- upvalues: v7 (upval), ExpectFunction (upval), RenderResult (copy)
			local AppNavContainedButtonsByTestId = RenderResult.getByTestId("AppNavContainedButtons")
			local _ = AppNavContainedButtonsByTestId.AbsoluteSize
			ExpectFunction((AppNavContainedButtonsByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe((v7.panelMargin(false)))
			local AppNavRailByTestId = RenderResult.getByTestId("AppNavRail")
			local _ = AppNavRailByTestId.AbsoluteSize
			ExpectFunction((AppNavRailByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).Y).toBe(0)
		end)
	end)
	ItFunction("leaves the top bar's own fill clear over the panel, and fills it again with the switch off", function()
		-- upvalues: render (upval), _Vector2_1 (upval), contained (copy), Callback1 (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local RenderResult = render(_Vector2_1, nil, nil, contained)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy)
			ExpectFunction(RenderResult.getByTestId("AppTopBar").BackgroundTransparency).toBe(1)
		end)
		ReactTestingLibraryModule.cleanup()
		local RenderResult1 = render(_Vector2_1)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult1 (copy)
			ExpectFunction(RenderResult1.getByTestId("AppTopBar").BackgroundTransparency).never.toBe(1)
		end)
	end)
end)
DescribeFunction("screenBottom", function()
	-- upvalues: ItFunction (copy), render (copy), _Vector2_1 (copy), Callback1 (copy), ExpectFunction (copy)
	ItFunction("draws at the screen bottom right of the rail, at the host's height", function()
		-- upvalues: render (upval), _Vector2_1 (upval), Callback1 (upval), ExpectFunction (upval)
		local v8 = true
		
		local function GetShown()
			-- upvalues: v8 (copy)
			return v8
		end
		
		local v9 = 48
		local RenderResult = render(_Vector2_1, {
			screenBottom = {
				getShown = GetShown,
				getHeight = function()
					-- upvalues: v9 (copy)
					return v9
				end
			}
		})
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), _Vector2_1 (upval)
			local FakeScreenBottomByTestId = RenderResult.getByTestId("FakeScreenBottom")
			local AbsoluteSize = FakeScreenBottomByTestId.AbsoluteSize
			ExpectFunction(FakeScreenBottomByTestId.AbsolutePosition - RenderResult.getByTestId("Root").AbsolutePosition).toEqual(Vector2.new(72, _Vector2_1.Y - 48))
			ExpectFunction(AbsoluteSize).toEqual(Vector2.new(_Vector2_1.X - 72, 48))
		end)
	end)
end)