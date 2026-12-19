local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local SettleEntriesModule = require(Parent.Dev.AppShellDev.View.React.settleEntries)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local TopInset = 0
local SideInset = 0
local BottomInset = 0
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy), SideInset (ref), TopInset (ref), BottomInset (ref)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy), SideInset (upval), TopInset (upval), BottomInset (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), SideInset (upval), TopInset (upval), BottomInset (upval)
			p1.getViewportSize(p2)
			
			return {
				coreUiTop = 0,
				left = SideInset,
				top = TopInset,
				right = SideInset,
				bottom = BottomInset
			}
		end), function() end
	end
end)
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
local config = { splitPaneLayout = 0, headerKeyFrame = 0, entryFrame = {} }
Jest.mock(Parent.AppShell.View.React.SplitPaneLayout, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.SplitPaneLayout)
	
	return function(p1)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.splitPaneLayout += 1
		
		return RequireActualResult(p1)
	end
end)
Jest.mock(Parent.AppShell.View.React.useEntryHandle, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.useEntryHandle)
	
	return function(p1, p2, p3)
		-- upvalues: config (upval), RequireActualResult (copy)
		config.entryFrame[p2.name] = (config.entryFrame[p2.name] or 0) + 1
		
		return RequireActualResult(p1, p2, p3)
	end
end)
Jest.mock(Parent.AppShell.View.React.usePageMotion, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.AppShell.View.React.usePageMotion)
	local t = {}
	
	local function proxyOf(Main)
		-- upvalues: t (copy), config (upval)
		local Entry = t[Main]
		
		if Entry == nil then
			Entry = setmetatable({}, {
				__index = function(_, p1)
					-- upvalues: config (upval), Main (copy)
					if p1 == "coverColor" then
						config.headerKeyFrame += 1
					end
					return Main[p1]
				end
			})
			t[Main] = Entry
		end
		return Entry
	end
	
	return function(...)
		-- upvalues: RequireActualResult (copy), t (copy), proxyOf (copy)
		local RequireActualResultResult = RequireActualResult(...)
		local Entry = t[RequireActualResultResult]
		
		if Entry == nil then
			Entry = {
				main = proxyOf(RequireActualResultResult.main),
				support = proxyOf(RequireActualResultResult.support)
			}
			t[RequireActualResultResult] = Entry
		end
		return Entry
	end
end)
local list = { "SplitPaneLayout", "NavigationTtiEntry" }

local function isShellFrameHook(): boolean
	-- upvalues: list (copy)
	for i = 3, 16 do
		local DebugInfo: string = debug.info(i, "s")
		
		if DebugInfo == nil then
			return false
		end
		for _, value in list do
			if string.sub(DebugInfo, -#value - 1) == "." .. value then
				return true
			end
		end
	end
	return false
end

local Callback2: (() -> ())? = nil

local function countShellEffects()
	-- upvalues: Parent (copy), isShellFrameHook (copy), Callback2 (ref)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	local SignalsModule = require(Parent.Signals)
	local config = { effects = 0, subscriptions = 0 }
	local config1 = {
		useEffect = TypedReactModule.useEffect,
		useLayoutEffect = TypedReactModule.useLayoutEffect,
		createEffect = SignalsModule.createEffect
	}
	local Count = 0
	
	for _, value in { "useEffect", "useLayoutEffect" } do
		TypedReactModule[value] = function(p1, p2)
			-- upvalues: isShellFrameHook (upval), config1 (copy), value (copy), config (copy), Count (ref)
			if isShellFrameHook() then
				local IsUseSignalBinding = string.sub(debug.info(2, "s") or "", -16) == "useSignalBinding"
				
				return config1[value](function()
					-- upvalues: config (upval), IsUseSignalBinding (copy), Count (upval), p1 (copy)
					config.effects += 1
					
					if IsUseSignalBinding then
						config.subscriptions += 1
					end
					Count += 1
					local Success, Result = pcall(p1)
					Count -= 1
					
					if not Success then
						error(Result, 0)
					end
					return Result
				end, p2)
			else
				return config1[value](p1, p2)
			end
		end
	end
	function SignalsModule.createEffect(...)
		-- upvalues: Count (ref), config (copy), config1 (copy)
		if Count > 0 then
			config.subscriptions += 1
		end
		return config1.createEffect(...)
	end
	
	Callback2 = function()
		-- upvalues: TypedReactModule (copy), config1 (copy), SignalsModule (copy), Callback2 (upval)
		TypedReactModule.useEffect = config1.useEffect
		TypedReactModule.useLayoutEffect = config1.useLayoutEffect
		SignalsModule.createEffect = config1.createEffect
		Callback2 = nil
	end
	
	return function()
		-- upvalues: Callback2 (upval), config (copy)
		if Callback2 ~= nil then
			Callback2()
		end
		return config
	end
end

local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateScrollAwayModule = require(Parent.AppChrome.createScrollAway)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local AffixedChromeModule = require(Parent.AppChrome.View.React.AffixedChrome)
local AppBackgroundModule = require(Parent.AppChrome.View.React.AppBackground)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ClaimTetheredModule = require(Parent.AppShell.claimTethered)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local AppShellRootModule = require(Parent.AppShell.View.React.AppShellRoot)
local CreateSafeAreaInsetsModule = require(Parent.Adaptivity.Display.createSafeAreaInsets)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback3 = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local SignalsModule = require(Parent.Signals)
local OtterModule = require(Parent.Otter)
local ActFunction = ReactTestingLibraryModule.act
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Tbl = {}
local Flag = false
local List = {}
AfterEachFunction(function()
	-- upvalues: Callback2 (ref), ReactTestingLibraryModule (copy), List (copy), Tbl (copy), config (copy), Flag (ref)
	if Callback2 ~= nil then
		Callback2()
	end
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	table.clear(Tbl)
	config.splitPaneLayout = 0
	config.headerKeyFrame = 0
	table.clear(config.entryFrame)
	Flag = false
end)
local t = {}
local ShellTestStructureModuleResult = ShellTestStructureModule({
	bar = { "Home", "Avatar", "Feed" },
	containers = {
		Feed = {
			views = {
				{ route = "Top", labelKey = "Home" },
				{ route = "Fresh", labelKey = "Home" }
			}
		}
	},
	contextual = { "Insights" },
	support = { "Profile", "Friends" },
	roles = {
		Home = { region = "content" },
		Avatar = { region = "content" },
		Feed = { region = "content" }
	},
	pageOptions = {
		Avatar = { header = { titleKey = "Details" } },
		Feed = { header = { titleKey = "Home" } },
		Profile = { header = { titleKey = "Profile" } },
		Friends = { header = { titleKey = "Profile" } }
	},
	pages = {
		AppLayoutsModule.page("Home", { header = { titleKey = "Home" } }, nil, nil, function(p1, p2)
			-- upvalues: t (copy)
			t[p1.name] = p2.tethered
			
			return {}
		end),
		AppLayoutsModule.page("Details", { header = { titleKey = "Details" } }),
		AppLayoutsModule.page("Slow", { header = { titleKey = "Details" } }, nil, nil, function(_, p1)
			-- upvalues: Flag (ref)
			local HoldRevealFunction: (any) -> () = p1.holdReveal
			
			if HoldRevealFunction then
				HoldRevealFunction(function()
					-- upvalues: Flag (upval)
					return Flag
				end)
			end
			return {}
		end)
	},
	transients = {
		AppLayoutsModule.transient("Share", {
			sheet = { preferCenterSheet = true, testId = "ShareSheet" },
			header = { titleKey = "ShareTitle" }
		}),
		AppLayoutsModule.transient("Gate", {
			isDismissible = false,
			dialog = { testId = "GateDialog" },
			header = { titleKey = "GateTitle" }
		}),
		AppLayoutsModule.transient("Notice", { dialog = { testId = "NoticeDialog" } }),
		AppLayoutsModule.transient("Peek", {
			promotesTo = "Insights",
			sheet = { testId = "PeekSheet", snapPoints = { 0.3, 0.6, 1 } }
		}),
		AppLayoutsModule.transient("Fit", { sheet = { testId = "FitSheet" } }),
		AppLayoutsModule.transient("Cover", { sheet = { fullScreen = true, testId = "CoverSheet" } }),
		AppLayoutsModule.transient("Menu", { isAppWide = true, drawer = {} }),
		AppLayoutsModule.transient("Call", { isAppWide = true, companion = {} }),
		AppLayoutsModule.transient("BigCall", {
			isAppWide = true,
			companion = { defaultPresentation = "expanded" }
		})
	}
})
local Registry = ShellTestStructureModuleResult.registry

local function Screen(p1)
	-- upvalues: Tbl (copy), TypedReactModule (copy), FoundationModule (copy)
	Tbl[p1.entry.name] = (Tbl[p1.entry.name] or 0) + 1
	local TextLabel = TypedReactModule.createElement("TextLabel", {
		Text = p1.entry.name,
		Size = UDim2.fromScale(1, 1),
		[TypedReactModule.Tag] = `data-testid=Screen-{p1.entry.name}`
	})
	
	return if p1.entry.name == "Gate" then TypedReactModule.createElement(FoundationModule.View, { tag = "size-full-0 auto-y col" }, {
		Label = TextLabel,
		Actions = TypedReactModule.createElement(FoundationModule.Dialog.Actions, {
			LayoutOrder = 2,
			actions = {
				{
					text = "Continue",
					onActivated = function() end
				}
			}
		})
	}) else TextLabel
end

local function renderEntry(Entry)
	-- upvalues: TypedReactModule (copy), Screen (copy)
	return TypedReactModule.createElement(Screen, { entry = Entry })
end

local HeaderBarWidgets = {
	TitleWidget = function()
		return nil
	end,
	HeaderBarAction = function()
		return nil
	end
}

local function setup(View, IsTouch, Y, ShouldOpenPagesInWindows)
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), TokenScaleAtPreferenceModule (copy), CreateFakeInputStoreModule (copy), CreateAppShellModule (copy), Registry (copy), ShellTestStructureModuleResult (copy), CreateChromeLayoutStoreModule (copy), TopInset (ref), SideInset (ref), BottomInset (ref), CreateSafeAreaInsetsModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateScrollAwayModule (copy), HeaderBarWidgets (copy), CreateTestChromeRenderersModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), AppShellRootModule (copy), renderEntry (copy), AppBackgroundModule (copy), AffixedChromeModule (copy), SettleEntriesModule (copy), Callback3 (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local CallbackResult, CallbackResult2 = Callback({
		viewport = View.size,
		userInputService = {
			StatusBarSize = Vector2.new(0, Y),
			GetPropertyChangedSignal = function()
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event
			end
		},
		guiService = if View.engineDisplaySize then game:GetService("GuiService") else nil
	}, {
		createTransientRequests = CreateTransientRequestsModule,
		localeTables = {
			["en-us"] = {
				Home = "Home",
				Profile = "Profile",
				Details = "Details",
				ShareTitle = "Share it",
				GateTitle = "Age check"
			}
		}
	})
	CallbackResult2.setTokenScale(TokenScaleAtPreferenceModule(View.scale))
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(IsTouch)
	local AppShellModule = CreateAppShellModule({
		registry = Registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	TopInset = View.topInset or Y
	SideInset = View.sideInset or 0
	BottomInset = View.bottomInset or 0
	local SafeAreaInsetsModule = CreateSafeAreaInsetsModule(CallbackResult2)
	local Chrome = nil
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SafeAreaInsetsModule,
		overscanMargin = SignalsModule.createSignal(View.margin or { left = 0, top = 0, right = 0, bottom = 0 }),
		navPlacement = function(p1)
			-- upvalues: Chrome (ref)
			return Chrome.navPlacement(p1)
		end
	})
	table.insert(List, function()
		-- upvalues: RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	Chrome = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(p1): boolean
			return p1.route == "Home"
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		appArea = RootLayoutModule.appArea,
		definition = { hasNavBar = true },
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
	})
	local ScrollAwayModule = CreateScrollAwayModule({
		shell = AppShellModule,
		chrome = Chrome,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		scrollSource = RootLayoutModule.activeScrollSource
	})
	table.insert(List, function()
		-- upvalues: ScrollAwayModule (copy), Chrome (ref)
		ScrollAwayModule.destroy()
		Chrome.destroy()
	end)
	local ChromeProps = {
		shell = AppShellModule,
		chrome = Chrome,
		scrollAway = ScrollAwayModule,
		headerBarWidgets = HeaderBarWidgets
	}
	local TestChromeRenderersModule = CreateTestChromeRenderersModule(ChromeProps)
	table.insert(List, TestChromeRenderersModule.destroy)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(View.size.X, View.size.Y)
	Frame.Parent = ReactTestingLibraryModule.document
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(View.size.X, View.size.Y)
	Frame1.Parent = Frame
	table.insert(List, function()
		-- upvalues: Frame (copy)
		Frame:Destroy()
	end)
	
	local function renderRoot(Container)
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), Frame1 (copy), View (copy), OverlayStyleLinkModule (upval), AppShellRootModule (upval), RootLayoutModule (copy), renderEntry (upval), AppBackgroundModule (upval), ChromeProps (copy), TestChromeRenderersModule (copy), AffixedChromeModule (upval)
		return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {
			overlayGui = Frame1,
			preferences = { scale = View.scale, reducedMotion = View.reducedMotion }
		}, {
			OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = Frame1 }),
			Root = TypedReactModule.createElement(AppShellRootModule, {
				layout = RootLayoutModule,
				renderEntry = renderEntry,
				backgroundLayer = TypedReactModule.createElement(AppBackgroundModule, { zIndex = 0, chromeProps = ChromeProps }),
				renderHeader = function(HeaderKey)
					-- upvalues: TypedReactModule (upval), TestChromeRenderersModule (upval)
					return TypedReactModule.createElement(TestChromeRenderersModule.HeaderBar, { headerKey = HeaderKey })
				end,
				affixedLayer = TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
					NavBar = TypedReactModule.createElement(AffixedChromeModule, {
						chromeProps = ChromeProps,
						navigationBar = TestChromeRenderersModule.NavigationBar,
						navigationRail = TestChromeRenderersModule.NavigationRail
					})
				})
			})
		}), if Container then { container = Container } else nil)
	end
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		layout = RootLayoutModule,
		chromeLayout = ChromeLayoutStoreModule,
		input = FakeInputStoreModule,
		statusBarChanged = BindableEvent,
		overlay = Frame1,
		screen = Frame,
		render = function(Screen)
			-- upvalues: renderRoot (copy), SettleEntriesModule (upval), RootLayoutModule (copy), Callback3 (upval)
			local RenderRootResult = renderRoot(Screen)
			SettleEntriesModule(RootLayoutModule, Callback3)
			
			return RenderRootResult
		end
	}
end

local function _(p1)
	return {
		x = p1.Position.X.Offset,
		y = p1.Position.Y.Offset,
		width = p1.Size.X.Offset,
		height = p1.Size.Y.Offset
	}
end

local function paneRectOf(ScreenProfileByTestId)
	local Parent = ScreenProfileByTestId
	while Parent ~= nil do
		for _, tag in Parent:GetTags() do
			if string.find(tag, "^data%-testid=HeaderKey%-") then
				return {
					x = Parent.Position.X.Offset,
					y = Parent.Position.Y.Offset,
					width = Parent.Size.X.Offset,
					height = Parent.Size.Y.Offset
				}
			end
		end
		Parent = Parent.Parent
	end
	error("not drawn in a header key's frame")
end

local _ = function(X, Y, p1)
	return {
		engineDisplaySize = false,
		size = Vector2.new(X, Y),
		scale = p1 or 1
	}
end

local _ = function(p1, Width, Height)
	return { y = 0, x = p1, width = Width, height = Height }
end

local KenScaleAtPreferenceModule: number = TokenScaleAtPreferenceModule(1.5)
local ScaledKenScaleAtPreferenceModule = 72 * KenScaleAtPreferenceModule
local list1 = {
	{
		name = "touch 390x844 portrait",
		isTouch = true,
		statusBar = 47,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 797)
		},
		content = { x = 0, y = 0, width = 390, height = 797 }
	},
	{
		name = "touch 844x390 landscape",
		isTouch = true,
		statusBar = 0,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(844, 390)
		},
		content = { x = 72, y = 0, width = 417, height = 390 },
		support = { x = 489, y = 0, width = 355, height = 390 }
	},
	{
		name = "touch 820x1180 portrait",
		isTouch = true,
		statusBar = 24,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1156)
		},
		content = { x = 0, y = 0, width = 820, height = 1156 }
	},
	{
		name = "touch 1180x820 landscape",
		isTouch = true,
		statusBar = 24,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 796)
		},
		content = { x = 72, y = 0, width = 719, height = 796 },
		support = { x = 791, y = 0, width = 389, height = 796 }
	},
	{
		name = "pointer 800x1280 portrait",
		isTouch = false,
		statusBar = 0,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(800, 1280)
		},
		content = { x = 72, y = 0, width = 728, height = 1280 }
	},
	{
		name = "pointer 1280x800 landscape",
		isTouch = false,
		statusBar = 0,
		view = {
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1280, 800)
		},
		content = { x = 72, y = 0, width = 786, height = 800 },
		support = { x = 858, y = 0, width = 422, height = 800 }
	},
	{
		name = "pointer 1080x1920 portrait, token scale 1.5",
		isTouch = false,
		statusBar = 0,
		view = {
			scale = 1.5,
			engineDisplaySize = false,
			size = Vector2.new(1080, 1920)
		},
		content = {
			y = 0,
			height = 1920,
			x = ScaledKenScaleAtPreferenceModule,
			width = 1080 - ScaledKenScaleAtPreferenceModule
		}
	},
	{
		name = "pointer 1920x1080 landscape, token scale 1.5",
		isTouch = false,
		statusBar = 0,
		view = {
			scale = 1.5,
			engineDisplaySize = false,
			size = Vector2.new(1920, 1080)
		},
		content = {
			y = 0,
			height = 1080,
			x = ScaledKenScaleAtPreferenceModule,
			width = 1920 - ScaledKenScaleAtPreferenceModule - 634
		},
		support = { x = 1286, y = 0, width = 634, height = 1080 }
	}
}
DescribeFunction("no frame change after the first frame", function()
	-- upvalues: list1 (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), KenScaleAtPreferenceModule (copy), SignalsModule (copy), ActFunction (copy)
	for _, value in list1 do
		local View = value.view
		local IsTouch = value.isTouch
		local StatusBar = value.statusBar
		ItFunction(value.name, function()
			-- upvalues: setup (upval), View (copy), IsTouch (copy), StatusBar (copy), ExpectFunction (upval), KenScaleAtPreferenceModule (upval), value (copy), SignalsModule (upval), ActFunction (upval)
			local SetupResult = setup(View, IsTouch, StatusBar)
			SetupResult.shell.navigation.navigate("Profile")
			local RenderResult = SetupResult.render()
			ExpectFunction(SetupResult.display.getTokenScale(false)).toBe(if View.scale == 1.5 then KenScaleAtPreferenceModule else 1)
			local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
			local SupportPane = RenderResult.queryByTestId("SupportPane")
			ExpectFunction({
				x = ContentPaneByTestId.Position.X.Offset,
				y = ContentPaneByTestId.Position.Y.Offset,
				width = ContentPaneByTestId.Size.X.Offset,
				height = ContentPaneByTestId.Size.Y.Offset
			}).toEqual(value.content)
			ExpectFunction(if SupportPane then {
				x = SupportPane.Position.X.Offset,
				y = SupportPane.Position.Y.Offset,
				width = SupportPane.Size.X.Offset,
				height = SupportPane.Size.Y.Offset
			} else nil).toEqual(value.support)
			local Count = 0
			
			for _, value1 in { ContentPaneByTestId, SupportPane } do
				for _, PropertyName in { "Position", "Size" } do
					value1:GetPropertyChangedSignal(PropertyName):Connect(function()
						-- upvalues: Count (ref)
						Count += 1
					end)
				end
			end
			local Count1 = 0
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: SetupResult (copy), Count1 (ref)
				SetupResult.layout.activeChromeLayout(p1).getHeight(p1)
				SetupResult.chromeLayout.getBottomInset(p1)
				SetupResult.chromeLayout.getLeftInset(p1)
				Count1 += 1
			end)
			ActFunction(function()
				-- upvalues: SetupResult (copy), IsTouch (upval), View (upval)
				SetupResult.input.setTouchEnabled(IsTouch)
				SetupResult.statusBarChanged:Fire()
				SetupResult.display.setViewportSize(Vector2.new(View.size.X, View.size.Y))
			end)
			Effect()
			ExpectFunction(Count).toBe(0)
			ExpectFunction(Count1).toBe(1)
			ExpectFunction(RenderResult.getByTestId("ContentPane")).toBe(ContentPaneByTestId)
		end)
	end
end)
local list2 = {
	{
		name = "console 1920x1080, a 96 x 54 margin",
		isTouch = false,
		guiWidth = 1920,
		view = {
			scale = 1,
			size = Vector2.new(1920, 1080),
			margin = { left = 96, top = 54, right = 96, bottom = 54 }
		},
		area = { x = 96, y = 54, width = 1728, height = 972 }
	},
	{
		name = "notch phone 844x390 landscape, 47 px side insets",
		isTouch = true,
		guiWidth = 750,
		view = { scale = 1, sideInset = 47, size = Vector2.new(750, 390) },
		area = { x = 0, y = 0, width = 750, height = 390 }
	}
}
DescribeFunction("app area", function()
	-- upvalues: list2 (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), ActFunction (copy)
	for _, value in list2 do
		ItFunction(`lays the panes out inside it and never moves them after the first frame: {value.name}`, function()
			-- upvalues: setup (upval), value (copy), ExpectFunction (upval), ActFunction (upval)
			local SetupResult = setup(value.view, value.isTouch, 0)
			SetupResult.shell.navigation.navigate("Profile")
			local RenderResult = SetupResult.render(SetupResult.screen)
			local AppAreaByTestId = RenderResult.getByTestId("AppArea")
			local AbsolutePosition = SetupResult.screen.AbsolutePosition
			ExpectFunction({
				x = AppAreaByTestId.AbsolutePosition.X - AbsolutePosition.X,
				y = AppAreaByTestId.AbsolutePosition.Y - AbsolutePosition.Y,
				width = AppAreaByTestId.AbsoluteSize.X,
				height = AppAreaByTestId.AbsoluteSize.Y
			}).toEqual(value.area)
			local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
			local SupportPane = RenderResult.queryByTestId("SupportPane")
			local NewOffset = ContentPaneByTestId.Position.X.Offset + ContentPaneByTestId.Size.X.Offset
			
			if SupportPane then
				NewOffset = math.max(NewOffset, SupportPane.Position.X.Offset + SupportPane.Size.X.Offset)
			end
			ExpectFunction(NewOffset).toBe(value.area.width)
			ExpectFunction(ContentPaneByTestId.Size.Y.Offset).toBe(value.area.height)
			local Count = 0
			
			for _, value1 in { AppAreaByTestId, ContentPaneByTestId, SupportPane } do
				for _, PropertyName in { "Position", "Size" } do
					value1:GetPropertyChangedSignal(PropertyName):Connect(function()
						-- upvalues: Count (ref)
						Count += 1
					end)
				end
			end
			ActFunction(function()
				-- upvalues: SetupResult (copy), value (upval)
				SetupResult.input.setTouchEnabled(value.isTouch)
				SetupResult.statusBarChanged:Fire()
				SetupResult.display.setViewportSize(value.view.size)
			end)
			ExpectFunction(Count).toBe(0)
			ExpectFunction(value.area.width).toBeLessThanOrEqual(value.guiWidth)
		end)
	end
	ItFunction("ends at the gui's bottom on a notch phone in portrait", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			bottomInset = 34,
			size = Vector2.new(401, 777)
		}, true, 62)
		local AppAreaByTestId = SetupResult.render(SetupResult.screen).getByTestId("AppArea")
		local Screen = SetupResult.screen
		ExpectFunction(AppAreaByTestId.AbsolutePosition.Y + AppAreaByTestId.AbsoluteSize.Y).toBe(Screen.AbsolutePosition.Y + Screen.AbsoluteSize.Y)
		ExpectFunction(SetupResult.layout.guiSize(false)).toEqual(Screen.AbsoluteSize)
	end)
end)
DescribeFunction("AppShellRoot", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ActFunction (copy), GetMainCollectionLayoutStoreModule (copy), paneRectOf (copy), ReactTestingLibraryModule (copy), Jest (copy), Callback1 (copy), WaitForLayoutModule (copy), TokenScaleAtPreferenceModule (copy)
	ItFunction("renders nothing until the viewport has a size, then its final frames, reporting ready to render once", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(0, 0)
		}, true, 0)
		
		local function _(): number
			-- upvalues: SetupResult (copy)
			local Count = 0
			
			for _, call in SetupResult.host.calls do
				if call.method == "markReadyToRender" then
					Count += 1
				end
			end
			return Count
		end
		
		local RenderResult = SetupResult.render()
		ExpectFunction(RenderResult.queryByTestId("ContentPane")).toBeNil()
		local Count = 0
		
		for _, call in SetupResult.host.calls do
			if call.method == "markReadyToRender" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(820, 1180))
		end)
		local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
		ExpectFunction({
			x = ContentPaneByTestId.Position.X.Offset,
			y = ContentPaneByTestId.Position.Y.Offset,
			width = ContentPaneByTestId.Size.X.Offset,
			height = ContentPaneByTestId.Size.Y.Offset
		}).toEqual({ x = 0, y = 0, width = 820, height = 1180 })
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(1180, 820))
		end)
		local Count1 = 0
		
		for _, call1 in SetupResult.host.calls do
			if call1.method == "markReadyToRender" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(1)
	end)
	ItFunction("draws nothing at the engine's 1x1 placeholder viewport, then its final frames", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1, 1)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ExpectFunction(RenderResult.queryByTestId("ContentPane")).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(820, 1180))
		end)
		local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
		ExpectFunction({
			x = ContentPaneByTestId.Position.X.Offset,
			y = ContentPaneByTestId.Position.Y.Offset,
			width = ContentPaneByTestId.Size.X.Offset,
			height = ContentPaneByTestId.Size.Y.Offset
		}).toEqual({ x = 0, y = 0, width = 820, height = 1180 })
	end)
	ItFunction("writes the ContentRegion's width to the main collection layout store", function()
		-- upvalues: setup (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval)
		local ContentPaneByTestId = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1400, 900)
		}, false, 0).render().getByTestId("ContentPane")
		local config = {
			x = ContentPaneByTestId.Position.X.Offset,
			y = ContentPaneByTestId.Position.Y.Offset,
			width = ContentPaneByTestId.Size.X.Offset,
			height = ContentPaneByTestId.Size.Y.Offset
		}
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		ExpectFunction(MainCollectionLayoutStoreModule.getContainerWidth(false)).toBe(config.width)
		ExpectFunction(MainCollectionLayoutStoreModule.getIsContainerMeasured(false)).toBe(true)
	end)
	ItFunction("puts the rail in the NavigationRegion and the ContentRegion beside the SupportRegion", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1280, 800)
		}, false, 0)
		SetupResult.shell.navigation.navigate("Profile")
		SetupResult.render()
		local Regions = SetupResult.layout.composition(false).regions
		ExpectFunction(Regions.navigation.width).toBe(72)
		ExpectFunction(Regions.support.width > 0).toBe(true)
		ExpectFunction(Regions.content.x + Regions.content.width).toBe(Regions.support.x)
		local SetupResult1 = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 47)
		SetupResult1.render()
		local CompositionResult = SetupResult1.layout.composition(false)
		ExpectFunction(CompositionResult.variant).toBe("default")
		ExpectFunction(CompositionResult.regions.navigation).toBeNil()
		ExpectFunction(CompositionResult.regions.content.width).toBe(390)
	end)
	ItFunction("mounts the inset background under the panes and chrome", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local RenderResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 47).render()
		local AppInsetBackgroundByTestId = RenderResult.getByTestId("AppInsetBackground")
		ExpectFunction(AppInsetBackgroundByTestId.ZIndex).toBe(0)
		ExpectFunction(AppInsetBackgroundByTestId.ZIndex < RenderResult.getByTestId("AppTopBar").ZIndex).toBe(true)
	end)
	ItFunction("shows a support route in the support pane while split, else stacks it over the still-drawn content (fallback)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), paneRectOf (upval), ActFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.shell.navigation.navigate("Profile")
		local RenderResult = SetupResult.render()
		local SupportPaneByTestId = RenderResult.getByTestId("SupportPane")
		ExpectFunction(paneRectOf(RenderResult.getByTestId("Screen-Profile"))).toEqual({
			x = SupportPaneByTestId.Position.X.Offset,
			y = SupportPaneByTestId.Position.Y.Offset,
			width = SupportPaneByTestId.Size.X.Offset,
			height = SupportPaneByTestId.Size.Y.Offset
		})
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(820, 1180))
		end)
		ExpectFunction(RenderResult.queryByTestId("SupportPane")).toBeNil()
		local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
		ExpectFunction(paneRectOf(RenderResult.getByTestId("Screen-Profile"))).toEqual({
			x = ContentPaneByTestId.Position.X.Offset,
			y = ContentPaneByTestId.Position.Y.Offset,
			width = ContentPaneByTestId.Size.X.Offset,
			height = ContentPaneByTestId.Size.Y.Offset
		})
		ExpectFunction(RenderResult.getByTestId("Surface-Home").Visible).toBe(true)
		ExpectFunction(SetupResult.shell.navigation.isOnScreen("Home")(false)).toBe(false)
	end)
	ItFunction("keeps a support page mounted when the split falls back to the stack and back (no remount)", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.shell.navigation.navigate("Profile")
		local RenderResult = SetupResult.render()
		local ScreenProfileByTestId = RenderResult.getByTestId("Screen-Profile")
		local SurfaceProfileByTestId = RenderResult.getByTestId("Surface-Profile")
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(820, 1180))
		end)
		ExpectFunction(RenderResult.getByTestId("Screen-Profile")).toBe(ScreenProfileByTestId)
		ExpectFunction(RenderResult.getByTestId("Surface-Profile")).toBe(SurfaceProfileByTestId)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(1180, 820))
		end)
		ExpectFunction(RenderResult.getByTestId("Screen-Profile")).toBe(ScreenProfileByTestId)
		ExpectFunction(RenderResult.getByTestId("Surface-Profile")).toBe(SurfaceProfileByTestId)
	end)
	ItFunction("keeps at most one StyleLink under any Instance, the composition link under the Panes layer", function()
		-- upvalues: setup (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0).render()
		local List = {}
		local Count = 0
		
		for _, descendant in ReactTestingLibraryModule.document:GetDescendants() do
			local Count1 = 0
			
			for _, StyleLink in descendant:GetChildren() do
				if StyleLink:IsA("StyleLink") then
					Count1 += 1
					Count += 1
					
					if StyleLink.Name == "CompositionStyleLink" then
						table.insert(List, descendant)
					end
				end
			end
			ExpectFunction(Count1 <= 1).toBe(true)
		end
		ExpectFunction(Count >= 2).toBe(true)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].Name).toBe("Panes")
	end)
	ItFunction("owns no ScreenGui with every kind of transient and a Snackbar shown: none at the old orders 10, 12, 13", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		
		local function screenGuis()
			local List = {}
			
			for _, ScreenGui in game:GetService("CoreGui"):GetDescendants() do
				if ScreenGui:IsA("ScreenGui") then
					table.insert(List, ScreenGui)
				end
			end
			return List
		end
		
		local Count = #screenGuis()
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
			SetupResult.host.showSheet("Share", nil, { isAppWide = true })
			SetupResult.host.showDialog({ route = "Notice", isAppWide = true })
			SetupResult.host.showSnackbar({ title = "Saved", isLocalized = true })
		end)
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("NoticeDialog--backdrop")).toBeDefined()
		ExpectFunction(#screenGuis()).toBe(Count)
		
		for _, ScreenGui in screenGuis() do
			ExpectFunction(({ [10] = true, [12] = true, [13] = true })[ScreenGui.DisplayOrder]).toBeNil()
		end
		ExpectFunction(RenderResult.container:FindFirstChildWhichIsA("ScreenGui", true)).toBeNil()
		ExpectFunction(SetupResult.overlay:FindFirstChildWhichIsA("ScreenGui", true)).toBeNil()
	end)
	ItFunction("draws pages in both panes reach the chrome's scroll-away drag; the support pane's controls over a hosted route, and an expanded pane over the inert content", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, false, 0)
		SetupResult.shell.navigation.navigate("Profile")
		local RenderResult = SetupResult.render()
		ExpectFunction(RenderResult.getByTestId("support-pane-close-button"):IsDescendantOf((RenderResult.getByTestId("SupportPane")))).toBe(true)
		ExpectFunction(RenderResult.queryByTestId("support-pane-back-button")).toBeNil()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.layoutMode.toggleSupportPaneMode("expanded")
		end)
		local ContentPaneByTestId = RenderResult.getByTestId("ContentPane")
		local SupportPaneByTestId = RenderResult.getByTestId("SupportPane")
		ExpectFunction({
			x = SupportPaneByTestId.Position.X.Offset,
			y = SupportPaneByTestId.Position.Y.Offset,
			width = SupportPaneByTestId.Size.X.Offset,
			height = SupportPaneByTestId.Size.Y.Offset
		}).toEqual({ x = 72, y = 0, width = 1108, height = 820 })
		ExpectFunction(ContentPaneByTestId.ZIndex < RenderResult.getByTestId("SupportPane").ZIndex).toBe(true)
		ExpectFunction(ContentPaneByTestId.Interactable).toBe(false)
		ExpectFunction(RenderResult.queryByTestId("support-pane-close-button")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("support-pane-expand-button")).toBeDefined()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.commands.close({ region = "support" })
		end)
		ExpectFunction(RenderResult.queryByTestId("support-pane-expand-button")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("ContentPane").Interactable).toBe(true)
	end)
	ItFunction("logs split-pane telemetry: support routes opened at mount and from none, and each control's press", function()
		-- upvalues: setup (upval), Jest (upval), ExpectFunction (upval), ActFunction (upval), Callback1 (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1000, 700)
		}, false, 0)
		local SplitPaneTelemetry = SetupResult.shell.splitPaneTelemetry
		local LogPaneControlPressed = Jest.spyOn(SplitPaneTelemetry, "logPaneControlPressed")
		local LogSupportRouteOpened = Jest.spyOn(SplitPaneTelemetry, "logSupportRouteOpened")
		SetupResult.shell.navigation.navigate("Profile")
		local RenderResult = SetupResult.render()
		ExpectFunction(LogSupportRouteOpened).toHaveBeenCalledTimes(1)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Friends")
		end)
		ExpectFunction(LogSupportRouteOpened).toHaveBeenCalledTimes(1)
		
		for _, value in {
			"support-pane-back-button",
			"support-pane-expand-button",
			"support-pane-expand-button"
		} do
			Callback1(RenderResult.getByTestId(value))
		end
		Callback1(RenderResult.getByTestId("support-pane-close-button"))
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Profile")
		end)
		ExpectFunction(LogSupportRouteOpened).toHaveBeenCalledTimes(2)
		local List = {}
		
		for _, call in LogPaneControlPressed.mock.calls do
			table.insert(List, call[1])
		end
		ExpectFunction(List).toEqual({ "back", "expand", "expand", "close" })
	end)
	ItFunction("renders a transient in Foundation's Sheet with its props over the page below; Dismissal removes it", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("Screen-Share"):IsDescendantOf((WithinResult.getByTestId("ShareSheet--center-sheet-container")))).toBe(true)
		ExpectFunction(RenderResult.getByTestId("Surface-Home").Visible).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.commands.dismiss()
		end)
		ExpectFunction(WithinResult.getByTestId("TransientBody-Share").Interactable).toBe(false)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
	end)
	
	for _, Vector in {
		{
			route = "Fit",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Fit",
			view = {
				scale = 1.5,
				engineDisplaySize = false,
				size = Vector2.new(1000, 700)
			}
		},
		{
			route = "Fit",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(500, 900)
			}
		},
		{
			route = "Share",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Share",
			view = {
				scale = 1.5,
				engineDisplaySize = false,
				size = Vector2.new(500, 400)
			}
		},
		{
			route = "Notice",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Notice",
			view = {
				scale = 1.5,
				engineDisplaySize = false,
				size = Vector2.new(500, 820)
			}
		},
		{
			route = "Fit",
			width = 429,
			view = {
				scale = 1.0667,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Share",
			width = 448,
			view = {
				scale = 1.0667,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Notice",
			width = 470,
			view = {
				scale = 1.0667,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			route = "Notice",
			width = 307,
			view = {
				scale = 1.0667,
				engineDisplaySize = false,
				size = Vector2.new(500, 820)
			}
		}
	} do
		ItFunction(`lays {Vector.route}'s body out at its derived width at {Vector.view.size.X} x {Vector.view.size.Y}, scale {Vector.view.scale}`, function()
			-- upvalues: setup (upval), Vector (copy), ActFunction (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), TokenScaleAtPreferenceModule (upval)
			local SetupResult = setup({
				engineDisplaySize = true,
				size = Vector.view.size,
				scale = Vector.view.scale
			}, true, 0)
			SetupResult.render()
			ActFunction(function()
				-- upvalues: SetupResult (copy), Vector (upval)
				SetupResult.shell.navigation.navigate(Vector.route)
			end)
			WaitForLayoutModule(SetupResult.overlay)
			local SurfacesResult = SetupResult.layout.surfaces(false)
			local Transient = SurfacesResult.transients[1] or SurfacesResult.appTransients[1]
			local ByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(`TransientBody-{Vector.route}`)
			ExpectFunction(ByTestId.AbsoluteSize.X).toBe(SetupResult.layout.entryWidthOf(Transient.entry)(false))
			
			if Vector.width ~= nil and TokenScaleAtPreferenceModule(Vector.view.scale) == Vector.view.scale then
				ExpectFunction(ByTestId.AbsoluteSize.X).toBe(Vector.width)
			end
		end)
	end
	for _, value in {
		{
			route = "Fit",
			container = "Sheet",
			size = Vector2.new(500, 900)
		},
		{
			route = "Fit",
			container = "Sheet",
			size = Vector2.new(1600, 900)
		},
		{
			route = "Share",
			container = "Sheet",
			size = Vector2.new(500, 900)
		},
		{
			route = "Notice",
			container = "Dialog",
			size = Vector2.new(500, 900)
		},
		{
			route = "Notice",
			container = "Dialog",
			size = Vector2.new(1600, 900)
		}
	} do
		ItFunction(`keeps the {value.route} {value.container} container's width from the first frame at {value.size.X}`, function()
			-- upvalues: setup (upval), value (copy), ReactTestingLibraryModule (upval), ExpectFunction (upval), ActFunction (upval), WaitForLayoutModule (upval)
			local SetupResult = setup({
				scale = 1,
				engineDisplaySize = true,
				reducedMotion = true,
				size = value.size
			}, true, 0)
			SetupResult.render()
			local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
			
			local function _()
				-- upvalues: WithinResult (copy), value (upval), ExpectFunction (upval)
				local QueryAllByTestIdResult = WithinResult.queryAllByTestId(`ShellFoundationContainer.{value.container}`)
				ExpectFunction(#QueryAllByTestIdResult).toBe(1)
				
				return QueryAllByTestIdResult[1]
			end
			
			ActFunction(function()
				-- upvalues: SetupResult (copy), value (upval)
				SetupResult.shell.navigation.navigate(value.route)
			end)
			local SurfacesResult = SetupResult.layout.surfaces(false)
			local EntryWidthOfResult = SetupResult.layout.entryWidthOf((SurfacesResult.transients[1] or SurfacesResult.appTransients[1]).entry)
			local QueryAllByTestIdResult = WithinResult.queryAllByTestId(`ShellFoundationContainer.{value.container}`)
			ExpectFunction(#QueryAllByTestIdResult).toBe(1)
			ExpectFunction(QueryAllByTestIdResult[1].Size.X.Offset).toBe(EntryWidthOfResult(false))
			WaitForLayoutModule(SetupResult.overlay)
			local QueryAllByTestIdResult1 = WithinResult.queryAllByTestId(`ShellFoundationContainer.{value.container}`)
			ExpectFunction(#QueryAllByTestIdResult1).toBe(1)
			ExpectFunction(QueryAllByTestIdResult1[1].AbsoluteSize.X).toBe(EntryWidthOfResult(false))
			ExpectFunction(WithinResult.getByTestId(`TransientBody-{value.route}`).AbsoluteSize.X).toBe(EntryWidthOfResult(false))
			
			for _, value1 in {
				Vector2.new(1600, 900),
				Vector2.new(700, 900),
				Vector2.new(1530, 900),
				Vector2.new(590, 900)
			} do
				ActFunction(function()
					-- upvalues: SetupResult (copy), value1 (copy)
					SetupResult.overlay.Size = UDim2.fromOffset(value1.X, value1.Y)
					SetupResult.display.setViewportSize(value1)
				end)
				local QueryAllByTestIdResult2 = WithinResult.queryAllByTestId(`ShellFoundationContainer.{value.container}`)
				ExpectFunction(#QueryAllByTestIdResult2).toBe(1)
				ExpectFunction(QueryAllByTestIdResult2[1].Size.X.Offset).toBe(EntryWidthOfResult(false))
				WaitForLayoutModule(SetupResult.overlay)
				local QueryAllByTestIdResult3 = WithinResult.queryAllByTestId(`ShellFoundationContainer.{value.container}`)
				ExpectFunction(#QueryAllByTestIdResult3).toBe(1)
				ExpectFunction(QueryAllByTestIdResult3[1].AbsoluteSize.X).toBe(EntryWidthOfResult(false))
				ExpectFunction(WithinResult.getByTestId(`TransientBody-{value.route}`).AbsoluteSize.X).toBe(EntryWidthOfResult(false))
			end
		end)
	end
	for _, value1 in {
		{
			kind = "drawer",
			route = "Menu",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			kind = "drawer",
			route = "Menu",
			view = {
				scale = 1.5,
				engineDisplaySize = false,
				size = Vector2.new(1000, 700)
			}
		},
		{
			kind = "drawer",
			route = "Menu",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(500, 900)
			}
		},
		{
			kind = "drawer",
			route = "Menu",
			view = {
				scale = 1.0667,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			kind = "companion",
			route = "Call",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			kind = "companion",
			route = "BigCall",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			kind = "companion",
			route = "BigCall",
			view = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(500, 900)
			}
		}
	} do
		ItFunction(`lays the {value1.kind} {value1.route}'s body out at its derived width at {value1.view.size.X} x {value1.view.size.Y}, scale {value1.view.scale}`, function()
			-- upvalues: setup (upval), value1 (copy), ActFunction (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
			local SetupResult = setup({
				engineDisplaySize = true,
				size = value1.view.size,
				scale = value1.view.scale
			}, true, 0)
			SetupResult.render()
			ActFunction(function()
				-- upvalues: value1 (upval), SetupResult (copy)
				if value1.kind == "drawer" then
					SetupResult.shell.requests.showDrawer("AppNavRail")
					
					return
				else
					SetupResult.shell.requests.showCompanion(value1.route)
				end
			end)
			WaitForLayoutModule(SetupResult.overlay)
			ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId(`Screen-{value1.route}`).AbsoluteSize.X).toBe(SetupResult.layout.entryWidthOf((if value1.kind == "drawer" then SetupResult.layout.drawer(false) else SetupResult.layout.appCompanion(false)).entry)(false))
		end)
	end
	ItFunction("derives a side sheet's body width from the viewport in the same update", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1000, 700)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Fit")
		end)
		local SurfacesResult = SetupResult.layout.surfaces(false)
		local EntryWidthOfResult = SetupResult.layout.entryWidthOf((SurfacesResult.transients[1] or SurfacesResult.appTransients[1]).entry)
		local EntryWidthOfResultResult = EntryWidthOfResult(false)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(1180, 820))
		end)
		ExpectFunction(EntryWidthOfResult(false) - EntryWidthOfResultResult).toBe(40)
	end)
	ItFunction("stacks the root's layers and draws the transients in Foundation's overlay above them (SPA-001)", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval), ReactTestingLibraryModule (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local Shell = SetupResult.render().container:FindFirstChild("Shell", true)
		local Panes = Shell:FindFirstChild("Panes", true)
		local AffixedLayer = Shell:FindFirstChild("AffixedLayer", true)
		ExpectFunction(Shell:FindFirstChild("BackgroundLayer").ZIndex < Panes.ZIndex).toBe(true)
		ExpectFunction(Panes.ZIndex < AffixedLayer.ZIndex).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local ShareSheetCenterSheetContainerByTestId = ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("ShareSheet--center-sheet-container")
		ExpectFunction(ShareSheetCenterSheetContainerByTestId:IsDescendantOf(Shell)).toBe(false)
		ExpectFunction(ShareSheetCenterSheetContainerByTestId:IsDescendantOf(SetupResult.overlay)).toBe(true)
	end)
	ItFunction("lays a side sheet's body out in Foundation's overlay, inside the sheet", function()
		-- upvalues: setup (upval), ActFunction (upval), WaitForLayoutModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Fit")
		end)
		WaitForLayoutModule(SetupResult.overlay)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		local FitSheetByTestId = WithinResult.getByTestId("FitSheet")
		local TransientBodyFitByTestId = WithinResult.getByTestId("TransientBody-Fit")
		ExpectFunction(TransientBodyFitByTestId.AbsoluteSize.X > 0).toBe(true)
		ExpectFunction(FitSheetByTestId.AbsolutePosition.X <= TransientBodyFitByTestId.AbsolutePosition.X).toBe(true)
		ExpectFunction(TransientBodyFitByTestId.AbsolutePosition.X + TransientBodyFitByTestId.AbsoluteSize.X <= FitSheetByTestId.AbsolutePosition.X + FitSheetByTestId.AbsoluteSize.X).toBe(true)
	end)
	ItFunction("lets Foundation place the same sheet as a bottom sheet on a phone in portrait", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("ShareSheet--gripper")).toBeDefined()
		ExpectFunction(WithinResult.queryByTestId("ShareSheet--center-sheet-container")).toBeNil()
		ExpectFunction(WithinResult.getByTestId("Screen-Share")).toBeDefined()
	end)
	ItFunction("shows the route's localized title in Sheet.Header, outside the scrolling content", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		local ShareSheetHeaderByTestId = WithinResult.getByTestId("ShareSheet--header")
		ExpectFunction(WithinResult.getByText("Share it"):IsDescendantOf(ShareSheetHeaderByTestId)).toBe(true)
		ExpectFunction(WithinResult.getByTestId("Screen-Share"):IsDescendantOf(ShareSheetHeaderByTestId)).toBe(false)
	end)
	ItFunction("draws Foundation's close X in a routed center Sheet's header", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		local ShareSheetHeaderCloseAffordanceByTestId = WithinResult.getByTestId("ShareSheet--header--close-affordance")
		ExpectFunction(ShareSheetHeaderCloseAffordanceByTestId.Visible).toBe(true)
		ExpectFunction(ShareSheetHeaderCloseAffordanceByTestId:IsDescendantOf(WithinResult.getByTestId("ShareSheet--header"))).toBe(true)
	end)
	ItFunction("keeps a Back-dismissed sheet mounted to animate out, and it takes no input", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("TransientBody-Share").Interactable).toBe(true)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(WithinResult.getByTestId("TransientBody-Share").Interactable).toBe(false)
	end)
	ItFunction("renders a dismissible Dialog with a backdrop and X; its X dismisses it", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Notice")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("NoticeDialog--backdrop")).toBeDefined()
		ExpectFunction(WithinResult.getByTestId("NoticeDialog--close-affordance")).toBeDefined()
		ExpectFunction(WithinResult.getByTestId("Screen-Notice")).toBeDefined()
	end)
	ItFunction("renders a non-dismissible Dialog with a backdrop, no X and the localized title", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Gate")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("GateDialog--backdrop")).toBeDefined()
		ExpectFunction(WithinResult.queryByTestId("GateDialog--close-affordance")).toBeNil()
		ExpectFunction(WithinResult.getByText("Age check"):IsDescendantOf(WithinResult.getByTestId("GateDialog--title"))).toBe(true)
		ExpectFunction(WithinResult.getByTestId("Screen-Gate"):IsDescendantOf(WithinResult.getByTestId("GateDialog--content"))).toBe(true)
		local GateDialogActionsByTestId = WithinResult.getByTestId("GateDialog--actions")
		ExpectFunction(GateDialogActionsByTestId:IsDescendantOf(WithinResult.getByTestId("GateDialog--content"))).toBe(true)
		ExpectFunction(WithinResult.getByText("Continue"):IsDescendantOf(GateDialogActionsByTestId)).toBe(true)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(WithinResult.queryByTestId("GateDialog--backdrop")).toBeDefined()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.goBack()
		end)
		ExpectFunction(WithinResult.queryByTestId("GateDialog--backdrop")).toBeNil()
	end)
	ItFunction("draws a Dialog over a Sheet, both mounted", function()
		-- upvalues: setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
			SetupResult.shell.navigation.navigate("Notice")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("ShareSheet--center-sheet-container")).toBeDefined()
		ExpectFunction(WithinResult.getByTestId("NoticeDialog--backdrop")).toBeDefined()
	end)
end)
DescribeFunction("progressive promotion", function()
	-- upvalues: FoundationModule (copy), TypedReactModule (copy), ActFunction (copy), List (copy), ItFunction (copy), setup (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), SettleEntriesModule (copy), Callback3 (copy)
	local function spyOnSheetRoot()
		-- upvalues: FoundationModule (upval), TypedReactModule (upval), ActFunction (upval), List (upval)
		local Root = FoundationModule.Sheet.Root
		local config = {
			props = nil,
			reports = {},
			report = function() end,
			snapPointRenders = {}
		}
		FoundationModule.Sheet.Root = TypedReactModule.forwardRef(function(Tbl, Ref)
			-- upvalues: config (copy), ActFunction (upval), TypedReactModule (upval), Root (copy)
			config.props = Tbl
			table.insert(config.snapPointRenders, Tbl.snapPoints)
			local Copy = table.clone(Tbl)
			Copy.ref = Ref
			
			if Tbl.onSnapPointChanged then
				local OnSnapPointChangedFunction = Tbl.onSnapPointChanged
				
				function Copy.onSnapPointChanged(p1, p2)
					-- upvalues: config (upval), OnSnapPointChangedFunction (copy)
					table.insert(config.reports, p2)
					OnSnapPointChangedFunction(p1, p2)
				end
				
				function config.report(p1)
					-- upvalues: ActFunction (upval), Tbl (copy), config (upval), OnSnapPointChangedFunction (copy)
					ActFunction(function()
						-- upvalues: Tbl (upval), p1 (copy), config (upval), OnSnapPointChangedFunction (upval)
						local SnapPoint = Tbl.snapPoints[p1]
						table.insert(config.reports, p1)
						OnSnapPointChangedFunction(SnapPoint, p1)
					end)
				end
			end
			return TypedReactModule.createElement(Root, Copy)
		end)
		table.insert(List, function()
			-- upvalues: FoundationModule (upval), Root (copy)
			FoundationModule.Sheet.Root = Root
		end)
		
		return config
	end
	
	ItFunction("promotes at once when the user raises the Sheet to full height; Back returns without it", function()
		-- upvalues: spyOnSheetRoot (copy), setup (upval), ActFunction (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), SettleEntriesModule (upval), Callback3 (upval)
		local SpyOnSheetRootResult = spyOnSheetRoot()
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Peek")
		end)
		local WithinResult = ReactTestingLibraryModule.within(SetupResult.overlay)
		ExpectFunction(WithinResult.getByTestId("PeekSheet--gripper")).toBeDefined()
		ExpectFunction(SpyOnSheetRootResult.reports).toEqual({ 1 })
		SpyOnSheetRootResult.report(2)
		ExpectFunction(SetupResult.shell.navigation.isOnScreen("Peek")(false)).toBe(true)
		SpyOnSheetRootResult.report(3)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Insights")
		ExpectFunction(SetupResult.shell.state.activeContext(false).entryType).toBe("contextual")
		ExpectFunction(SpyOnSheetRootResult.props.isOpen).toBe(false)
		ExpectFunction(WithinResult.getByTestId("TransientBody-Peek").Interactable).toBe(false)
		SettleEntriesModule(SetupResult.layout, Callback3)
		ExpectFunction(RenderResult.getByTestId("Surface-Insights").Visible).toBe(true)
		ExpectFunction(WithinResult.getByTestId("PeekSheet--gripper")).toBeDefined()
		ActFunction(function()
			-- upvalues: SpyOnSheetRootResult (copy)
			SpyOnSheetRootResult.props.onClose()
		end)
		ExpectFunction(WithinResult.queryByTestId("TransientBody-Peek")).toBeNil()
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(WithinResult.queryByTestId("TransientBody-Peek")).toBeNil()
	end)
	ItFunction("does not promote on Foundation's re-snap to the default when the snap points change", function()
		-- upvalues: spyOnSheetRoot (copy), setup (upval), ActFunction (upval), Callback3 (upval), ExpectFunction (upval)
		local SpyOnSheetRootResult = spyOnSheetRoot()
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Peek")
		end)
		SpyOnSheetRootResult.report(2)
		local CountReports = #SpyOnSheetRootResult.reports
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.overlay.Size = UDim2.fromOffset(390, 600)
		end)
		Callback3(function()
			-- upvalues: ExpectFunction (upval), SpyOnSheetRootResult (copy), CountReports (copy)
			ExpectFunction(CountReports < #SpyOnSheetRootResult.reports).toBe(true)
		end)
		ExpectFunction(SpyOnSheetRootResult.reports[#SpyOnSheetRootResult.reports]).toBe(1)
		ExpectFunction(SetupResult.shell.navigation.isOnScreen("Peek")(false)).toBe(true)
		SpyOnSheetRootResult.report(3)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Insights")
	end)
	ItFunction("does not promote while a Dialog is above the Sheet", function()
		-- upvalues: spyOnSheetRoot (copy), setup (upval), ActFunction (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SpyOnSheetRootResult = spyOnSheetRoot()
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Peek")
			SetupResult.shell.navigation.navigate("Notice")
		end)
		SpyOnSheetRootResult.report(3)
		ExpectFunction(SetupResult.shell.navigation.isOnScreen("Peek")(false)).toBe(true)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(ReactTestingLibraryModule.within(SetupResult.overlay).getByTestId("TransientBody-Peek")).toBeDefined()
	end)
	ItFunction("never promotes a Sheet without promotesTo, whatever Foundation reports", function()
		-- upvalues: spyOnSheetRoot (copy), setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SpyOnSheetRootResult = spyOnSheetRoot()
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844)
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Share")
		end)
		ActFunction(function()
			-- upvalues: SpyOnSheetRootResult (copy)
			SpyOnSheetRootResult.props.onSnapPointChanged(5000, 1)
		end)
		ExpectFunction(SetupResult.shell.navigation.isOnScreen("Share")(false)).toBe(true)
		ExpectFunction(SetupResult.shell.state.activeContext(false).entryType).toBe("global")
	end)
	
	local function openContentFit(p1, TopInset)
		-- upvalues: spyOnSheetRoot (copy), setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SpyOnSheetRootResult = spyOnSheetRoot()
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(390, 844),
			topInset = TopInset
		}, true, 0)
		SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy), p1 (copy)
			SetupResult.shell.navigation.navigate(p1)
		end)
		local Height = SetupResult.layout.activeChromeLayout(false).getHeight(false)
		ExpectFunction(Height > 0).toBe(true)
		
		return SpyOnSheetRootResult, SetupResult, SetupResult.overlay.AbsoluteSize.Y - Height
	end
	
	local function _(p1, p2)
		-- upvalues: ActFunction (upval)
		ActFunction(function()
			-- upvalues: p1 (copy), p2 (copy)
			p1.props.onSnapPointChanged(p2, 1)
		end)
	end
	
	ItFunction("stops a content-fit Sheet below the top bar when its content is taller, and fits shorter content", function()
		-- upvalues: openContentFit (copy), ActFunction (upval), ExpectFunction (upval)
		local Fit, _, Fit3 = openContentFit("Fit")
		local FitDelta = Fit3 - 10
		ActFunction(function()
			-- upvalues: Fit (copy), FitDelta (copy)
			Fit.props.onSnapPointChanged(FitDelta, 1)
		end)
		ExpectFunction(Fit.props.snapPoints).toBeNil()
		local NewFit = Fit3 + 200
		ActFunction(function()
			-- upvalues: Fit (copy), NewFit (copy)
			Fit.props.onSnapPointChanged(NewFit, 1)
		end)
		ExpectFunction(Fit.props.snapPoints).toEqual({ Fit3 })
	end)
	ItFunction("stops a content-fit Sheet below the top bar when the device top inset lies outside the gui", function()
		-- upvalues: openContentFit (copy), ActFunction (upval), ExpectFunction (upval)
		local Fit, _, Fit3 = openContentFit("Fit", 62)
		local NewFit = Fit3 + 200
		ActFunction(function()
			-- upvalues: Fit (copy), NewFit (copy)
			Fit.props.onSnapPointChanged(NewFit, 1)
		end)
		ExpectFunction(Fit.props.snapPoints).toEqual({ Fit3 })
	end)
	ItFunction("stops a content-fit Sheet below the bar, not below the bar plus the content bleed", function()
		-- upvalues: openContentFit (copy), ActFunction (upval), ExpectFunction (upval)
		local Fit, Fit2, Fit3 = openContentFit("Fit")
		local ActiveChromeLayoutResult = Fit2.layout.activeChromeLayout(false)
		ActFunction(function()
			-- upvalues: Fit2 (copy), ActiveChromeLayoutResult (copy)
			Fit2.chromeLayout.setContentBleed({ top = 47, bottom = 0 })
			ActiveChromeLayoutResult.setHeight(ActiveChromeLayoutResult.getHeight(false) + 47)
		end)
		local NewFit = Fit3 + 200
		ActFunction(function()
			-- upvalues: Fit (copy), NewFit (copy)
			Fit.props.onSnapPointChanged(NewFit, 1)
		end)
		ExpectFunction(Fit.props.snapPoints).toEqual({ Fit3 })
	end)
	ItFunction("caps a route's snap points below the top bar", function()
		-- upvalues: openContentFit (copy), ExpectFunction (upval)
		local Peek, Peek2, Peek3 = openContentFit("Peek")
		local Y: number = Peek2.screen.AbsoluteSize.Y
		ExpectFunction(Peek.props.snapPoints).toEqual({ 0.3 * Y, 0.6 * Y, Peek3 })
	end)
	ItFunction("passes a route's capped snap points on the first render of its Sheet", function()
		-- upvalues: openContentFit (copy), ExpectFunction (upval)
		local Peek, Peek2 = openContentFit("Peek")
		ExpectFunction(#Peek.snapPointRenders > 0).toBe(true)
		
		for _, snapPointRender in Peek.snapPointRenders do
			ExpectFunction(snapPointRender).toEqual(Peek.props.snapPoints)
		end
		ExpectFunction(Peek2.overlay.AbsoluteSize.Y > 0).toBe(true)
	end)
	ItFunction("keeps Foundation's full screen for a route that opts in, without passing the option on", function()
		-- upvalues: openContentFit (copy), ActFunction (upval), ExpectFunction (upval)
		local Cover = openContentFit("Cover")
		local v1 = 5000
		ActFunction(function()
			-- upvalues: Cover (copy), v1 (copy)
			Cover.props.onSnapPointChanged(v1, 1)
		end)
		ExpectFunction(Cover.props.snapPoints).toBeNil()
		ExpectFunction(Cover.props.fullScreen).toBeNil()
	end)
end)
DescribeFunction("transitions", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ActFunction (copy), SettleEntriesModule (copy), Callback3 (copy), t (copy), ClaimTetheredModule (copy)
	ItFunction("blocks the outgoing page's input from the state change on, before React redraws; the incoming page takes input", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		local SurfaceHomeByTestId = RenderResult.getByTestId("Surface-Home")
		ExpectFunction(SurfaceHomeByTestId.Interactable).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		local SurfaceDetailsByTestId = RenderResult.getByTestId("Surface-Details")
		ExpectFunction(SurfaceHomeByTestId.Interactable).toBe(false)
		ExpectFunction(SurfaceHomeByTestId.Visible).toBe(false)
		ExpectFunction(SurfaceDetailsByTestId.Visible).toBe(false)
		ExpectFunction(SurfaceDetailsByTestId.Parent.Parent.Visible).toBe(true)
		SettleEntriesModule(SetupResult.layout, Callback3)
		ExpectFunction(SurfaceHomeByTestId.Visible).toBe(false)
		ExpectFunction(RenderResult.getByTestId("Surface-Details").Visible).toBe(true)
		ExpectFunction(RenderResult.getByTestId("Surface-Details").Interactable).toBe(true)
	end)
	ItFunction("applies a tab tap made mid-push and draws the latest state (lua-apps src/internal/LuaApp/Modules/LuaApp/Components/AppContainer.lua:1123 drops it)", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		SetupResult.shell.navigation.navigate("Details")
		SetupResult.shell.commands.pressTab("Home")
		ActFunction(function() end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(RenderResult.queryByTestId("Surface-Details")).toBeNil()
		local SurfaceHomeByTestId = RenderResult.getByTestId("Surface-Home")
		ExpectFunction(SurfaceHomeByTestId.Visible).toBe(true)
		ExpectFunction(SurfaceHomeByTestId.Interactable).toBe(true)
	end)
	ItFunction("pops again on a second Back mid-transition (B and Escape, makeBackButton.lua:81-82, 348: lua-apps drops it)", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Profile")
		end)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Home")
		ExpectFunction(RenderResult.queryByTestId("Surface-Details")).toBeNil()
		ExpectFunction(RenderResult.getByTestId("Surface-Home").Interactable).toBe(true)
	end)
	ItFunction("provides shell.tethered to pages: a claim on it opens, and Back closes it", function()
		-- upvalues: setup (upval), ExpectFunction (upval), t (upval), ClaimTetheredModule (upval), ActFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		SetupResult.render()
		ExpectFunction(t.Home).toBe(SetupResult.shell.tethered)
		local Home, Home2 = ClaimTetheredModule(t.Home, nil, "Home")
		ExpectFunction(Home.isOpen(false)).toBe(false)
		ActFunction(function()
			-- upvalues: Home (copy)
			Home.toggle()
		end)
		ExpectFunction(SetupResult.shell.tethered.openKey(false)).toBe("Home")
		ExpectFunction(Home.isOpen(false)).toBe(true)
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), SetupResult (copy)
			ExpectFunction(SetupResult.shell.commands.handleBackButton()).toBe(true)
		end)
		ExpectFunction(Home.isOpen(false)).toBe(false)
		Home2()
	end)
end)
DescribeFunction("page motion", function()
	-- upvalues: List (copy), ActFunction (copy), OtterModule (copy), ItFunction (copy), setup (copy), SettleEntriesModule (copy), Callback3 (copy), ExpectFunction (copy), Tbl (copy), config (copy), countShellEffects (copy), Flag (ref), Callback1 (copy)
	local UserGameSettings = UserSettings():GetService("UserGameSettings")
	
	local function _()
		-- upvalues: UserGameSettings (copy), List (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
	end
	
	local _ = function(p1)
		-- upvalues: ActFunction (upval), OtterModule (upval)
		ActFunction(function()
			-- upvalues: p1 (copy), OtterModule (upval)
			for _ = 1, p1 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
	end
	
	local _ = function(p2)
		return p2.Parent.Parent
	end
	
	local _ = function(p2)
		return p2.Parent:FindFirstChild("Cover"), (p2.Parent.Parent:FindFirstChild("Header"))
	end
	
	ItFunction("slides a pushed page in from its first visible frame, its cover stopping at its bar, then rests", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), ExpectFunction (upval), OtterModule (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local SurfaceDetailsByTestId = RenderResult.getByTestId("Surface-Details")
		local Cover = SurfaceDetailsByTestId.Parent:FindFirstChild("Cover")
		local Header = SurfaceDetailsByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceDetailsByTestId.Visible).toBe(true)
		ExpectFunction(SurfaceDetailsByTestId.Position.X.Offset > 0).toBe(true)
		ExpectFunction(Cover.Visible).toBe(true)
		ExpectFunction(Cover.ZIndex < Header.ZIndex).toBe(true)
		ExpectFunction(SurfaceDetailsByTestId.Parent.ClipsDescendants).toBe(true)
		local Parent = SurfaceDetailsByTestId.Parent
		while Parent:FindFirstChild("Header") == nil do
			Parent = Parent.Parent
		end
		ExpectFunction(Parent.ClipsDescendants).toBe(false)
		ExpectFunction(Header.ClipsDescendants).toBe(false)
		local v1 = 60
		ActFunction(function()
			-- upvalues: v1 (copy), OtterModule (upval)
			for _ = 1, v1 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(SurfaceDetailsByTestId.Position).toEqual(UDim2.fromOffset(0, 0))
		ExpectFunction(Cover.Visible).toBe(false)
		ExpectFunction(SurfaceDetailsByTestId.Parent.ClipsDescendants).toBe(false)
	end)
	
	local function drawnBarOf(Header)
		if Header == nil then
			return nil
		end
		for _, descendant in Header:GetDescendants() do
			if game:GetService("CollectionService"):HasTag(descendant, "data-testid=AppTopBar") then
				return descendant
			end
		end
		return nil
	end
	
	local _ = function(Frame: Frame)
		return {
			x = Frame.AbsolutePosition.X,
			y = Frame.AbsolutePosition.Y,
			width = Frame.AbsoluteSize.X,
			height = Frame.AbsoluteSize.Y
		}
	end
	
	local function overlapArea(Vector, Vector1): number
		local SmallestDelta = math.min(Vector.x + Vector.width, Vector1.x + Vector1.width) - math.max(Vector.x, Vector1.x)
		local SmallestDelta1 = math.min(Vector.y + Vector.height, Vector1.y + Vector1.height) - math.max(Vector.y, Vector1.y)
		
		return if SmallestDelta > 0 and SmallestDelta1 > 0 then SmallestDelta * SmallestDelta1 else 0
	end
	
	local function sampleMotion(p2, RenderResult, Details, Home, p3)
		-- upvalues: ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), drawnBarOf (copy), OtterModule (upval)
		local Header = RenderResult.getByTestId(`Surface-{Home}`).Parent.Parent:FindFirstChild("Header")
		ActFunction(p3)
		SettleEntriesModule(p2.layout, Callback3)
		local Key = p2.shell.active(false).activePage.key
		local Parent = RenderResult.getByTestId(`Surface-{Details}`).Parent.Parent
		local Cover = Parent:FindFirstChild("Body"):FindFirstChild("Cover")
		local Header1 = Parent:FindFirstChild("Header")
		local List = {}
		
		for _ = 0, 60 do
			local Vector = {
				x = Parent.AbsolutePosition.X,
				y = Parent.AbsolutePosition.Y,
				width = Parent.AbsoluteSize.X,
				height = Parent.AbsoluteSize.Y
			}
			local Height = p2.layout.chromeLayoutOf(Key).getHeight(false)
			local DrawnBarOfResult = drawnBarOf(Header1)
			local Config = if DrawnBarOfResult == nil then {
				height = 0,
				x = Vector.x,
				y = Vector.y,
				width = Vector.width
			} else {
				x = DrawnBarOfResult.AbsolutePosition.X,
				y = DrawnBarOfResult.AbsolutePosition.Y,
				width = DrawnBarOfResult.AbsoluteSize.X,
				height = DrawnBarOfResult.AbsoluteSize.Y
			}
			local Height1 = Config.height
			table.insert(List, {
				isCoverVisible = Cover.Visible,
				cover = {
					x = Cover.AbsolutePosition.X,
					y = Cover.AbsolutePosition.Y,
					width = Cover.AbsoluteSize.X,
					height = Cover.AbsoluteSize.Y
				},
				contentArea = {
					x = Vector.x,
					y = Vector.y + Height1,
					width = Vector.width,
					height = Vector.height - Height1
				},
				bar = Config,
				layoutBarHeight = Height,
				isIncomingBarShown = Header1 ~= nil and Header1.Visible,
				isOutgoingBarShown = Header.Parent ~= nil and Header.Visible
			})
			local v2 = 1
			ActFunction(function()
				-- upvalues: v2 (copy), OtterModule (upval)
				for _ = 1, v2 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
		end
		return List
	end
	
	for _, value in {
		{
			name = "narrow slide push",
			isPush = true,
			size = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(820, 1180)
			}
		},
		{
			name = "narrow slide pop",
			isPush = false,
			size = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(820, 1180)
			}
		},
		{
			name = "wide fade push",
			isPush = true,
			size = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		},
		{
			name = "wide fade pop",
			isPush = false,
			size = {
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(1180, 820)
			}
		}
	} do
		ItFunction(`keeps the cover off the bar and switches both bars in one frame on a {value.name}`, function()
			-- upvalues: UserGameSettings (copy), List (upval), setup (upval), value (copy), ActFunction (upval), OtterModule (upval), SettleEntriesModule (upval), Callback3 (upval), sampleMotion (copy), overlapArea (copy), ExpectFunction (upval)
			local ReducedMotion = UserGameSettings.ReducedMotion
			UserGameSettings.ReducedMotion = false
			table.insert(List, function()
				-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
				UserGameSettings.ReducedMotion = ReducedMotion
			end)
			local SetupResult = setup(value.size, true, 0)
			local RenderResult = SetupResult.render()
			local v3 = 60
			ActFunction(function()
				-- upvalues: v3 (copy), OtterModule (upval)
				for _ = 1, v3 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
			
			if not value.isPush then
				ActFunction(function()
					-- upvalues: SetupResult (copy)
					SetupResult.shell.navigation.navigate("Details")
				end)
				SettleEntriesModule(SetupResult.layout, Callback3)
				local v4 = 60
				ActFunction(function()
					-- upvalues: v4 (copy), OtterModule (upval)
					for _ = 1, v4 do
						OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
					end
				end)
			end
			local SampleMotionResult = sampleMotion(SetupResult, RenderResult, if value.isPush then "Details" else "Home", if value.isPush then "Home" else "Details", function()
				-- upvalues: value (upval), SetupResult (copy)
				if value.isPush then
					SetupResult.shell.navigation.navigate("Details")
					
					return
				else
					SetupResult.shell.navigation.goBack()
				end
			end)
			local List1 = {}
			local Covers = {}
			local ContentAreas = {}
			local v5 = nil
			local v6 = nil
			
			for i, value1 in SampleMotionResult do
				if value1.isCoverVisible then
					table.insert(List1, (overlapArea(value1.cover, value1.bar)))
					table.insert(Covers, value1.cover)
					table.insert(ContentAreas, value1.contentArea)
				end
				if v5 == nil and not value1.isOutgoingBarShown then
					v5 = i
				end
				if v6 == nil and value1.isIncomingBarShown then
					v6 = i
				end
			end
			ExpectFunction(SampleMotionResult[1].isCoverVisible).toBe(true)
			ExpectFunction(SampleMotionResult[#SampleMotionResult].isCoverVisible).toBe(false)
			ExpectFunction(SampleMotionResult[1].bar.height > 0).toBe(true)
			ExpectFunction(SampleMotionResult[1].bar.height).toBe(SampleMotionResult[1].layoutBarHeight)
			ExpectFunction(SampleMotionResult[1].bar.y).toBe(SampleMotionResult[1].contentArea.y - SampleMotionResult[1].bar.height)
			ExpectFunction(List1).toEqual(table.create(#List1, 0))
			ExpectFunction(Covers).toEqual(ContentAreas)
			ExpectFunction(v5).toBe(1)
			ExpectFunction(v6).toBe(1)
		end)
	end
	ItFunction("covers the whole frame of an incoming page that has no bar", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), sampleMotion (copy), ExpectFunction (upval), drawnBarOf (copy)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		local v7 = 60
		ActFunction(function()
			-- upvalues: v7 (copy), OtterModule (upval)
			for _ = 1, v7 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Top = sampleMotion(SetupResult, RenderResult, "Top", "Home", function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Top")
		end)
		ExpectFunction((drawnBarOf(RenderResult.getByTestId("Surface-Top").Parent.Parent:FindFirstChild("Header")))).toBeNil()
		ExpectFunction(Top[1].isCoverVisible).toBe(true)
		ExpectFunction(Top[#Top].isCoverVisible).toBe(false)
		local Covers = {}
		local List1 = {}
		
		for _, value in Top do
			if value.isCoverVisible then
				table.insert(Covers, value.cover)
				table.insert(List1, {
					x = value.contentArea.x,
					y = value.contentArea.y,
					width = value.contentArea.width,
					height = value.contentArea.height
				})
				ExpectFunction(value.bar.height).toBe(0)
			end
		end
		ExpectFunction(Covers).toEqual(List1)
	end)
	ItFunction("shows the covered page's bar exactly as it was after a push and a pop", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), SettleEntriesModule (upval), Callback3 (upval), ExpectFunction (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		local v8 = 60
		ActFunction(function()
			-- upvalues: v8 (copy), OtterModule (upval)
			for _ = 1, v8 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local Header = RenderResult.getByTestId("Surface-Home").Parent.Parent:FindFirstChild("Header")
		
		local function _()
			-- upvalues: Header (copy)
			return {
				rect = {
					x = Header.AbsolutePosition.X,
					y = Header.AbsolutePosition.Y,
					width = Header.AbsoluteSize.X,
					height = Header.AbsoluteSize.Y
				},
				isShown = Header.Visible,
				content = Header:GetDescendants()
			}
		end
		
		local config = {
			rect = {
				x = Header.AbsolutePosition.X,
				y = Header.AbsolutePosition.Y,
				width = Header.AbsoluteSize.X,
				height = Header.AbsoluteSize.Y
			},
			isShown = Header.Visible,
			content = Header:GetDescendants()
		}
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local v9 = 60
		ActFunction(function()
			-- upvalues: v9 (copy), OtterModule (upval)
			for _ = 1, v9 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.goBack()
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local v10 = 60
		ActFunction(function()
			-- upvalues: v10 (copy), OtterModule (upval)
			for _ = 1, v10 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction({
			rect = {
				x = Header.AbsolutePosition.X,
				y = Header.AbsolutePosition.Y,
				width = Header.AbsoluteSize.X,
				height = Header.AbsoluteSize.Y
			},
			isShown = Header.Visible,
			content = Header:GetDescendants()
		}).toEqual(config)
		ExpectFunction(config.isShown).toBe(true)
	end)
	ItFunction("fades a pushed page in with no slide under the rail, the wide layout", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), ExpectFunction (upval), OtterModule (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local SurfaceDetailsByTestId = RenderResult.getByTestId("Surface-Details")
		local Cover = SurfaceDetailsByTestId.Parent:FindFirstChild("Cover")
		local _ = SurfaceDetailsByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceDetailsByTestId.Visible).toBe(true)
		ExpectFunction(SurfaceDetailsByTestId.Position).toEqual(UDim2.fromOffset(0, 0))
		ExpectFunction(Cover.Visible).toBe(true)
		ExpectFunction(SurfaceDetailsByTestId.Parent.ClipsDescendants).toBe(false)
		local v11 = 60
		ActFunction(function()
			-- upvalues: v11 (copy), OtterModule (upval)
			for _ = 1, v11 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(Cover.Visible).toBe(false)
	end)
	ItFunction("fades both panes when one Screen Switch reveals new tops in both (split)", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), OtterModule (upval), ExpectFunction (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Profile")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Avatar")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Friends")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local v12 = 60
		ActFunction(function()
			-- upvalues: v12 (copy), OtterModule (upval)
			for _ = 1, v12 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local SurfaceHomeByTestId = RenderResult.getByTestId("Surface-Home")
		local _ = SurfaceHomeByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceHomeByTestId.Parent:FindFirstChild("Cover").Visible).toBe(true)
		local SurfaceProfileByTestId = RenderResult.getByTestId("Surface-Profile")
		local _ = SurfaceProfileByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceProfileByTestId.Parent:FindFirstChild("Cover").Visible).toBe(true)
	end)
	ItFunction("fades a View Switch under the cover below the container's unchanged bar, in place", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), OtterModule (upval), ExpectFunction (upval), drawnBarOf (copy)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Feed")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local v13 = 60
		ActFunction(function()
			-- upvalues: v13 (copy), OtterModule (upval)
			for _ = 1, v13 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Fresh")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local SurfaceFreshByTestId = RenderResult.getByTestId("Surface-Fresh")
		local Cover = SurfaceFreshByTestId.Parent:FindFirstChild("Cover")
		local Header = SurfaceFreshByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceFreshByTestId.Position).toEqual(UDim2.fromOffset(0, 0))
		ExpectFunction(Cover.Visible).toBe(true)
		ExpectFunction(Cover.ZIndex < Header.ZIndex).toBe(true)
		local Parent = SurfaceFreshByTestId.Parent
		local Vector = {
			x = Parent.AbsolutePosition.X,
			y = Parent.AbsolutePosition.Y,
			width = Parent.AbsoluteSize.X,
			height = Parent.AbsoluteSize.Y
		}
		local DrawnBarOfResult = drawnBarOf(Header)
		local Config = if DrawnBarOfResult == nil then {
			height = 0,
			x = Vector.x,
			y = Vector.y,
			width = Vector.width
		} else {
			x = DrawnBarOfResult.AbsolutePosition.X,
			y = DrawnBarOfResult.AbsolutePosition.Y,
			width = DrawnBarOfResult.AbsoluteSize.X,
			height = DrawnBarOfResult.AbsoluteSize.Y
		}
		ExpectFunction(Config.height).toBe((SetupResult.layout.chromeLayoutOf(SetupResult.shell.active(false).activePage.key).getHeight(false)))
		ExpectFunction({
			x = Cover.AbsolutePosition.X,
			y = Cover.AbsolutePosition.Y,
			width = Cover.AbsoluteSize.X,
			height = Cover.AbsoluteSize.Y
		}).toEqual({
			x = Vector.x,
			y = Vector.y + Config.height,
			width = Vector.width,
			height = Vector.height - Config.height
		})
	end)
	ItFunction("animates a push with one motor for its one pane and renders no page while it moves", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), SettleEntriesModule (upval), Callback3 (upval), Tbl (upval), ExpectFunction (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		SetupResult.render()
		local v14 = 60
		ActFunction(function()
			-- upvalues: v14 (copy), OtterModule (upval)
			for _ = 1, v14 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local DevAnimationStepSignal = OtterModule.__devAnimationStepSignal
		local ConnectFunction = DevAnimationStepSignal.Connect
		local Count = 0
		
		function DevAnimationStepSignal.Connect(...)
			-- upvalues: Count (ref), ConnectFunction (copy)
			Count += 1
			
			return ConnectFunction(...)
		end
		
		table.insert(List, function()
			-- upvalues: DevAnimationStepSignal (copy), ConnectFunction (copy)
			DevAnimationStepSignal.Connect = ConnectFunction
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local Copy = table.clone(Tbl)
		local v15 = 60
		ActFunction(function()
			-- upvalues: v15 (copy), OtterModule (upval)
			for _ = 1, v15 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Tbl).toEqual(Copy)
	end)
	
	for _, value1 in { true, false } do
		ItFunction(`renders the shell 5 times and the covered page 0 times on a push, the shell 2 times on a pop back ({if value1 then "with" else "without"} motion)`, function()
			-- upvalues: value1 (copy), UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), config (upval), Tbl (upval), countShellEffects (upval), SettleEntriesModule (upval), Callback3 (upval), ExpectFunction (upval)
			if value1 then
				local ReducedMotion = UserGameSettings.ReducedMotion
				UserGameSettings.ReducedMotion = false
				table.insert(List, function()
					-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
					UserGameSettings.ReducedMotion = ReducedMotion
				end)
			end
			local SetupResult = setup({
				scale = 1,
				engineDisplaySize = false,
				size = Vector2.new(820, 1180)
			}, true, 0)
			local RenderResult = SetupResult.render()
			local v16 = 60
			ActFunction(function()
				-- upvalues: v16 (copy), OtterModule (upval)
				for _ = 1, v16 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
			
			local function takeRenders()
				-- upvalues: config (upval), Tbl (upval)
				local config1 = {
					splitPaneLayout = config.splitPaneLayout,
					headerKeyFrame = config.headerKeyFrame,
					entryFrame = table.clone(config.entryFrame),
					page = table.clone(Tbl)
				}
				config.splitPaneLayout = 0
				config.headerKeyFrame = 0
				table.clear(config.entryFrame)
				table.clear(Tbl)
				
				return config1
			end
			
			takeRenders()
			local CountShellEffectsResult = countShellEffects()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.navigate("Details")
			end)
			SettleEntriesModule(SetupResult.layout, Callback3)
			local v17 = 60
			ActFunction(function()
				-- upvalues: v17 (copy), OtterModule (upval)
				for _ = 1, v17 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
			local CountShellEffectsResultResult = CountShellEffectsResult()
			ExpectFunction(RenderResult.getByTestId("Surface-Home").Visible).toBe(false)
			ExpectFunction(CountShellEffectsResultResult).toEqual({ effects = 11, subscriptions = 8 })
			ExpectFunction((takeRenders())).toEqual({
				splitPaneLayout = 3,
				headerKeyFrame = 1,
				entryFrame = { Details = 1 },
				page = { Details = 1 }
			})
			local CountShellEffectsResult1 = countShellEffects()
			ActFunction(function()
				-- upvalues: SetupResult (copy)
				SetupResult.shell.navigation.goBack()
			end)
			SettleEntriesModule(SetupResult.layout, Callback3)
			local v18 = 60
			ActFunction(function()
				-- upvalues: v18 (copy), OtterModule (upval)
				for _ = 1, v18 do
					OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
				end
			end)
			local CountShellEffectsResultResult1 = CountShellEffectsResult1()
			ExpectFunction(RenderResult.getByTestId("Surface-Home").Visible).toBe(true)
			ExpectFunction((takeRenders())).toEqual({
				splitPaneLayout = 2,
				headerKeyFrame = 0,
				entryFrame = {},
				page = {}
			})
			ExpectFunction(CountShellEffectsResultResult1).toEqual({ effects = 0, subscriptions = 0 })
		end)
	end
	local _ = function(p4)
		return (p4.Parent:FindFirstChild("ContentCover"))
	end
	
	local _ = function(p4): number
		return #p4.Parent:GetChildren() + #p4.Parent.Parent:GetChildren()
	end
	
	local function pushSlow()
		-- upvalues: setup (upval), ActFunction (upval), OtterModule (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		local v18 = 60
		ActFunction(function()
			-- upvalues: v18 (copy), OtterModule (upval)
			for _ = 1, v18 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Slow")
		end)
		
		return SetupResult, RenderResult, (RenderResult.getByTestId("Surface-Slow"))
	end
	
	ItFunction("starts a push's motion on its commit frame with an empty body while its data waits", function()
		-- upvalues: UserGameSettings (copy), List (upval), pushSlow (copy), ExpectFunction (upval), ActFunction (upval), OtterModule (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local PushSlowResult, PushSlowResult2, PushSlowResult3 = pushSlow()
		local Parent = PushSlowResult3.Parent.Parent
		local Cover = PushSlowResult3.Parent:FindFirstChild("Cover")
		local Header = PushSlowResult3.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(PushSlowResult2.getByTestId("Surface-Home").Visible).toBe(false)
		ExpectFunction(Parent.Visible).toBe(true)
		ExpectFunction(Header.Visible).toBe(true)
		ExpectFunction(PushSlowResult3.Visible).toBe(false)
		ExpectFunction(PushSlowResult2.getByTestId("LoadingHost-Slow").Visible).toBe(true)
		ExpectFunction(PushSlowResult3.Position.X.Offset > 0).toBe(true)
		ExpectFunction(Cover.Visible).toBe(true)
		local v19 = 60
		ActFunction(function()
			-- upvalues: v19 (copy), OtterModule (upval)
			for _ = 1, v19 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(PushSlowResult3.Visible).toBe(false)
		ExpectFunction(PushSlowResult3.Position).toEqual(UDim2.fromOffset(0, 0))
		ExpectFunction(Cover.Visible).toBe(false)
		ExpectFunction(Parent.Visible).toBe(true)
		ExpectFunction(PushSlowResult.layout.reveal(PushSlowResult.shell.active(false).activePage).isShown(false)).toBe(false)
	end)
	ItFunction("fades a waiting page's content in through the cover under its bar on the frame its step shows it", function()
		-- upvalues: UserGameSettings (copy), List (upval), pushSlow (copy), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), Flag (upval), SettleEntriesModule (upval), Callback3 (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local PushSlowResult, PushSlowResult2, PushSlowResult3 = pushSlow()
		local _ = PushSlowResult3.Parent.Parent:FindFirstChild("Header")
		local BackgroundTransparency = PushSlowResult3.Parent:FindFirstChild("Cover").BackgroundTransparency
		local v20 = 60
		ActFunction(function()
			-- upvalues: v20 (copy), OtterModule (upval)
			for _ = 1, v20 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		local _ = PushSlowResult3.Parent:FindFirstChild("Cover")
		local Header = PushSlowResult3.Parent.Parent:FindFirstChild("Header")
		local v21 = #PushSlowResult3.Parent:GetChildren() + #PushSlowResult3.Parent.Parent:GetChildren()
		local LoadingHostSlowByTestId = PushSlowResult2.getByTestId("LoadingHost-Slow")
		ExpectFunction((PushSlowResult3.Parent:FindFirstChild("ContentCover"))).toBeNil()
		ExpectFunction(LoadingHostSlowByTestId.Visible).toBe(true)
		Flag = true
		SettleEntriesModule(PushSlowResult.layout, Callback3)
		local ContentCover = PushSlowResult3.Parent:FindFirstChild("ContentCover")
		ExpectFunction(PushSlowResult3.Visible).toBe(true)
		ExpectFunction(LoadingHostSlowByTestId.Visible).toBe(false)
		ExpectFunction(ContentCover.Visible).toBe(true)
		ExpectFunction(#PushSlowResult3.Parent:GetChildren() + #PushSlowResult3.Parent.Parent:GetChildren()).toBe(v21 + 1)
		ExpectFunction(ContentCover.BackgroundTransparency).toBe(BackgroundTransparency)
		ExpectFunction(ContentCover.ZIndex < Header.ZIndex).toBe(true)
		ExpectFunction(LoadingHostSlowByTestId.ZIndex < ContentCover.ZIndex).toBe(true)
		local v22 = 5
		ActFunction(function()
			-- upvalues: v22 (copy), OtterModule (upval)
			for _ = 1, v22 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction(BackgroundTransparency < ContentCover.BackgroundTransparency).toBe(true)
		ExpectFunction(PushSlowResult3.Position).toEqual(UDim2.fromOffset(0, 0))
		local v23 = 60
		ActFunction(function()
			-- upvalues: v23 (copy), OtterModule (upval)
			for _ = 1, v23 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ExpectFunction((PushSlowResult3.Parent:FindFirstChild("ContentCover"))).toBeNil()
		ExpectFunction(#PushSlowResult3.Parent:GetChildren() + #PushSlowResult3.Parent.Parent:GetChildren()).toBe(v21)
	end)
	ItFunction("rounds a window page's content cover with the window's corner", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), OtterModule (upval), ExpectFunction (upval), Flag (upval), SettleEntriesModule (upval), Callback3 (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1500, 1000)
		}, false, 0, true)
		local RenderResult = SetupResult.render()
		local v24 = 60
		ActFunction(function()
			-- upvalues: v24 (copy), OtterModule (upval)
			for _ = 1, v24 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Slow")
		end)
		ExpectFunction(SetupResult.shell.state.activeContext(false).isWindow).toBe(true)
		local SurfaceSlowByTestId = RenderResult.getByTestId("Surface-Slow")
		local v25 = 60
		ActFunction(function()
			-- upvalues: v25 (copy), OtterModule (upval)
			for _ = 1, v25 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		Flag = true
		SettleEntriesModule(SetupResult.layout, Callback3)
		local ContentCover = SurfaceSlowByTestId.Parent:FindFirstChild("ContentCover")
		ExpectFunction(ContentCover).never.toBeNil()
		local UICorner = ContentCover:FindFirstChildOfClass("UICorner")
		ExpectFunction(UICorner).never.toBeNil()
		ExpectFunction(UICorner.CornerRadius.Offset > 0).toBe(true)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.display.setViewportSize(Vector2.new(1500, 700))
		end)
		task.wait()
		ExpectFunction(SetupResult.layout.openWindowFrame(false).fillsArea).toBe(true)
		ExpectFunction(RenderResult.getByTestId("Surface-Slow")).toBe(SurfaceSlowByTestId)
		ExpectFunction((SurfaceSlowByTestId.Parent:FindFirstChild("ContentCover"))).toBe(ContentCover)
		ExpectFunction(SurfaceSlowByTestId.Parent:FindFirstChildOfClass("UICorner").CornerRadius).toEqual(UDim.new(0, 0))
		ExpectFunction(UICorner.CornerRadius).toEqual(UDim.new(0, 0))
	end)
	ItFunction("pops a waiting page on Back at once, the page below moving back in with its content", function()
		-- upvalues: UserGameSettings (copy), List (upval), pushSlow (copy), ActFunction (upval), ExpectFunction (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local PushSlowResult, PushSlowResult2 = pushSlow()
		ActFunction(function()
			-- upvalues: ExpectFunction (upval), PushSlowResult (copy)
			ExpectFunction(PushSlowResult.shell.commands.handleBackButton()).toBe(true)
		end)
		local SurfaceHomeByTestId = PushSlowResult2.getByTestId("Surface-Home")
		ExpectFunction(PushSlowResult2.queryByTestId("Surface-Slow")).toBeNil()
		ExpectFunction(SurfaceHomeByTestId.Visible).toBe(true)
		ExpectFunction(SurfaceHomeByTestId.Interactable).toBe(true)
		ExpectFunction(SurfaceHomeByTestId.Position.X.Offset < 0).toBe(true)
		ExpectFunction((SurfaceHomeByTestId.Parent:FindFirstChild("ContentCover"))).toBeNil()
	end)
	ItFunction("pops a waiting page from its bar's Back while its data waits", function()
		-- upvalues: UserGameSettings (copy), List (upval), pushSlow (copy), ExpectFunction (upval), Callback1 (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local PushSlowResult, PushSlowResult2, PushSlowResult3 = pushSlow()
		local Parent = PushSlowResult3.Parent.Parent
		ExpectFunction(Parent.Interactable).toBe(true)
		ExpectFunction(PushSlowResult3.Interactable).toBe(false)
		local Button = Instance.new("TextButton")
		Button.Size = UDim2.fromOffset(40, 40)
		Button.Parent = Parent:FindFirstChild("Header")
		Button.Activated:Connect(function()
			-- upvalues: PushSlowResult (copy)
			PushSlowResult.shell.navigation.goBack()
		end)
		local Button1 = Instance.new("TextButton")
		Button1.Parent = PushSlowResult3
		task.wait()
		ExpectFunction(Button.GuiState).never.toBe(Enum.GuiState.NonInteractable)
		ExpectFunction(Button1.GuiState).toBe(Enum.GuiState.NonInteractable)
		Callback1(Button)
		ExpectFunction(PushSlowResult2.queryByTestId("Surface-Slow")).toBeNil()
		ExpectFunction(PushSlowResult2.getByTestId("Surface-Home").Visible).toBe(true)
	end)
	ItFunction("fades a revisited view in at the commit with its content, no content fade", function()
		-- upvalues: UserGameSettings (copy), List (upval), setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), OtterModule (upval), ExpectFunction (upval)
		local ReducedMotion = UserGameSettings.ReducedMotion
		UserGameSettings.ReducedMotion = false
		table.insert(List, function()
			-- upvalues: UserGameSettings (upval), ReducedMotion (copy)
			UserGameSettings.ReducedMotion = ReducedMotion
		end)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Feed")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Fresh")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local v26 = 60
		ActFunction(function()
			-- upvalues: v26 (copy), OtterModule (upval)
			for _ = 1, v26 do
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Top")
		end)
		local SurfaceTopByTestId = RenderResult.getByTestId("Surface-Top")
		ExpectFunction(SurfaceTopByTestId.Visible).toBe(true)
		ExpectFunction(RenderResult.getByTestId("Surface-Fresh").Visible).toBe(false)
		local _ = SurfaceTopByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceTopByTestId.Parent:FindFirstChild("Cover").Visible).toBe(true)
		ExpectFunction((SurfaceTopByTestId.Parent:FindFirstChild("ContentCover"))).toBeNil()
		ExpectFunction(#SurfaceTopByTestId.Parent:GetChildren() + #SurfaceTopByTestId.Parent.Parent:GetChildren()).toBe(7)
	end)
	ItFunction("shows a waiting page's content on its reveal frame under reduced motion, with no cover", function()
		-- upvalues: pushSlow (copy), ExpectFunction (upval), Flag (upval), List (upval), SettleEntriesModule (upval), Callback3 (upval)
		local PushSlowResult, PushSlowResult2, PushSlowResult3 = pushSlow()
		local LoadingHostSlowByTestId = PushSlowResult2.getByTestId("LoadingHost-Slow")
		local v27 = #PushSlowResult3.Parent:GetChildren() + #PushSlowResult3.Parent.Parent:GetChildren()
		ExpectFunction(PushSlowResult3.Visible).toBe(false)
		ExpectFunction(LoadingHostSlowByTestId.Visible).toBe(true)
		ExpectFunction(PushSlowResult3.Parent.Parent.Visible).toBe(true)
		Flag = true
		local v28 = false
		local HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function()
			-- upvalues: v28 (ref), PushSlowResult3 (copy), LoadingHostSlowByTestId (copy)
			v28 = v28 or PushSlowResult3.Visible and LoadingHostSlowByTestId.Visible
		end)
		table.insert(List, function()
			-- upvalues: HeartbeatConnection (copy)
			HeartbeatConnection:Disconnect()
		end)
		SettleEntriesModule(PushSlowResult.layout, Callback3)
		ExpectFunction(v28).toBe(false)
		ExpectFunction(PushSlowResult3.Visible).toBe(true)
		ExpectFunction(LoadingHostSlowByTestId.Visible).toBe(false)
		ExpectFunction(PushSlowResult3.Position).toEqual(UDim2.fromOffset(0, 0))
		local _ = PushSlowResult3.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(PushSlowResult3.Parent:FindFirstChild("Cover").Visible).toBe(false)
		ExpectFunction((PushSlowResult3.Parent:FindFirstChild("ContentCover"))).toBeNil()
		ExpectFunction(#PushSlowResult3.Parent:GetChildren() + #PushSlowResult3.Parent.Parent:GetChildren()).toBe(v27)
	end)
	ItFunction("draws a push at once under reduced motion, with no cover", function()
		-- upvalues: setup (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(820, 1180)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		SettleEntriesModule(SetupResult.layout, Callback3)
		local SurfaceDetailsByTestId = RenderResult.getByTestId("Surface-Details")
		ExpectFunction(SurfaceDetailsByTestId.Position).toEqual(UDim2.fromOffset(0, 0))
		local _ = SurfaceDetailsByTestId.Parent.Parent:FindFirstChild("Header")
		ExpectFunction(SurfaceDetailsByTestId.Parent:FindFirstChild("Cover").Visible).toBe(false)
	end)
end)
DescribeFunction("mounted pages", function()
	-- upvalues: ItFunction (copy), setup (copy), ActFunction (copy), Tbl (copy), ExpectFunction (copy), SettleEntriesModule (copy), Callback3 (copy), paneRectOf (copy)
	ItFunction("do not re-render when navigation changes only other entries", function()
		-- upvalues: setup (upval), ActFunction (upval), Tbl (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		local SurfaceHomeByTestId = RenderResult.getByTestId("Surface-Home")
		local Visible = SurfaceHomeByTestId.Visible
		local Home = Tbl.Home
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Profile")
		end)
		ExpectFunction(RenderResult.getByTestId("Surface-Profile")).never.toBeNil()
		ExpectFunction(Tbl.Home).toBe(Home)
		ExpectFunction(SurfaceHomeByTestId.Visible).toBe(Visible)
		ExpectFunction(RenderResult.getByTestId("Screen-Home")).never.toBeNil()
	end)
	ItFunction("show the loading host only while the current entry's content waits", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ActFunction (upval), SettleEntriesModule (upval), Callback3 (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(400, 800)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ExpectFunction(RenderResult.getByTestId("LoadingHost-Home").Visible).toBe(false)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		ExpectFunction(RenderResult.getByTestId("LoadingHost-Home").Visible).toBe(false)
		ExpectFunction(RenderResult.getByTestId("LoadingHost-Details").Visible).toBe(true)
		SettleEntriesModule(SetupResult.layout, Callback3)
		ExpectFunction(RenderResult.getByTestId("Surface-Home").Visible).toBe(false)
		ExpectFunction(RenderResult.getByTestId("LoadingHost-Details").Visible).toBe(false)
	end)
	ItFunction("are neither re-rendered nor remounted by Screen Switching away and back (NAV-009)", function()
		-- upvalues: setup (upval), ActFunction (upval), Tbl (upval), ExpectFunction (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Avatar")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Details")
		end)
		local ScreenDetailsByTestId = RenderResult.getByTestId("Screen-Details")
		local Home = Tbl.Home
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Avatar")
		end)
		ExpectFunction(RenderResult.queryByTestId("Screen-Details")).toBe(ScreenDetailsByTestId)
		ExpectFunction(Tbl.Home).toBe(Home)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Details")
		ExpectFunction(RenderResult.queryByTestId("Screen-Details")).toBe(ScreenDetailsByTestId)
		ExpectFunction(Tbl.Home).toBe(Home)
	end)
	ItFunction("keep a support-region page in the support pane across Screen Switching (NAV-009, split)", function()
		-- upvalues: setup (upval), ActFunction (upval), ExpectFunction (upval), paneRectOf (upval), SettleEntriesModule (upval), Callback3 (upval)
		local SetupResult = setup({
			scale = 1,
			engineDisplaySize = false,
			size = Vector2.new(1180, 820)
		}, true, 0)
		local RenderResult = SetupResult.render()
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Profile")
		end)
		local ScreenProfileByTestId = RenderResult.getByTestId("Screen-Profile")
		local ScreenHomeByTestId = RenderResult.getByTestId("Screen-Home")
		local SupportPaneByTestId = RenderResult.getByTestId("SupportPane")
		ExpectFunction(paneRectOf(ScreenProfileByTestId)).toEqual({
			x = SupportPaneByTestId.Position.X.Offset,
			y = SupportPaneByTestId.Position.Y.Offset,
			width = SupportPaneByTestId.Size.X.Offset,
			height = SupportPaneByTestId.Size.Y.Offset
		})
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Avatar")
		end)
		ExpectFunction(RenderResult.queryByTestId("Screen-Profile")).toBe(ScreenProfileByTestId)
		ExpectFunction(RenderResult.queryByTestId("Screen-Home")).toBe(ScreenHomeByTestId)
		ExpectFunction(RenderResult.getByTestId("Surface-Profile").Visible).toBe(false)
		ActFunction(function()
			-- upvalues: SetupResult (copy)
			SetupResult.shell.navigation.navigate("Home")
		end)
		ExpectFunction(SetupResult.shell.navigation.currentRoute(false)).toBe("Profile")
		ExpectFunction(RenderResult.queryByTestId("Screen-Profile")).toBe(ScreenProfileByTestId)
		ExpectFunction(RenderResult.queryByTestId("Screen-Home")).toBe(ScreenHomeByTestId)
		local SupportPaneByTestId1 = RenderResult.getByTestId("SupportPane")
		ExpectFunction(paneRectOf(ScreenProfileByTestId)).toEqual({
			x = SupportPaneByTestId1.Position.X.Offset,
			y = SupportPaneByTestId1.Position.Y.Offset,
			width = SupportPaneByTestId1.Size.X.Offset,
			height = SupportPaneByTestId1.Size.Y.Offset
		})
		SettleEntriesModule(SetupResult.layout, Callback3)
		ExpectFunction(RenderResult.getByTestId("Surface-Profile").Visible).toBe(true)
	end)
end)