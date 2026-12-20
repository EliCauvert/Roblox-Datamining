local Parent = script:FindFirstAncestor("AppRoot").Parent
local DeviceTierModule = require(Parent.Devices.DeviceTier)
local CreateOverscanMarginModule = require(Parent.Adaptivity.Display.createOverscanMargin)
local CreateSafeAreaInsetsModule = require(Parent.Adaptivity.Display.createSafeAreaInsets)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local SupportsGamepadBumperNavigationModule = require(Parent.AppShell.supportsGamepadBumperNavigation)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateScrollAwayModule = require(Parent.AppChrome.createScrollAway)
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local CreateBackInputModule = require(Parent.AppShell.createBackInput)
local CreateBumperNavigationModule = require(Parent.AppShell.createBumperNavigation)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateShellFocusModule = require(Parent.AppShell.createShellFocus)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateChromeViewModelsModule = require(Parent.FoundationChrome.createChromeViewModels)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local APPVIEWMODELROOTModule = require(Parent.PageRuntime.APP_VIEW_MODEL_ROOT)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)

return function(p1, p2)
	-- upvalues: CreateSafeAreaInsetsModule (copy), CreateOverscanMarginModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), CreateVisibleTabsModule (copy), GetInputStoreModule (copy), CreateFoundationChromeMetricsModule (copy), CreateAppChromeModule (copy), DeviceTierModule (copy), CreateScrollAwayModule (copy), CreateViewModelParentModule (copy), APPVIEWMODELROOTModule (copy), SupportsGamepadBumperNavigationModule (copy), CreateBumperNavigationModule (copy), GetFocusManagerFunction (copy), CreateChromeViewModelsModule (copy), CreateShellFocusModule (copy), CreateBackInputModule (copy)
	local Display = p2.display
	local Shell = p2.shell
	local Registry = p2.registry
	local SafeAreaInsetsModule, SafeAreaInsetsModule2 = CreateSafeAreaInsetsModule(Display)
	local OverscanMarginModule, OverscanMarginModule2 = CreateOverscanMarginModule(Display)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local Chrome = nil
	local RootLayoutModule = CreateRootLayoutModule({
		shell = Shell,
		display = Display,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SafeAreaInsetsModule,
		overscanMargin = OverscanMarginModule,
		navPlacement = function(p3)
			-- upvalues: Chrome (ref)
			return Chrome.navPlacement(p3)
		end
	})
	local TabsEnabledFunction = Shell.navigationStructure.tabsEnabled
	local VisibleTabsModule = CreateVisibleTabsModule(Shell.navigationStructure.structure, function(p3, p4): boolean
		-- upvalues: TabsEnabledFunction (copy)
		return TabsEnabledFunction == nil or TabsEnabledFunction(p4)[p3.id] ~= false
	end)
	local InputStoreModule = GetInputStoreModule()
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(Display)
	local Contributions = p1.contributions
	local HeaderWidgets = if Contributions then Contributions.createHeaderWidgets({ display = Display }) else nil
	Chrome = CreateAppChromeModule({
		shell = Shell,
		visibleTabs = VisibleTabsModule,
		display = Display,
		metrics = FoundationChromeMetricsModule,
		input = InputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		composition = RootLayoutModule.composition,
		appArea = RootLayoutModule.appArea,
		paneRectOf = RootLayoutModule.paneRectOf,
		beyondAppArea = RootLayoutModule.beyondAppArea,
		closingSpotlights = RootLayoutModule.closingSpotlights,
		headerWidgetsOf = if HeaderWidgets then function(_)
			-- upvalues: HeaderWidgets (copy)
			return HeaderWidgets
		end else nil,
		definition = {
			hasNavBar = p1.chrome.hasNavBar,
			themeArt = p1.chrome.themeArt,
			contributions = if Contributions then Contributions.create(Registry, FoundationChromeMetricsModule) else nil
		},
		policy = p1.policy,
		safeArea = SafeAreaInsetsModule,
		deviceTier = DeviceTierModule.getDeviceMemoryTier
	})
	local ScrollAwayModule = CreateScrollAwayModule({
		shell = Shell,
		chrome = Chrome,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		scrollSource = RootLayoutModule.activeScrollSource
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		rootKey = APPVIEWMODELROOTModule,
		tethered = Shell.tethered,
		focusFrames = RootLayoutModule.focusFrames
	})
	local Widgets = if Contributions then Contributions.createWidgets({
		viewModelParent = ViewModelParentModule,
		shell = Shell,
		activeHeaderKey = Chrome.activeHeaderKey,
		barVisibleOf = function(p3)
			-- upvalues: Chrome (ref)
			local HeaderBarOfResult = Chrome.headerBarOf(p3)
			
			return function(p4)
				-- upvalues: HeaderBarOfResult (copy)
				return HeaderBarOfResult(p4).visible
			end
		end,
		declaredActionsOf = Chrome.declaredActionsOf,
		headerFitOf = Chrome.headerFitOf,
		headerRatioOf = ScrollAwayModule.headerRatioOf
	}) else nil
	local BumperNavigationModule = if p1.hasBumpers and SupportsGamepadBumperNavigationModule() then CreateBumperNavigationModule({
		shell = Shell,
		visibleTabs = VisibleTabsModule,
		navBarVisible = Chrome.isNavBarVisible,
		navBarIsRail = function(p3): boolean
			-- upvalues: Chrome (ref)
			return Chrome.navPlacement(p3) == "rail"
		end,
		inputMode = InputStoreModule.getLastInputMode,
		textBoxFocused = GetFocusManagerFunction().typingGate.getTextBoxFocused,
		usesSpatialLayout = InputStoreModule.getUsesSpatialLayout
	}) else nil
	local ChromeViewModelsModule = CreateChromeViewModelsModule({
		parent = ViewModelParentModule,
		shell = Shell,
		chrome = Chrome,
		scrollAway = ScrollAwayModule,
		focusFrames = RootLayoutModule.focusFrames,
		bumpers = BumperNavigationModule,
		navigation = p1.chrome.hasNavBar,
		hasHeaderBarWidgets = Contributions ~= nil
	})
	local ShellFocusModule = CreateShellFocusModule({
		layout = RootLayoutModule,
		manager = GetFocusManagerFunction(),
		inputStore = InputStoreModule,
		navigationBarShown = Chrome.isNavBarVisible,
		bumpers = BumperNavigationModule
	})
	local BackInputModule = CreateBackInputModule({ shell = Shell })
	
	return {
		layout = RootLayoutModule,
		chrome = Chrome,
		scrollAway = ScrollAwayModule,
		bumpers = BumperNavigationModule,
		viewModels = ViewModelParentModule,
		headerBarWidgets = if Widgets then Widgets.headerBarWidgets else nil,
		searchFieldViewModel = if Widgets then Widgets.searchFieldViewModel else nil,
		stickyShortcutBar = if Widgets then Widgets.stickyShortcutBar else nil,
		chromeViewModels = ChromeViewModelsModule,
		shellFocus = ShellFocusModule,
		destroy = function()
			-- upvalues: BackInputModule (copy), ShellFocusModule (copy), ScrollAwayModule (copy), Chrome (ref), ViewModelParentModule2 (copy), RootLayoutModule (copy), OverscanMarginModule2 (copy), SafeAreaInsetsModule2 (copy)
			BackInputModule.destroy()
			ShellFocusModule.destroy()
			ScrollAwayModule.destroy()
			Chrome.destroy()
			ViewModelParentModule2()
			RootLayoutModule.destroy()
			OverscanMarginModule2()
			SafeAreaInsetsModule2()
		end
	}
end