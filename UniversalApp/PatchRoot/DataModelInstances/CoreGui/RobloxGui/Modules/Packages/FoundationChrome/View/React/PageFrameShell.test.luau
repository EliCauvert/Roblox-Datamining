local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(JestGlobalsModule.afterEach)
JestGlobalsModule.jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return v1.getInputStore
end)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v2 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v2 (copy)
	return v2.module
end)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateScrollAwayModule = require(Parent.AppChrome.createScrollAway)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local CompositionTagsModule = require(Parent.AppComposition.CompositionTags)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local InstallFunction = v1.install
local FoundationModule = require(Parent.Foundation)
local CreateEntryViewModelModule = require(Parent.PageRuntime.createEntryViewModel)
local TestFieldReadersModule = require(Parent.Dev.PageRuntimeDev.testFieldReaders)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PageOfModule = require(Parent.PageRuntime.pageOf)
local PageFrameModule = require(Parent.PageRuntime.View.React.PageFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local ActFunction = ReactTestingLibraryModule.act
local StepFrameModule = CreateStepFrameModule(ActFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ScrollStores = {}
local config = { ShareDetail = "detail", Confirm = "discovery" }

local function Body(p1)
	-- upvalues: ScrollStores (copy), PageOfModule (copy), TypedReactModule (copy)
	ScrollStores[p1.viewModel.name] = PageOfModule(p1.viewModel).scrollStore
	
	return TypedReactModule.createElement("TextLabel", {
		Text = p1.viewModel.name,
		Size = UDim2.new(1, 0, 0, 2000)
	})
end

local function resourceOf(Name)
	-- upvalues: CreatePageFunction (copy), config (copy), JsonAdapterModule (copy)
	return (CreatePageFunction({
		definition = table.freeze({
			name = Name,
			layout = { content = "scroll", composition = config[Name] or "none" }
		}),
		adapter = JsonAdapterModule
	}))
end

local function createViewModel(Entry, ShellContext)
	-- upvalues: CreateEntryViewModelModule (copy), TestFieldReadersModule (copy), resourceOf (copy)
	return (CreateEntryViewModelModule({
		fieldReaders = TestFieldReadersModule,
		entry = Entry,
		shellContext = ShellContext,
		resource = resourceOf(Entry.name),
		create = function()
			-- upvalues: Entry (copy)
			return { name = Entry.name }
		end
	}))
end

local function Screen(p1)
	-- upvalues: TypedReactModule (copy), resourceOf (copy), PageFrameModule (copy), TestFieldReadersModule (copy), Body (copy)
	return TypedReactModule.createElement(PageFrameModule, {
		fieldReaders = TestFieldReadersModule,
		entry = p1.entry,
		resource = TypedReactModule.useMemo(function()
			-- upvalues: resourceOf (upval), p1 (copy)
			return (resourceOf(p1.entry.name))
		end, {}),
		body = Body,
		viewModel = p1.entry.viewModel
	})
end

local function setup()
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), createViewModel (copy), CreateAppShellModule (copy), InstallFunction (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), v2 (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateScrollAwayModule (copy), CreateTestChromeRenderersModule (copy), List (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AppShellRootModule (copy), AppBackgroundModule (copy), AffixedChromeModule (copy), Screen (copy)
	local CallbackResult = Callback({ viewport = Vector2.new(390, 844) }, { localeTables = { ["en-us"] = { Home = "Home" } } })
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		pages = {
			AppLayoutsModule.page("Home", {
				header = { titleKey = "Home" },
				chrome = { shouldScrollAway = true }
			}, nil, nil, createViewModel)
		},
		transients = {
			AppLayoutsModule.transient("Share", nil, nil, nil, createViewModel),
			AppLayoutsModule.transient("ShareDetail", nil, nil, nil, createViewModel),
			AppLayoutsModule.transient("Confirm", { dialog = { size = "Medium" } }, nil, nil, createViewModel)
		}
	})
	local DisplayStore = CallbackResult.getDisplayStore()
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = DisplayStore
	})
	CallbackResult.navigation = AppShellModule.navigation
	local InstallResult = InstallFunction()
	InstallResult.setTouchEnabled(true)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = DisplayStore,
		chromeLayout = CreateChromeLayoutStoreModule(),
		overscanMargin = function()
			return { left = 0, top = 0, right = 0, bottom = 0 }
		end,
		safeArea = function()
			return {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}
		end
	})
	local TouchStarted = v2.touchStarted
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(DisplayStore),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = DisplayStore,
		input = InstallResult,
		chromeLayout = RootLayoutModule.chromeLayout,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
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
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		scrollSource = RootLayoutModule.activeScrollSource
	})
	local ChromeProps = {
		shell = AppShellModule,
		chrome = AppChromeModule,
		scrollAway = ScrollAwayModule,
		headerBarWidgets = {
			TitleWidget = function()
				return nil
			end,
			HeaderBarAction = function()
				return nil
			end
		}
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	table.insert(List, function()
		-- upvalues: ScrollAwayModule (copy), AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy)
		ScrollAwayModule.destroy()
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(390, 844)
	Frame.Parent = ReactTestingLibraryModule.document
	table.insert(List, function()
		-- upvalues: Frame (copy)
		Frame:Destroy()
	end)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
		Root = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(390, 844) }, {
			Root = TypedReactModule.createElement(AppShellRootModule, {
				layout = RootLayoutModule,
				backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, { zIndex = 0, chromeProps = ChromeProps }),
				affixedLayer = TypedReactModule.createElement(AffixedChromeModule, {
					chromeProps = ChromeProps,
					navigationBar = TestChromeRenderersModule.NavigationBar,
					navigationRail = TestChromeRenderersModule.NavigationRail
				}),
				renderHeader = function(HeaderKey)
					-- upvalues: TypedReactModule (upval), TestChromeRenderersModule (copy)
					return TypedReactModule.createElement(TestChromeRenderersModule.HeaderBar, { headerKey = HeaderKey })
				end,
				renderEntry = function(Entry)
					-- upvalues: TypedReactModule (upval), Screen (upval)
					return TypedReactModule.createElement(Screen, { entry = Entry })
				end
			})
		})
	})), RootLayoutModule, AppShellModule, TouchStarted, Frame
end

DescribeFunction("PageFrame under AppShellRoot", function()
	-- upvalues: ItFunction (copy), setup (copy), Callback1 (copy), ExpectFunction (copy), WaitForStableCanvasModule (copy), StepFrameModule (copy), ActFunction (copy), DeliverSignalsModule (copy), ReactTestingLibraryModule (copy), ScrollStores (copy), CompositionTagsModule (copy)
	ItFunction("scrolls the shell's top bar away with a touch drag on the active page", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), ActFunction (upval), DeliverSignalsModule (upval)
		local SetupResult, SetupResult2, _, SetupResult4 = setup()
		local PageScrollerByTestId = SetupResult.getByTestId("PageScroller")
		local AppTopBarByTestId = SetupResult.getByTestId("AppTopBar")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
			ExpectFunction(PageScrollerByTestId.AbsoluteCanvasSize.Y > 844).toBe(true)
		end)
		WaitForStableCanvasModule(PageScrollerByTestId, StepFrameModule)
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, 100)
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: SetupResult4 (copy)
			SetupResult4:Fire()
		end)
		DeliverSignalsModule()
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, 128)
		end)
		DeliverSignalsModule()
		Callback1(function()
			-- upvalues: ExpectFunction (upval), SetupResult2 (copy), AppTopBarByTestId (copy)
			ExpectFunction(SetupResult2.activeChromeLayout(false).getLiveHeight(false)).toBe(28)
			ExpectFunction(AppTopBarByTestId.Position.Y.Offset).toBe(-28)
		end)
	end)
	ItFunction("shows a sheet page with no title and no scroller of its own, bound to Sheet.Content's", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), ScrollStores (upval), Callback1 (upval)
		local SetupResult, _, SetupResult3, _, SetupResult5 = setup()
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult5)
		local FoundationSheetSurfaceByTestId = WithinResult.getByTestId("--foundation-sheet--surface")
		ExpectFunction(WithinResult.getByText("Share"):IsDescendantOf(FoundationSheetSurfaceByTestId)).toBe(true)
		ExpectFunction(WithinResult.queryByTestId("PageScroller")).toBeNil()
		ExpectFunction(#SetupResult.getAllByTestId("PageScroller")).toBe(1)
		ExpectFunction(WithinResult.queryByText("Share title")).toBeNil()
		ExpectFunction(SetupResult.queryByText("Home title")).toBeNil()
		local Share = ScrollStores.Share
		Callback1(function()
			-- upvalues: Share (copy), ExpectFunction (upval), FoundationSheetSurfaceByTestId (copy)
			local ScrollingFrame = Share.getScrollingFrame(false)
			ExpectFunction(ScrollingFrame ~= nil and ScrollingFrame:IsDescendantOf(FoundationSheetSurfaceByTestId)).toBe(true)
		end)
	end)
	
	for _, value in {
		{ name = "Share", kind = "sheet", composition = "none" },
		{
			name = "ShareDetail",
			kind = "sheet",
			composition = "detail"
		},
		{
			name = "Confirm",
			kind = "dialog",
			composition = "discovery"
		}
	} do
		ItFunction(`gives a {value.kind} page with "{value.composition}" no outer frame at 390 wide`, function()
			-- upvalues: setup (upval), ActFunction (upval), value (copy), ReactTestingLibraryModule (upval), ExpectFunction (upval), CompositionTagsModule (upval)
			local _, _, SetupResult3, _, SetupResult5 = setup()
			ActFunction(function()
				-- upvalues: SetupResult3 (copy), value (upval)
				SetupResult3.navigation.navigate(value.name)
			end)
			local WithinResult = ReactTestingLibraryModule.within(SetupResult5)
			local PageCanvasByTestId = WithinResult.getByTestId("PageCanvas")
			ExpectFunction(WithinResult.getByText(value.name):IsDescendantOf(PageCanvasByTestId)).toBe(true)
			ExpectFunction(WithinResult.queryByTestId("PageCanvas--padding")).toBeNil()
			ExpectFunction(WithinResult.queryByTestId("PageCanvas--size-constraint")).toBeNil()
			ExpectFunction(PageCanvasByTestId.AnchorPoint).toEqual(Vector2.new(0, 0))
			ExpectFunction(PageCanvasByTestId.Position).toEqual(UDim2.new())
			ExpectFunction(PageCanvasByTestId:HasTag(CompositionTagsModule.ContentRegion.Body)).toBe(value.composition ~= "none")
		end)
	end
	ItFunction("registers the page's retap target for its entry: a tab press scrolls a scrolled page to the top", function()
		-- upvalues: setup (upval), Callback1 (upval), ExpectFunction (upval), WaitForStableCanvasModule (upval), StepFrameModule (upval), ActFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		local PageScrollerByTestId = SetupResult.getByTestId("PageScroller")
		Callback1(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
			ExpectFunction(PageScrollerByTestId.AbsoluteCanvasSize.Y > 844).toBe(true)
		end)
		WaitForStableCanvasModule(PageScrollerByTestId, StepFrameModule)
		ExpectFunction(SetupResult3.state.getRetapTarget(SetupResult3.active(false).activePage.key)).toBeDefined()
		ActFunction(function()
			-- upvalues: PageScrollerByTestId (copy)
			PageScrollerByTestId.CanvasPosition = Vector2.new(0, 300)
		end)
		ActFunction(function()
			-- upvalues: SetupResult3 (copy)
			SetupResult3.commands.pressTab("Home")
		end)
		Callback1(function()
			-- upvalues: ExpectFunction (upval), PageScrollerByTestId (copy)
			ExpectFunction(PageScrollerByTestId.CanvasPosition.Y).toBe(0)
		end)
	end)
end)