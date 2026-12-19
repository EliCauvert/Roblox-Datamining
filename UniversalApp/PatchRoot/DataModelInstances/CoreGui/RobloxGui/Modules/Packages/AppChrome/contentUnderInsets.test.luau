local Parent = script:FindFirstAncestor("AppChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
	end
end)
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup(ShouldOpenPagesInWindows, Vector, Callback1: () -> ())
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), SignalsModule (copy), CreateAppChromeModule (copy), TestMetricsModule (copy), CreateVisibleTabsModule (copy), List (copy)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		defaultSupport = "Avatar",
		bar = { { route = "Home", labelKey = "Nav.Home" } },
		support = { "GameDetails" },
		roles = { Home = { region = "content" } },
		pageOptions = {
			Home = {
				header = { titleKey = "Home" },
				chrome = { shouldScrollAway = true }
			}
		},
		pages = {
			AppLayoutsModule.page("Charts", { header = { titleKey = "Charts" } }),
			AppLayoutsModule.page("Avatar", { header = { titleKey = "Avatar" } }),
			AppLayoutsModule.page("GameDetails")
		}
	})
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector or Vector2.new(390, 844),
		userInputService = {
			StatusBarSize = Vector2.new(0, 0),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
		}
	})
	
	if Vector ~= nil and Vector.Y < Vector.X then
		CallbackResult2.setViewportSize(Vector, Enum.ScreenOrientation.LandscapeLeft)
	end
	if Callback1 then
		Callback1()
	end
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		shouldOpenPagesInWindows = ShouldOpenPagesInWindows
	})
	CallbackResult.navigation = AppShellModule.navigation
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setTouchEnabled(true)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local t = {}
	
	local function _(p1)
		-- upvalues: AppShellModule (copy), ChromeLayoutStoreModule (copy)
		return if AppShellModule.state.isWindowEntry(p1) then function()
			return { top = 0, bottom = 0 }
		end else ChromeLayoutStoreModule.getContentBleed
	end
	
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = ChromeLayoutStoreModule,
		chromeLayoutOf = function(Key)
			-- upvalues: t (copy), CreateChromeLayoutStoreModule (upval), AppShellModule (copy), ChromeLayoutStoreModule (copy)
			local Entry = t[Key] or CreateChromeLayoutStoreModule({
				getContentBleed = if AppShellModule.state.isWindowEntry(Key) then function()
					return { top = 0, bottom = 0 }
				end else ChromeLayoutStoreModule.getContentBleed,
				getScreenBottomReservedHeight = ChromeLayoutStoreModule.getScreenBottomReservedHeight
			})
			t[Key] = Entry
			
			return Entry
		end,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		definition = { hasNavBar = true },
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 47,
			right = 0,
			bottom = 34,
			coreUiTop = 0
		})
	})
	table.insert(List, function()
		-- upvalues: AppChromeModule (copy), AppShellModule (copy)
		AppChromeModule.destroy()
		AppShellModule.destroy()
	end)
	
	return {
		host = CallbackResult,
		display = CallbackResult2,
		shell = AppShellModule,
		chrome = AppChromeModule,
		root = ChromeLayoutStoreModule,
		activeStore = function()
			-- upvalues: AppShellModule (copy), t (copy), CreateChromeLayoutStoreModule (upval), ChromeLayoutStoreModule (copy)
			local Key = AppShellModule.active(false).activePage.key
			local Entry = t[Key] or CreateChromeLayoutStoreModule({
				getContentBleed = if AppShellModule.state.isWindowEntry(Key) then function()
					return { top = 0, bottom = 0 }
				end else ChromeLayoutStoreModule.getContentBleed,
				getScreenBottomReservedHeight = ChromeLayoutStoreModule.getScreenBottomReservedHeight
			})
			t[Key] = Entry
			
			return Entry
		end,
		storeOf = function(Key)
			-- upvalues: t (copy), CreateChromeLayoutStoreModule (upval), AppShellModule (copy), ChromeLayoutStoreModule (copy)
			local Entry = t[Key] or CreateChromeLayoutStoreModule({
				getContentBleed = if AppShellModule.state.isWindowEntry(Key) then function()
					return { top = 0, bottom = 0 }
				end else ChromeLayoutStoreModule.getContentBleed,
				getScreenBottomReservedHeight = ChromeLayoutStoreModule.getScreenBottomReservedHeight
			})
			t[Key] = Entry
			
			return Entry
		end
	}
end

DescribeFunction("content under insets", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), ChromeExperimentsStateStoreModule (copy), SignalsModule (copy)
	ItFunction("leaves the layout as it is while off", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.activeStore().getContentBleed()).toEqual({ top = 0, bottom = 0 })
		ExpectFunction(SetupResult.chrome.isContentUnderInsets(false)).toBe(false)
		ExpectFunction(SetupResult.chrome.headerFrameOf(SetupResult.chrome.activeHeaderKey(false))(false).insetTop).toBe(47)
	end)
	ItFunction("grows the chrome height and the bottom inset by the device insets, and keeps the bar's own travel", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		local SetupResult = setup()
		local ActiveStoreResult = SetupResult.activeStore()
		local Height: number = ActiveStoreResult.getHeight(false)
		local BottomInset: number = SetupResult.root.getBottomInset(false)
		ExpectFunction((ActiveStoreResult.getScrollAwayHeight(false))).toBeNil()
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(ActiveStoreResult.getContentBleed()).toEqual({ top = 47, bottom = 34 })
		ExpectFunction(ActiveStoreResult.getHeight(false)).toBe(Height + 47)
		ExpectFunction(ActiveStoreResult.getScrollAwayHeight(false)).toBe(Height)
		ExpectFunction(SetupResult.root.getBottomInset(false)).toBe(BottomInset + 34)
		ExpectFunction(SetupResult.chrome.isContentUnderInsets(false)).toBe(true)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(false)
		ExpectFunction(ActiveStoreResult.getContentBleed()).toEqual({ top = 0, bottom = 0 })
		ExpectFunction(ActiveStoreResult.getHeight(false)).toBe(Height)
		ExpectFunction(ActiveStoreResult.getScrollAwayHeight(false)).toBeNil()
		ExpectFunction(SetupResult.root.getBottomInset(false)).toBe(BottomInset)
	end)
	ItFunction("keeps the visible content area: the content bounds start where the bar ends and stop where the reserve starts", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ActiveStoreResult = SetupResult.activeStore()
		local ContentBounds = ActiveStoreResult.getContentBounds(false)
		local GetScreenBottomReservedHeightFunction = SetupResult.root.getScreenBottomReservedHeight
		local ScreenBottomReservedHeight: number = GetScreenBottomReservedHeightFunction(false)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(ActiveStoreResult.getContentBounds(false).min).toEqual(ContentBounds.min)
		ExpectFunction(ActiveStoreResult.getContentBounds(false).max).toEqual(ContentBounds.max)
		ExpectFunction(GetScreenBottomReservedHeightFunction(false)).toBe(ScreenBottomReservedHeight + 34)
	end)
	ItFunction("draws no inset cover on the header frame while on", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		local SetupResult = setup()
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		ExpectFunction(SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false).hasInsetCover).toBe(true)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		local v1 = SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v1.hasInsetCover).toBe(false)
		ExpectFunction(v1.insetTop).toBe(47)
	end)
	ItFunction("hides a bar with nothing pinned past the notch strip too", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		local SetupResult = setup()
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		local v1 = SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v1.travel).toBe(v1.height)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		local v2 = SetupResult.chrome.headerFrameOf(ActiveHeaderKeyResult)(false)
		ExpectFunction(v2.height).toBe(v1.height)
		ExpectFunction(v2.travel).toBe(v1.height + 47)
	end)
	ItFunction("writes the height, the bleed and the bottom inset in one batch on a flip", function()
		-- upvalues: setup (upval), SignalsModule (upval), ChromeExperimentsStateStoreModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ActiveStoreResult = SetupResult.activeStore()
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List (copy), ActiveStoreResult (copy), SetupResult (copy)
			table.insert(List, {
				height = ActiveStoreResult.getHeight(p1),
				bleedTop = ActiveStoreResult.getContentBleed().top,
				bottom = SetupResult.root.getBottomInset(p1),
				bleedBottom = SetupResult.root.getContentBleed().bottom
			})
		end)
		local Height = ActiveStoreResult.getHeight(false)
		local BottomInset = SetupResult.root.getBottomInset(false)
		table.clear(List)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		Effect()
		
		for _, value in List do
			ExpectFunction(value.height - Height).toBe(value.bleedTop)
			ExpectFunction(value.bottom - BottomInset).toBe(value.bleedBottom)
		end
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("shows a bleed listener the whole new bleed in one write on a viewport change", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (upval), ExpectFunction (upval)
		local SetupResult = setup(false, Vector2.new(390, 844), function()
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
		end)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(SetupResult.root.getContentBleed()).toEqual({ top = 47, bottom = 34 })
		local List = {}
		local OnContentBleedResult: () -> () = SetupResult.root.onContentBleed(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		SetupResult.display.setViewportSize(Vector2.new(844, 390), Enum.ScreenOrientation.LandscapeLeft)
		OnContentBleedResult()
		ExpectFunction(SetupResult.chrome.isContained(false)).toBe(true)
		ExpectFunction(List).toEqual({ { top = 0, bottom = 0 } })
	end)
	ItFunction("raises the default support page's height by the top bleed, and drops it again on Off", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		local SetupResult = setup(false, Vector2.new(1500, 720))
		local DefaultSupportResult = SetupResult.shell.defaultSupport(false)
		ExpectFunction(DefaultSupportResult ~= nil).toBe(true)
		local StoreOfResult = SetupResult.storeOf(DefaultSupportResult.key)
		ExpectFunction(StoreOfResult.getHeight(false)).toBe(0)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(StoreOfResult.getHeight(false)).toBe(47)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(false)
		ExpectFunction(StoreOfResult.getHeight(false)).toBe(0)
	end)
	ItFunction("gives a window entry no bleed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), ChromeExperimentsStateStoreModule (upval)
		local SetupResult = setup(true)
		SetupResult.host.navigation.navigate("Charts")
		ExpectFunction(SetupResult.shell.active(false).context.isWindow).toBe(true)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(SetupResult.activeStore().getContentBleed()).toEqual({ top = 0, bottom = 0 })
		ExpectFunction(SetupResult.chrome.headerFrameOf(SetupResult.chrome.activeHeaderKey(false))(false).insetTop).toBe(0)
	end)
	ItFunction("gives the contained panel no bleed", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (upval), ExpectFunction (upval)
		local SetupResult = setup(false, Vector2.new(844, 390), function()
			-- upvalues: ChromeExperimentsStateStoreModule (upval)
			ChromeExperimentsStateStoreModule.get().setIsContainedEnabled(true)
		end)
		ExpectFunction(SetupResult.chrome.isContained(false)).toBe(true)
		ChromeExperimentsStateStoreModule.get().setIsContentUnderInsetsEnabled(true)
		ExpectFunction(SetupResult.activeStore().getContentBleed()).toEqual({ top = 0, bottom = 0 })
		ExpectFunction(SetupResult.chrome.isContentUnderInsets(false)).toBe(false)
	end)
end)