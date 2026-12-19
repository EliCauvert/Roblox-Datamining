local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function(p1)
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(p1.StatusBarSize.Y), function() end
	end
end)
local Config = nil
local GetServiceFunction = game.GetService
local Tbl = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), GetServiceFunction (copy), Config (ref), Tbl (copy), Parent (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, Key)
		-- upvalues: GetServiceFunction (upval), Config (upval), Tbl (upval), Parent (upval)
		local Service = GetServiceFunction(game, Key)
		local Config1 = Config
		
		if Config1 == nil or Key ~= "RunService" and Key ~= "UserInputService" then
			return Service
		end
		if Tbl[Key] == nil then
			Tbl[Key] = require(Parent.Dev.HostDev.withServiceFallback)(if Key == "RunService" then { Heartbeat = Config1.heartbeat } else {
				TouchStarted = Config1.touchStarted,
				TouchEnded = Config1.touchEnded
			}, Service)
		end
		return Tbl[Key]
	end)
end)
AfterEachFunction(function()
	-- upvalues: Config (ref), Tbl (copy)
	Config = nil
	table.clear(Tbl)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateScrollAwayModule = require(Parent.AppChrome.createScrollAway)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local SignalsModule = require(Parent.Signals)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local TestMetricsModuleResult = TestMetricsModule()
local HeaderBarHeightResult = TestMetricsModuleResult.headerBarHeight(0, false)
local Count = 0
local Effects = 0
local Signals = 0
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function setup(p1)
	-- upvalues: ShellTestStructureModule (copy), AppLayoutsModule (copy), Callback (copy), CreateAppShellModule (copy), CreateFakeInputStoreModule (copy), CreateChromeLayoutStoreModule (copy), CreateAppChromeModule (copy), TestMetricsModuleResult (copy), CreateVisibleTabsModule (copy), SignalsModule (copy), Count (ref), Config (ref), CountNodesModule (copy), CreateScrollAwayModule (copy), Effects (ref), Signals (ref), List (copy), DeliverSignalsModule (copy)
	local P3 = p1 or {}
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = {
			{ route = "Home", labelKey = "Home" },
			{ route = "Avatar", labelKey = "Avatar" }
		},
		pageOptions = {
			Home = {
				header = { titleKey = "Home" },
				chrome = if P3.isHomeUndeclared then nil else { shouldScrollAway = true }
			},
			Avatar = {
				header = { titleKey = "Avatar", isSticky = P3.isAvatarSticky },
				chrome = {
					shouldScrollAway = true,
					shouldDisableGlobalScrollAwayTouch = P3.shouldAvatarDisableGlobalScrollAwayTouch
				}
			}
		},
		pages = {
			AppLayoutsModule.page("Details", { header = { leadingAction = "back" } })
		}
	})
	local SubtabHeight = P3.subtabHeight
	
	if SubtabHeight then
		ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = {
				{ route = "Home", labelKey = "Home" },
				{ route = "Library", labelKey = "Library" }
			},
			containers = {
				Library = {
					initial = "ShelfView",
					views = { { route = "ShelfView", labelKey = "Shelf" } }
				}
			},
			pageOptions = {
				Home = { header = { titleKey = "Home" } },
				Library = { chrome = { shouldScrollAway = true } },
				ShelfView = {
					header = { titleKey = "Library" },
					chrome = { shouldScrollAway = true }
				}
			}
		})
	end
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector2.new(390, 844),
		userInputService = {
			StatusBarSize = Vector2.new(0, P3.statusBarHeight or 0),
			GetPropertyChangedSignal = function()
				return Instance.new("BindableEvent").Event
			end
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
	local t = {}
	
	local function storeOf(Key)
		-- upvalues: t (copy), CreateChromeLayoutStoreModule (upval)
		local Entry = t[Key] or CreateChromeLayoutStoreModule()
		t[Key] = Entry
		
		return Entry
	end
	
	local AppChromeModule = CreateAppChromeModule({
		metrics = TestMetricsModuleResult,
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = FakeInputStoreModule,
		chromeLayout = CreateChromeLayoutStoreModule(),
		chromeLayoutOf = storeOf,
		entryWidthOf = function()
			return function(): number
				return 0
			end
		end,
		policy = P3.policy or {
			isScrollAwayEnabled = function(): boolean
				return true
			end
		},
		definition = P3.definition or {
			hasNavBar = true,
			contributions = if SubtabHeight then {
				subtab = {
					getHeight = function()
						-- upvalues: SubtabHeight (copy)
						return SubtabHeight
					end
				}
			} else nil
		}
	})
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local ContentHeight = P3.contentHeight or 2000
	local ViewportHeight = P3.viewportHeight or 800
	local config = {
		getCanvasPosition = Signal,
		getContentHeight = function()
			-- upvalues: ContentHeight (copy)
			return ContentHeight
		end,
		getViewportHeight = function()
			-- upvalues: ViewportHeight (copy)
			return ViewportHeight
		end
	}
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	Count = 0
	
	local function _(BindableEvent)
		-- upvalues: Count (upval)
		return {
			Connect = function(_, Callback)
				-- upvalues: Count (upval), BindableEvent (copy)
				Count += 1
				
				return BindableEvent.Event:Connect(Callback)
			end
		}
	end
	
	Config = {
		heartbeat = BindableEvent2.Event,
		touchStarted = {
			Connect = function(_, Callback)
				-- upvalues: Count (upval), BindableEvent (copy)
				Count += 1
				
				return BindableEvent.Event:Connect(Callback)
			end
		},
		touchEnded = {
			Connect = function(_, Callback)
				-- upvalues: Count (upval), BindableEvent1 (copy)
				Count += 1
				
				return BindableEvent1.Event:Connect(Callback)
			end
		}
	}
	local ScrollAway = nil
	local CountNodesModuleResult = CountNodesModule(function()
		-- upvalues: ScrollAway (ref), CreateScrollAwayModule (upval), AppShellModule (copy), AppChromeModule (copy), storeOf (copy), config (copy)
		ScrollAway = CreateScrollAwayModule({
			shell = AppShellModule,
			chrome = AppChromeModule,
			chromeLayoutOf = storeOf,
			scrollSource = function()
				-- upvalues: config (upval)
				return config
			end
		})
	end)
	Effects = CountNodesModuleResult.effects
	Signals = CountNodesModuleResult.signals
	table.insert(List, function()
		-- upvalues: ScrollAway (ref), AppChromeModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		ScrollAway.destroy()
		AppChromeModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	
	return {
		host = CallbackResult,
		input = FakeInputStoreModule,
		shell = AppShellModule,
		chrome = AppChromeModule,
		activeStore = function()
			-- upvalues: AppShellModule (copy), t (copy), CreateChromeLayoutStoreModule (upval)
			local Key = AppShellModule.active(false).activePage.key
			local Entry = t[Key] or CreateChromeLayoutStoreModule()
			t[Key] = Entry
			
			return Entry
		end,
		storeOf = storeOf,
		scrollAway = ScrollAway,
		setCanvas = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end,
		touchDown = function()
			-- upvalues: BindableEvent (copy), DeliverSignalsModule (upval)
			BindableEvent:Fire()
			DeliverSignalsModule()
		end,
		touchUp = function()
			-- upvalues: BindableEvent1 (copy), DeliverSignalsModule (upval)
			BindableEvent1:Fire()
			DeliverSignalsModule()
		end,
		settle = function()
			-- upvalues: BindableEvent2 (copy), DeliverSignalsModule (upval)
			for _ = 1, 120 do
				BindableEvent2:Fire(0.016666666666666666)
			end
			DeliverSignalsModule()
		end
	}
end

DescribeFunction("scroll-away", function()
	-- upvalues: ItFunction (copy), setup (copy), HeaderBarHeightResult (copy), ExpectFunction (copy)
	ItFunction("moves both bars with a touch drag and springs to the nearer end on release", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult / 2)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0.5)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0.5)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(HeaderBarHeightResult / 2)
		SetupResult.setCanvas(100 + HeaderBarHeightResult * 0.75)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(0)
	end)
	ItFunction("ignores scrolling without a touch and shows the bars at the top of the page", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.setCanvas(40)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.setCanvas(0)
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
	end)
	ItFunction("shows the bars on a page change and keeps static chrome on a route without scroll-away", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.host.navigation.navigate("Details")
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(nil)
		SetupResult.touchDown()
		SetupResult.setCanvas(300)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
	end)
	ItFunction("freezes a covered page's header ratio and restores it before the page-change show", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup()
		local ActiveHeaderKeyResult = SetupResult.chrome.activeHeaderKey(false)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.headerRatioOf(ActiveHeaderKeyResult)(false)).toBe(0)
		SetupResult.host.navigation.navigate("Details")
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.headerRatioOf((SetupResult.chrome.activeHeaderKey(false)))(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.headerRatioOf(ActiveHeaderKeyResult)(false)).toBe(0)
		ExpectFunction(SetupResult.storeOf(ActiveHeaderKeyResult).getLiveHeight(false)).toBe(0)
		SetupResult.host.navigation.goBack()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.headerRatioOf(ActiveHeaderKeyResult)(false)).toBe(1)
		ExpectFunction(SetupResult.storeOf(ActiveHeaderKeyResult).getLiveHeight(false)).toBe(SetupResult.activeStore().getLiveHeight(false))
	end)
	ItFunction("moves only the bottom bar on a pinned-header route and shows the header when it pins", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup({ isAvatarSticky = true })
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.host.navigation.navigate("Avatar")
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		SetupResult.setCanvas(200)
		SetupResult.touchDown()
		SetupResult.setCanvas(200 + HeaderBarHeightResult * 0.75)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(HeaderBarHeightResult)
	end)
	ItFunction("ignores the canvas on an own-drag route and moves the bars by dragBy, snapping on release", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup({ shouldAvatarDisableGlobalScrollAwayTouch = true })
		SetupResult.host.navigation.navigate("Avatar")
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		SetupResult.scrollAway.dragBy(-HeaderBarHeightResult * 0.25)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0.75)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0.75)
		SetupResult.scrollAway.release()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
		SetupResult.scrollAway.dragBy(-HeaderBarHeightResult * 0.6)
		SetupResult.scrollAway.release()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0)
	end)
	ItFunction("shows the bars and ignores drags while the content is no taller than the viewport", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup({ contentHeight = 500, viewportHeight = 800 })
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		SetupResult.scrollAway.dragBy(-HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
	end)
	ItFunction("keeps only the status bar over the page once the header and subtab row are gone", function()
		-- upvalues: setup (upval), HeaderBarHeightResult (upval), ExpectFunction (upval)
		local SetupResult = setup({ subtabHeight = 48, statusBarHeight = 20 })
		SetupResult.host.navigation.navigate("Library")
		SetupResult.settle()
		local NewHeaderBarHeightResult = 20 + HeaderBarHeightResult + 48
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(NewHeaderBarHeightResult)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + NewHeaderBarHeightResult)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(20)
	end)
	ItFunction("springs the bottom bar to its target when the nav placement changes", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
		SetupResult.input.setTouchEnabled(false)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0)
		SetupResult.input.setTouchEnabled(true)
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
	end)
	ItFunction("keeps static chrome when the policy leaves scroll-away off", function()
		-- upvalues: setup (upval), ExpectFunction (upval), HeaderBarHeightResult (upval)
		local SetupResult = setup({ definition = { hasNavBar = true }, policy = {} })
		ExpectFunction(SetupResult.activeStore().getScrollAway(false)).toBe(false)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		SetupResult.scrollAway.dragBy(-HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.activeStore().getLiveHeight(false)).toBe(nil)
	end)
end)
DescribeFunction("debug scroll-away override", function()
	-- upvalues: Parent (copy), ItFunction (copy), setup (copy), ExpectFunction (copy), HeaderBarHeightResult (copy)
	local ChromeExperimentsStateStoreModule = require(Parent.AppChrome.Generated.StateStores.ChromeExperimentsStateStore)
	ItFunction("turns scroll-away on with the policy off, and back to the policy at default", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (copy), ExpectFunction (upval), HeaderBarHeightResult (upval)
		local SetupResult = setup({ definition = { hasNavBar = true }, policy = {} })
		local GetResult = ChromeExperimentsStateStoreModule.get()
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
		GetResult.setScrollAwayOverride(true)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(true)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(0)
		SetupResult.touchUp()
		GetResult.setScrollAwayOverride(nil)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
	end)
	ItFunction("forces scroll-away on a page that declares no chrome.shouldScrollAway, and leaves it off at default", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (copy), ExpectFunction (upval)
		local SetupResult = setup({
			isHomeUndeclared = true,
			definition = { hasNavBar = true },
			policy = {}
		})
		local GetResult = ChromeExperimentsStateStoreModule.get()
		GetResult.setScrollAwayOverride(true)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(true)
		GetResult.setScrollAwayOverride(nil)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
	end)
	ItFunction("does not scroll away with no nav bar, even forced on", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (copy), ExpectFunction (upval)
		local SetupResult = setup({
			isHomeUndeclared = true,
			definition = { hasNavBar = false },
			policy = {}
		})
		ChromeExperimentsStateStoreModule.get().setScrollAwayOverride(true)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
	end)
	ItFunction("turns scroll-away off with the policy on; a flip while the bars are hidden shows both", function()
		-- upvalues: setup (upval), ChromeExperimentsStateStoreModule (copy), ExpectFunction (upval), HeaderBarHeightResult (upval)
		local SetupResult = setup()
		local GetResult = ChromeExperimentsStateStoreModule.get()
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(true)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		SetupResult.setCanvas(100 + HeaderBarHeightResult)
		SetupResult.touchUp()
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(0)
		GetResult.setScrollAwayOverride(false)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(false)
		SetupResult.settle()
		ExpectFunction(SetupResult.scrollAway.getHeaderRatio(false)).toBe(1)
		ExpectFunction(SetupResult.scrollAway.getFooterRatio(false)).toBe(1)
		GetResult.setScrollAwayOverride(nil)
		ExpectFunction(SetupResult.chrome.scrollAway(false)).toBe(true)
	end)
end)
DescribeFunction("scroll-away cost", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), Count (ref), Effects (ref), Signals (ref)
	ItFunction("SHOULD make at most the ruled 2 touch subscriptions, none more per scroll", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Count (upval)
		local SetupResult = setup()
		ExpectFunction(Count).toBeLessThanOrEqual(2)
		SetupResult.setCanvas(100)
		SetupResult.touchDown()
		
		for i = 1, 20 do
			SetupResult.setCanvas(i + 100)
		end
		SetupResult.touchUp()
		ExpectFunction(Count).toBeLessThanOrEqual(2)
	end)
	ItFunction("SHOULD make at most the ruled 6 effects and 3 signals once per shell", function()
		-- upvalues: setup (upval), ExpectFunction (upval), Effects (upval), Signals (upval)
		setup()
		ExpectFunction(Effects).toBeLessThanOrEqual(6)
		ExpectFunction(Signals).toBeLessThanOrEqual(3)
	end)
end)