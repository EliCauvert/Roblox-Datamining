local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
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
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local NavigationDrawerButtonModule = require(script.Parent.NavigationDrawerButton)
local IconName = FoundationModule.Enums.IconName
local _Vector2 = Vector2.new(1280, 720)
local Repeated = string.rep("Wide", 10)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), ChromeExperimentsStateStoreModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
	ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(false)
	ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(false)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function render(p1, Enabled)
	-- upvalues: Repeated (copy), Callback (copy), _Vector2 (copy), ChromeExperimentsStateStoreModule (copy), ShellTestStructureModule (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateChromeLayoutStoreModule (copy), List (copy), NavigationDrawerButtonModule (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AffixedChromeModule (copy)
	local Repeated1 = if p1 then Repeated else "Nav"
	local CallbackResult, CallbackResult2 = Callback({
		viewport = _Vector2,
		userInputService = {
			StatusBarSize = Vector2.new(0, 20),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	}, {
		localeTables = {
			["en-us"] = { ["Nav.Home"] = Repeated1, ["Nav.Chat"] = Repeated1 }
		}
	})
	ChromeExperimentsStateStoreModule.get().setIsRailExpandEnabled(true)
	ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(Enabled == true)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = {
			{ route = "Home", labelKey = "Nav.Home", icon = "House" },
			{
				route = "Chat",
				labelKey = "Nav.Chat",
				icon = "SpeechBubbleAlignCenter"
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
	local v1 = true
	local config = { left = 0, top = 0, right = 0, bottom = 0 }
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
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
		definition = {
			hasNavBar = true,
			contributions = {
				navigationLeading = {
					getShown = function()
						-- upvalues: v1 (copy)
						return v1
					end
				}
			}
		},
		safeArea = function()
			-- upvalues: config (copy)
			return config
		end
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = {
			HeaderBarAction = function()
				return nil
			end,
			TitleWidget = function()
				return nil
			end
		},
		contributionRenderers = { navigationLeading = NavigationDrawerButtonModule }
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Root = TypedReactModule.createElement("Frame", {
			Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y),
			[TypedReactModule.Tag] = "data-testid=Root"
		}, {
			Affixed = TypedReactModule.createElement(AffixedChromeModule, {
				chromeProps = ChromeProps,
				navigationBar = TestChromeRenderersModule.NavigationBar,
				navigationRail = TestChromeRenderersModule.NavigationRail
			})
		})
	}))
end

local _ = function(Frame: Frame)
	return Frame.AbsolutePosition.X + Frame.AbsoluteSize.X / 2
end

DescribeFunction("NavigationDrawerButton on the rail", function()
	-- upvalues: ItFunction (copy), render (copy), Callback1 (copy), ExpectFunction (copy), IconName (copy)
	ItFunction("has its icon on the item glyphs' center while the rail is expanded", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval), IconName (upval)
		local RenderResult = render(true)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), RenderResult (copy), IconName (upval)
			ExpectFunction(RenderResult.getByTestId("AppNavigationRail").AbsoluteSize.X).toBe(256)
			local ByText = RenderResult.getByText(IconName.ThreeBarsHorizontal)
			local HouseAllByTextEntry = RenderResult.getAllByText("house")[1]
			ExpectFunction(ByText.AbsolutePosition.X + ByText.AbsoluteSize.X / 2).toBe(HouseAllByTextEntry.AbsolutePosition.X + HouseAllByTextEntry.AbsoluteSize.X / 2)
		end)
	end)
	ItFunction("stays centered while the rail is collapsed", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval), IconName (upval)
		local RenderResult = render(false)
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval), IconName (upval)
			local AppNavigationRailByTestId = RenderResult.getByTestId("AppNavigationRail")
			ExpectFunction(AppNavigationRailByTestId.AbsoluteSize.X).toBe(72)
			local ByText = RenderResult.getByText(IconName.ThreeBarsHorizontal)
			local HouseAllByTextEntry = RenderResult.getAllByText("house")[1]
			ExpectFunction(ByText.AbsolutePosition.X + ByText.AbsoluteSize.X / 2).toBe(AppNavigationRailByTestId.AbsolutePosition.X + AppNavigationRailByTestId.AbsoluteSize.X / 2)
			ExpectFunction(ByText.AbsolutePosition.X + ByText.AbsoluteSize.X / 2).toBe(HouseAllByTextEntry.AbsolutePosition.X + HouseAllByTextEntry.AbsoluteSize.X / 2)
		end)
	end)
end)
DescribeFunction("NavigationDrawerButton in the contained layout", function()
	-- upvalues: ItFunction (copy), render (copy), Callback1 (copy), ExpectFunction (copy)
	ItFunction("is centered on the capsule's column inside a square circle", function()
		-- upvalues: render (upval), Callback1 (upval), ExpectFunction (upval)
		local RenderResult = render(false, true)
		Callback1(function()
			-- upvalues: RenderResult (copy), ExpectFunction (upval)
			local CoreUiFlyoutHamburgerByTestId = RenderResult.getByTestId("core-ui-flyout-hamburger")
			local NavigationLeadingCircleByTestId = RenderResult.getByTestId("NavigationLeadingCircle")
			local AppNavContainedBarByTestId = RenderResult.getByTestId("AppNavContainedBar")
			ExpectFunction(NavigationLeadingCircleByTestId.AbsoluteSize.X).toBe(NavigationLeadingCircleByTestId.AbsoluteSize.Y)
			ExpectFunction(NavigationLeadingCircleByTestId.AbsolutePosition.X + NavigationLeadingCircleByTestId.AbsoluteSize.X / 2).toBe(AppNavContainedBarByTestId.AbsolutePosition.X + AppNavContainedBarByTestId.AbsoluteSize.X / 2)
			ExpectFunction(CoreUiFlyoutHamburgerByTestId.AbsolutePosition.X + CoreUiFlyoutHamburgerByTestId.AbsoluteSize.X / 2).toBe(AppNavContainedBarByTestId.AbsolutePosition.X + AppNavContainedBarByTestId.AbsoluteSize.X / 2)
		end)
	end)
end)