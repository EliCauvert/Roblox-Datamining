local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local Tbl = {}

local function _(p1, p2)
	-- upvalues: Jest (copy), Tbl (copy)
	return function()
		-- upvalues: Jest (upval), p2 (copy), Tbl (upval), p1 (copy)
		local RequireActualResult = Jest.requireActual(p2)
		
		return if typeof(RequireActualResult) == "function" then function(...)
			-- upvalues: Tbl (upval), p1 (upval), RequireActualResult (copy)
			Tbl[p1] = (Tbl[p1] or 0) + 1
			
			return RequireActualResult(...)
		end else RequireActualResult
	end
end

local HeaderBarView = Parent.FoundationChrome.Components.HeaderBar.View.React.HeaderBarView
local v1 = "bar"
Jest.mock(Parent.FoundationChrome.Components.HeaderBar.View.React.HeaderBarView, function()
	-- upvalues: Jest (copy), HeaderBarView (copy), Tbl (copy), v1 (copy)
	local RequireActualResult = Jest.requireActual(HeaderBarView)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v1 (upval), RequireActualResult (copy)
		Tbl[v1] = (Tbl[v1] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local HeaderActionSlot = Parent.FoundationChrome.Components.HeaderBar.View.React.HeaderActionSlot
local v2 = "slot"
Jest.mock(Parent.FoundationChrome.Components.HeaderBar.View.React.HeaderActionSlot, function()
	-- upvalues: Jest (copy), HeaderActionSlot (copy), Tbl (copy), v2 (copy)
	local RequireActualResult = Jest.requireActual(HeaderActionSlot)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v2 (upval), RequireActualResult (copy)
		Tbl[v2] = (Tbl[v2] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local UseRequiredViewModel = Parent.PageRuntime.View.React.useRequiredViewModel
local v3 = "viewModelReads"
Jest.mock(Parent.PageRuntime.View.React.useRequiredViewModel, function()
	-- upvalues: Jest (copy), UseRequiredViewModel (copy), Tbl (copy), v3 (copy)
	local RequireActualResult = Jest.requireActual(UseRequiredViewModel)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v3 (upval), RequireActualResult (copy)
		Tbl[v3] = (Tbl[v3] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local SearchHeaderWidget = Parent.AppChromeContributions.View.React.SearchHeaderWidget
local v4 = "searchWidget"
Jest.mock(Parent.AppChromeContributions.View.React.SearchHeaderWidget, function()
	-- upvalues: Jest (copy), SearchHeaderWidget (copy), Tbl (copy), v4 (copy)
	local RequireActualResult = Jest.requireActual(SearchHeaderWidget)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v4 (upval), RequireActualResult (copy)
		Tbl[v4] = (Tbl[v4] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local NotificationsHeaderWidget = Parent.AppChromeContributions.View.React.NotificationsHeaderWidget
local v5 = "otherWidget"
Jest.mock(Parent.AppChromeContributions.View.React.NotificationsHeaderWidget, function()
	-- upvalues: Jest (copy), NotificationsHeaderWidget (copy), Tbl (copy), v5 (copy)
	local RequireActualResult = Jest.requireActual(NotificationsHeaderWidget)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v5 (upval), RequireActualResult (copy)
		Tbl[v5] = (Tbl[v5] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local BuyRobuxHeaderWidget = Parent.AppChromeContributions.View.React.BuyRobuxHeaderWidget
local v6 = "otherWidget"
Jest.mock(Parent.AppChromeContributions.View.React.BuyRobuxHeaderWidget, function()
	-- upvalues: Jest (copy), BuyRobuxHeaderWidget (copy), Tbl (copy), v6 (copy)
	local RequireActualResult = Jest.requireActual(BuyRobuxHeaderWidget)
	
	return if typeof(RequireActualResult) == "function" then function(...)
		-- upvalues: Tbl (upval), v6 (upval), RequireActualResult (copy)
		Tbl[v6] = (Tbl[v6] or 0) + 1
		
		return RequireActualResult(...)
	end else RequireActualResult
end)
local CreateFunction = require(Parent.AppChromeContributions.headerWidgets).create
local CreateSearchFieldViewModelModule = require(Parent.AppChromeContributions.createSearchFieldViewModel)
local CreateViewModelsModule = require(Parent.AppChromeContributions.createViewModels)
local HeaderBarWidgetsModule = require(Parent.AppChromeContributions.View.React.headerBarWidgets)
local CreateTestChromeRenderersModule = require(Parent.Dev.FoundationChromeDev.View.React.createTestChromeRenderers)
local CreateAppChromeModule = require(Parent.AppChrome.createAppChrome)
local CreateFoundationChromeMetricsModule = require(Parent.FoundationChrome.createFoundationChromeMetrics)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateVisibleTabsModule = require(Parent.AppShell.createVisibleTabs)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local v7 = require(Parent.Dev.AdaptivityDev.fakeInputStoreMock)(AfterEachFunction)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local list = { "search", "notifications", "buyRobux" }
local Tbl1 = {
	signals = 0,
	computeds = 0,
	effects = 0,
	computedRuns = 0,
	effectRuns = 0,
	reads = 0
}

local _ = function()
	-- upvalues: Tbl1 (copy)
	for i in Tbl1 do
		Tbl1[i] = 0
	end
end

local _ = function(p1, p2)
	-- upvalues: Tbl1 (copy)
	return function(Callback)
		-- upvalues: Tbl1 (upval), p2 (copy), p1 (copy)
		Tbl1[p2] += 1
		
		return if typeof(Callback) == "function" then p1(function(p3)
			-- upvalues: Tbl1 (upval), Callback (copy)
			Tbl1.reads += 1
			
			return Callback(p3)
		end) else p1(Callback)
	end
end

local function patchSignals()
	-- upvalues: SignalsModule (copy), Tbl1 (copy)
	local CreateSignalFunction = SignalsModule.createSignal
	local CreateComputedFunction = SignalsModule.createComputed
	local CreateEffectFunction = SignalsModule.createEffect
	
	function SignalsModule.createSignal(...)
		-- upvalues: Tbl1 (upval), CreateSignalFunction (copy)
		Tbl1.signals += 1
		
		return CreateSignalFunction(...)
	end
	
	function SignalsModule.createComputed(p1, p2)
		-- upvalues: Tbl1 (upval), CreateComputedFunction (copy)
		Tbl1.computeds += 1
		local v8 = "computedRuns"
		
		return CreateComputedFunction(function(Callback)
			-- upvalues: Tbl1 (upval), v8 (copy), p1 (copy)
			Tbl1[v8] += 1
			
			return if typeof(Callback) == "function" then p1(function(p3)
				-- upvalues: Tbl1 (upval), Callback (copy)
				Tbl1.reads += 1
				
				return Callback(p3)
			end) else p1(Callback)
		end, p2)
	end
	
	function SignalsModule.createEffect(Callback)
		-- upvalues: Tbl1 (upval), CreateEffectFunction (copy)
		Tbl1.effects += 1
		local v8 = "effectRuns"
		
		return CreateEffectFunction(function(Callback)
			-- upvalues: Tbl1 (upval), v8 (copy), Callback (copy)
			Tbl1[v8] += 1
			
			return if typeof(Callback) == "function" then Callback(function(p1)
				-- upvalues: Tbl1 (upval), Callback (copy)
				Tbl1.reads += 1
				
				return Callback(p1)
			end) else Callback(Callback)
		end)
	end
	
	return function()
		-- upvalues: SignalsModule (copy), CreateSignalFunction (copy), CreateComputedFunction (copy), CreateEffectFunction (copy)
		SignalsModule.createSignal = CreateSignalFunction
		SignalsModule.createComputed = CreateComputedFunction
		SignalsModule.createEffect = CreateEffectFunction
	end
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local _ = function()
	-- upvalues: Tbl1 (copy), Tbl (copy)
	local Copy = table.clone(Tbl1)
	
	for i, value in Tbl do
		Copy[`renders.{i}`] = value
	end
	return Copy
end

local function since(p1)
	-- upvalues: Tbl1 (copy), Tbl (copy)
	local t = {}
	local Copy = table.clone(Tbl1)
	
	for i, value in Tbl do
		Copy[`renders.{i}`] = value
	end
	for i1, value1 in Copy do
		t[i1] = value1 - (p1[i1] or 0)
	end
	return t
end

local function run(p2)
	-- upvalues: List (copy), patchSignals (copy), Tbl1 (copy), Tbl (copy), DefaultHostFlagsModule (copy), Callback (copy), list (copy), Parent (copy), since (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), v7 (copy), CreateRootLayoutModule (copy), CreateChromeLayoutStoreModule (copy), CreateFunction (copy), CreateAppChromeModule (copy), CreateFoundationChromeMetricsModule (copy), CreateVisibleTabsModule (copy), CreateViewModelParentModule (copy), SignalsModule (copy), CreateViewModelsModule (copy), CreateSearchFieldViewModelModule (copy), HeaderBarWidgetsModule (copy), CreateTestChromeRenderersModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ActFunction (copy)
	table.insert(List, (patchSignals()))
	
	for i in Tbl1 do
		Tbl1[i] = 0
	end
	table.clear(Tbl)
	local Copy = table.clone(Tbl1)
	
	for i1, value in Tbl do
		Copy[`renders.{i1}`] = value
	end
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagEnableSplitPaneTelemetry = false
	local CallbackResult, CallbackResult2 = Callback({}, {
		flags = DefaultHostFlagsModuleResult,
		localeTables = { ["en-us"] = { ["Nav.Page"] = "Tab" } }
	})
	local Actions = {}
	
	for i2 = 1, p2 do
		table.insert(Actions, { id = list[i2] })
	end
	local Copy2 = table.clone(Tbl1)
	
	for i3, value1 in Tbl do
		Copy2[`renders.{i3}`] = value1
	end
	require(Parent.NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).get().getUnreadCount()
	require(Parent.NotificationsHeaderWidget.Generated.StateStores.FriendRestrictionStateStore).get().getRestricted()
	require(Parent.BuyRobuxHeaderWidget.Generated.StateStores.RobuxBadgeStateStore).get().getShowBadge()
	local SinceResult1 = since(Copy2)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { { route = "Page", labelKey = "Nav.Page" } },
		pageOptions = {
			Page = {
				header = {
					titleKey = "Nav.Page",
					titleAlignment = "leading",
					actions = Actions
				}
			}
		},
		pages = {
			AppLayoutsModule.page("Detail", {
				header = {
					titleKey = "Nav.Page",
					leadingAction = "back",
					actions = Actions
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
	local InstallResult = v7.install()
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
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
	local CreateResult = CreateFunction({ display = CallbackResult2 })
	local AppChromeModule = CreateAppChromeModule({
		metrics = CreateFoundationChromeMetricsModule(CallbackResult2),
		shell = AppShellModule,
		visibleTabs = CreateVisibleTabsModule(AppShellModule.navigationStructure.structure, function(): boolean
			return true
		end),
		display = CallbackResult2,
		input = InstallResult,
		chromeLayout = RootLayoutModule.chromeLayout,
		chromeLayoutOf = RootLayoutModule.chromeLayoutOf,
		entryWidthOf = RootLayoutModule.entryWidthOf,
		closingSpotlights = RootLayoutModule.closingSpotlights,
		headerWidgetsOf = function()
			-- upvalues: CreateResult (copy)
			return CreateResult
		end,
		definition = { hasNavBar = true }
	})
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	local ActiveHeaderKeyResult = AppChromeModule.activeHeaderKey(false)
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local ViewModelsModule = CreateViewModelsModule({
		viewModelParent = ViewModelParentModule,
		shell = AppShellModule,
		activeHeaderKey = AppChromeModule.activeHeaderKey,
		barVisibleOf = function(p3)
			-- upvalues: ActiveHeaderKeyResult (copy), Signal (copy)
			return if p3 == ActiveHeaderKeyResult then Signal else function(): boolean
				return true
			end
		end,
		declaredActionsOf = AppChromeModule.declaredActionsOf,
		headerFitOf = AppChromeModule.headerFitOf,
		headerRatioOf = function()
			return function(): number
				return 1
			end
		end
	})
	CreateSearchFieldViewModelModule(AppChromeModule.activeHeaderKey, ViewModelsModule)
	local TestChromeRenderersModule = CreateTestChromeRenderersModule({
		shell = AppShellModule,
		chrome = AppChromeModule,
		headerBarWidgets = HeaderBarWidgetsModule(ViewModelsModule)
	})
	table.insert(List, function()
		-- upvalues: TestChromeRenderersModule (copy), ViewModelParentModule2 (copy), AppChromeModule (copy), RootLayoutModule (copy), AppShellModule (copy), CallbackResult2 (copy)
		TestChromeRenderersModule.destroy()
		ViewModelParentModule2()
		AppChromeModule.destroy()
		RootLayoutModule.destroy()
		AppShellModule.destroy()
		CallbackResult2.destroy()
	end)
	
	local function bars(HeaderKeys)
		-- upvalues: TypedReactModule (upval), TestChromeRenderersModule (copy), FoundationModule (upval)
		local Elements = {}
		
		for _, headerKey in HeaderKeys do
			Elements[headerKey] = TypedReactModule.createElement(TestChromeRenderersModule.HeaderBar, { headerKey = headerKey })
		end
		return TypedReactModule.createElement(FoundationModule.FoundationProvider, { preferences = { scale = 1 } }, {
			Bars = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(800, 600) }, Elements)
		})
	end
	
	local RenderResult = ReactTestingLibraryModule.render(bars({ ActiveHeaderKeyResult }))
	local SinceResult2 = since(Copy)
	
	for i4, value2 in SinceResult1 do
		SinceResult2[i4] = (SinceResult2[i4] or 0) - value2
	end
	local Copy1 = table.clone(Tbl1)
	
	for i5, value3 in Tbl do
		Copy1[`renders.{i5}`] = value3
	end
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(false)
	end)
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(true)
	end)
	local SinceResult = since(Copy1)
	local Copy11 = table.clone(Tbl1)
	
	for i6, value4 in Tbl do
		Copy11[`renders.{i6}`] = value4
	end
	ActFunction(function()
		-- upvalues: AppShellModule (copy)
		AppShellModule.navigation.navigate("Detail", {})
	end)
	RenderResult.rerender(bars({
		ActiveHeaderKeyResult,
		(AppChromeModule.activeHeaderKey(false))
	}))
	
	return {
		mount = SinceResult2,
		detach = SinceResult,
		push = since(Copy11)
	}
end

local function measure(Count)
	-- upvalues: run (copy), ReactTestingLibraryModule (copy), List (copy)
	run(Count)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
	
	return (run(Count))
end

local config = {
	one = {
		mount = {
			computedRuns = 8,
			computeds = 10,
			effectRuns = 6,
			effects = 6,
			reads = 27,
			signals = 4,
			["renders.searchWidget"] = 1,
			["renders.slot"] = 1,
			["renders.viewModelReads"] = 1
		},
		detach = {
			computedRuns = 10,
			computeds = 5,
			effectRuns = 8,
			effects = 4,
			reads = 22,
			signals = 1,
			["renders.searchWidget"] = 2,
			["renders.viewModelReads"] = 2
		},
		push = {
			computeds = 9,
			effects = 5,
			signals = 1,
			["renders.searchWidget"] = 1,
			["renders.slot"] = 1,
			["renders.viewModelReads"] = 1
		}
	},
	three = {
		mount = {
			computedRuns = 12,
			computeds = 14,
			effectRuns = 13,
			effects = 13,
			reads = 45,
			signals = 5,
			["renders.otherWidget"] = 2,
			["renders.searchWidget"] = 1,
			["renders.slot"] = 3,
			["renders.viewModelReads"] = 3
		},
		detach = {
			computedRuns = 20,
			computeds = 9,
			effectRuns = 23,
			effects = 11,
			reads = 52,
			signals = 2,
			["renders.otherWidget"] = 4,
			["renders.searchWidget"] = 2,
			["renders.viewModelReads"] = 6
		},
		push = {
			computeds = 13,
			effects = 12,
			signals = 1,
			["renders.otherWidget"] = 2,
			["renders.searchWidget"] = 1,
			["renders.slot"] = 3,
			["renders.viewModelReads"] = 3
		}
	}
}

local function report(p3, List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	local List2 = {}
	
	for _, value in List1 do
		table.insert(List2, `{value}={List[value]}`)
	end
	print(`COST {p3} {table.concat(List2, " ")}`)
end

local function addedBy(p4, p5)
	local function minus(Detach, Detach1)
		local t = {}
		
		for i, value in Detach do
			t[i] = value - (Detach1[i] or 0)
		end
		for i1, value1 in Detach1 do
			if Detach[i1] == nil then
				t[i1] = -value1
			end
		end
		return t
	end
	
	return {
		mount = minus(p4.mount, p5.mount),
		detach = minus(p4.detach, p5.detach),
		push = minus(p4.push, p5.push)
	}
end

DescribeFunction("HeaderBar per-header-action cost", function()
	-- upvalues: ItFunction (copy), addedBy (copy), measure (copy), config (copy), report (copy)
	for _, value in {
		{ name = "one", count = 1 },
		{ name = "three", count = 3 }
	} do
		ItFunction(`{value.count} header action(s): mount, ViewModel detach and a pushed bar stay within budget`, function()
			-- upvalues: addedBy (upval), measure (upval), value (copy), config (upval), report (upval)
			local AddedByResult = addedBy(measure(value.count), (measure(0)))
			local Entry = config[value.name]
			
			for i, value1 in AddedByResult do
				report(`{value.name}.{i}`, value1)
			end
			for i1, value2 in AddedByResult do
				for i2, value3 in value2 do
					if i1 ~= "push" or i2 ~= "computedRuns" and i2 ~= "effectRuns" and i2 ~= "reads" then
						local Entry1 = Entry[i1][i2] or 0
						
						if Entry1 < value3 then
							error(`{value.name}.{i1} {i2}: {value3} > {Entry1}`)
						end
					end
				end
			end
		end)
	end
	ItFunction("two more header actions with ViewModels add 4 computeds, 7 effects, 2 slot and 2 widget renders and 18 tracked reads (the bell's badge read and its count exposure are 1 effect and 2 reads, the Robux button's load and dot read 1 effect and 1 read, where lua-apps' Robux button has 2 effect hooks, 1 state hook and 3 signal-state hooks (useRobuxBadge.lua:45-129, BuyRobuxButton.lua:251-262); the host-wide count and restriction stores and drivers are counted apart; lua-apps: one store subscription per bell, NotificationsButton.lua:153-173, one BadgeEventReceiver per app)", function()
		-- upvalues: measure (upval)
		local Mount = measure(1).mount
		local Mount1 = measure(3).mount
		
		local function _(p6)
			-- upvalues: Mount1 (copy), Mount (copy)
			return (Mount1[p6] or 0) - (Mount[p6] or 0)
		end
		
		assert((Mount1.computeds or 0) - (Mount.computeds or 0) <= 4, `computeds: {(Mount1.computeds or 0) - (Mount.computeds or 0)}`)
		assert((Mount1.effects or 0) - (Mount.effects or 0) <= 7, `effects: {(Mount1.effects or 0) - (Mount.effects or 0)}`)
		assert((Mount1["renders.slot"] or 0) - (Mount["renders.slot"] or 0) == 2, `slot renders: {(Mount1["renders.slot"] or 0) - (Mount["renders.slot"] or 0)}`)
		assert((Mount1["renders.otherWidget"] or 0) - (Mount["renders.otherWidget"] or 0) == 2, `widget renders: {(Mount1["renders.otherWidget"] or 0) - (Mount["renders.otherWidget"] or 0)}`)
		assert((Mount1.reads or 0) - (Mount.reads or 0) <= 18, `reads: {(Mount1.reads or 0) - (Mount.reads or 0)}`)
	end)
end)