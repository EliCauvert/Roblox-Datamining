local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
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
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local SignalsModule = require(Parent.Signals)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local BoundsModule = require(Parent.Geometry.Bounds)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function setup(p1)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(1500, 720) })
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Cursor")
	v1 = FakeInputStoreModule
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home", "Mirrored", "Trailing" },
		support = { "GameDetails" },
		roles = {
			Home = { region = "content" },
			Mirrored = { region = "content" },
			Trailing = { region = "content" }
		},
		pageOptions = {
			Mirrored = { split = "left" },
			Trailing = { split = "right" }
		},
		pages = { AppLayoutsModule.page("Details", {}) }
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	ChromeLayoutStoreModule.setLeftInset(p1)
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SignalsModule.createSignal({
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}),
		overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
	})
	table.insert(List, RootLayoutModule.destroy)
	table.insert(List, AppShellModule.destroy)
	
	return CallbackResult, RootLayoutModule, AppShellModule
end

DescribeFunction("composition", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("is the default variant while the stack is not split", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local _, SetupResult2 = setup(80)
		local CompositionResult = SetupResult2.composition(false)
		ExpectFunction(CompositionResult.variant).toBe("default")
		ExpectFunction(CompositionResult.regions.support).toBe(nil)
	end)
	ItFunction("splits right unless the Screen declares a side", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(80)
		SetupResult.navigation.navigate("GameDetails")
		local CompositionResult = SetupResult2.composition(false)
		local Support = CompositionResult.regions.support
		ExpectFunction(CompositionResult.variant).toBe("splitRight")
		ExpectFunction(CompositionResult.regions.content.x).toBe(80)
		ExpectFunction(Support.x).toBe(CompositionResult.regions.content.x + CompositionResult.regions.content.width)
		ExpectFunction(CompositionResult.isSupportEdge).toBe(true)
	end)
	ItFunction("mirrors for a splitLeft Screen: navigation, then support, then content", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(80)
		SetupResult.navigation.navigate("Mirrored")
		SetupResult.navigation.navigate("GameDetails")
		local CompositionResult = SetupResult2.composition(false)
		local Support = CompositionResult.regions.support
		local Navigation = CompositionResult.regions.navigation
		ExpectFunction(CompositionResult.variant).toBe("splitLeft")
		ExpectFunction(Support.x).toBe(Navigation.x + Navigation.width)
		ExpectFunction(CompositionResult.regions.content.x).toBe(Support.x + Support.width)
		ExpectFunction(CompositionResult.regions.content.x + CompositionResult.regions.content.width).toBe(1500)
		ExpectFunction(CompositionResult.isSupportEdge).toBe(true)
	end)
	ItFunction("gives splitLeft and splitRight the same widths", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(80)
		SetupResult.navigation.navigate("Trailing")
		SetupResult.navigation.navigate("GameDetails")
		local SetupResult1, SetupResult2_1 = setup(80)
		SetupResult1.navigation.navigate("Mirrored")
		SetupResult1.navigation.navigate("GameDetails")
		local CompositionResult = SetupResult2.composition(false)
		local CompositionResult1 = SetupResult2_1.composition(false)
		ExpectFunction(CompositionResult1.regions.content.width).toBe(CompositionResult.regions.content.width)
		ExpectFunction(CompositionResult1.regions.support.width).toBe(CompositionResult.regions.support.width)
	end)
	ItFunction("covers the content area from the rail when the support pane is expanded", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(80)
		SetupResult.navigation.navigate("Mirrored")
		SetupResult.navigation.navigate("GameDetails")
		SetupResult3.layoutMode.toggleSupportPaneMode("expanded")
		local CompositionResult = SetupResult2.composition(false)
		local Support = CompositionResult.regions.support
		ExpectFunction(CompositionResult.variant).toBe("splitLeft")
		ExpectFunction(Support.x).toBe(80)
		ExpectFunction(Support.width).toBe(1420)
		ExpectFunction(CompositionResult.supportExpanded).toBe(true)
		ExpectFunction(CompositionResult.isSupportEdge).toBe(false)
	end)
end)
DescribeFunction("surfaces", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	local function _(p1, Key)
		for _, value in p1.surfaces(false).main do
			if value.entry.key == Key then
				return value
			end
		end
		return nil
	end
	
	ItFunction("draws a pushed entry's frame from the commit and hides the outgoing one when that frame mounts", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup(0)
		local ActivePage = SetupResult3.active(false).activePage
		SetupResult2.focusFrames.setEntry(ActivePage.key, Instance.new("Frame"))
		local Key = ActivePage.key
		local v2 = nil
		
		for _, value in SetupResult2.surfaces(false).main do
			if value.entry.key == Key then
				v2 = value
				break
			end
		end
		ExpectFunction(v2.visible).toBe(true)
		SetupResult.navigation.navigate("Details")
		local ActivePage1 = SetupResult3.active(false).activePage
		local Key1 = ActivePage1.key
		local v3 = nil
		
		for _, value1 in SetupResult2.surfaces(false).main do
			if value1.entry.key == Key1 then
				v3 = value1
				break
			end
		end
		ExpectFunction(v3).toMatchObject({ visible = true, isOutgoing = false, isShown = false })
		local Key2 = ActivePage.key
		local v4 = nil
		
		for _, value2 in SetupResult2.surfaces(false).main do
			if value2.entry.key == Key2 then
				v4 = value2
				break
			end
		end
		ExpectFunction(v4).toMatchObject({ visible = true, isOutgoing = true, isShown = false })
		SetupResult2.focusFrames.setEntry(ActivePage1.key, Instance.new("Frame"))
		local Key3 = ActivePage.key
		local v5 = nil
		
		for _, value3 in SetupResult2.surfaces(false).main do
			if value3.entry.key == Key3 then
				v5 = value3
				break
			end
		end
		ExpectFunction(v5).toMatchObject({ visible = false, isOutgoing = false, isShown = false })
		local Key4 = ActivePage1.key
		local v6 = nil
		
		for _, value4 in SetupResult2.surfaces(false).main do
			if value4.entry.key == Key4 then
				v6 = value4
				break
			end
		end
		ExpectFunction(v6).toMatchObject({ visible = true, isOutgoing = false, isShown = false })
	end)
end)
DescribeFunction("windows", function()
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), List (copy), ItFunction (copy), ExpectFunction (copy), BoundsModule (copy), GetMainCollectionLayoutStoreModule (copy), CountNodesModule (copy)
	local function emptyViewModel()
		return {}
	end
	
	local function setupWindow(Vector)
		-- upvalues: Callback (upval), CreateFakeInputStoreModule (upval), v1 (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), emptyViewModel (copy), CreateAppShellModule (upval), CreateChromeLayoutStoreModule (upval), CreateRootLayoutModule (upval), SignalsModule (upval), List (upval)
		local CallbackResult, CallbackResult2 = Callback({
			viewport = Vector,
			userInputService = {
				StatusBarSize = Vector2.new(0, 58),
				GetPropertyChangedSignal = function()
					return Instance.new("BindableEvent").Event
				end
			}
		})
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputMode("Cursor")
		v1 = FakeInputStoreModule
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Surface" },
			pages = {
				AppLayoutsModule.page("Charts", nil, nil, nil, emptyViewModel),
				AppLayoutsModule.page("SortDetail", nil, nil, nil, emptyViewModel),
				AppLayoutsModule.page("Details", { parent = "Surface" })
			},
			support = { "Details" },
			roles = {
				Surface = { region = "content" },
				Charts = { region = "content" },
				Details = { region = "support" }
			},
			contextual = { "Insights" }
		})
		local AppShellModule = CreateAppShellModule({
			shouldOpenPagesInWindows = true,
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		local RootLayoutModule = CreateRootLayoutModule({
			shell = AppShellModule,
			display = CallbackResult2,
			chromeLayout = ChromeLayoutStoreModule,
			safeArea = SignalsModule.createSignal({
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				coreUiTop = 0
			}),
			overscanMargin = SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 })
		})
		table.insert(List, RootLayoutModule.destroy)
		table.insert(List, AppShellModule.destroy)
		
		return CallbackResult, RootLayoutModule, AppShellModule, CallbackResult2, ChromeLayoutStoreModule
	end
	
	ItFunction("gives a window entry's fold the bottom inset it already has, not less the bleed twice", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3, _, SetupWindowResult5 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult5.setContentBleed({ top = 0, bottom = 30 })
		SetupWindowResult5.setBottomInset(80)
		SetupWindowResult.navigation.navigate("Charts")
		local ChromeLayoutOfResult = SetupWindowResult2.chromeLayoutOf(SetupWindowResult3.state.activeContext(false).pageStack[1].key)
		ExpectFunction(ChromeLayoutOfResult.getBottomInset(false)).toBe(50)
		ExpectFunction(ChromeLayoutOfResult.getVisibleBottomInset(false)).toBe(50)
	end)
	ItFunction("has no window frame until a window opens, and the content region is the whole root", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local _, SetupWindowResult2 = setupWindow(Vector2.new(1500, 1000))
		ExpectFunction(SetupWindowResult2.windowFrame(false)).toBe(nil)
		ExpectFunction(SetupWindowResult2.composition(false).regions.content).toEqual({ x = 0, y = 0, width = 1500, height = 1000 })
	end)
	ItFunction("draws a window at most 844 x 754, centred below the top bar, as the content region", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult.navigation.navigate("Charts")
		local WindowFrameResult = SetupWindowResult2.windowFrame(false)
		ExpectFunction(WindowFrameResult.fillsArea).toBe(false)
		ExpectFunction(WindowFrameResult.rect).toEqual({ x = 328, y = 152, width = 844, height = 754 })
		ExpectFunction(SetupWindowResult2.composition(false).regions.content).toEqual(WindowFrameResult.rect)
		ExpectFunction(SetupWindowResult2.composition(false).regions.support).toBe(nil)
	end)
	ItFunction("fills the area below the top bar when the window cannot fit, and follows the viewport", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, _, SetupWindowResult4 = setupWindow(Vector2.new(500, 900))
		SetupWindowResult.navigation.navigate("Charts")
		local WindowFrameResult = SetupWindowResult2.windowFrame(false)
		ExpectFunction(WindowFrameResult.fillsArea).toBe(true)
		ExpectFunction(WindowFrameResult.rect).toEqual({ x = 0, y = 58, width = 500, height = 842 })
		SetupWindowResult4.setViewportSize(Vector2.new(1500, 1000))
		ExpectFunction(SetupWindowResult2.windowFrame(false).fillsArea).toBe(false)
	end)
	ItFunction("gives the entries in the window the window's width and size, and none outside it", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval), BoundsModule (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		local PageStackEntry = SetupWindowResult3.state.activeContext(false).pageStack[1]
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.navigate("SortDetail")
		local _Rect = SetupWindowResult2.windowFrame(false).rect
		
		for _, value in SetupWindowResult3.state.activeContext(false).pageStack do
			ExpectFunction(SetupWindowResult2.entryWidthOf(value)(false)).toBe(844)
			ExpectFunction(SetupWindowResult2.chromeLayoutOf(value.key).getContentBounds(false)).toEqual(BoundsModule.fromRect(_Rect))
		end
		ExpectFunction(SetupWindowResult2.chromeLayoutOf(PageStackEntry.key).getContentBounds(false).max).toEqual(Vector2.new(1500, 1000))
	end)
	
	for _, value in { 1500, 2532 } do
		ItFunction(`counts a window page's content as visible where the window is drawn, {value} wide`, function()
			-- upvalues: setupWindow (copy), value (copy), ExpectFunction (upval), BoundsModule (upval)
			local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(value, 1000))
			SetupWindowResult.navigation.navigate("Charts")
			local _Rect = SetupWindowResult2.windowFrame(false).rect
			ExpectFunction(_Rect.x).toBe((value - 844) / 2)
			local ContentBounds = SetupWindowResult2.chromeLayoutOf(SetupWindowResult3.state.activeContext(false).pageStack[1].key).getContentBounds(false)
			local FromRectResult = BoundsModule.fromRect({
				width = 422,
				height = 100,
				x = _Rect.x + 422,
				y = _Rect.y + 654
			})
			ExpectFunction(BoundsModule.intersect(ContentBounds, FromRectResult, "exclusive")).toEqual(FromRectResult)
			ExpectFunction(BoundsModule.intersects(ContentBounds, BoundsModule.fromRect({ x = 0, height = 754, y = _Rect.y, width = _Rect.x }), "exclusive")).toBe(false)
		end)
	end
	for _, value1 in { "Cursor", "Focus" } do
		ItFunction(`keeps a split source's composition and pane widths while a window is open ({value1} input)`, function()
			-- upvalues: setupWindow (copy), v1 (upval), value1 (copy), ExpectFunction (upval), SignalsModule (upval), List (upval)
			local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
			v1.setLastInputMode(value1)
			ExpectFunction(SetupWindowResult3.commands.openDeepLink({ route = "Details" })).toBe(true)
			ExpectFunction(SetupWindowResult3.panes(false).mode).toBe("split")
			local RequestedSupportPaneModeResult = SetupWindowResult3.layoutMode.requestedSupportPaneMode(false)
			ExpectFunction(RequestedSupportPaneModeResult == "expanded").toBe(value1 == "Focus")
			local BaseCompositionResult = SetupWindowResult2.baseComposition(false)
			ExpectFunction(BaseCompositionResult.regions.support).never.toBe(nil)
			local PageStack = SetupWindowResult3.state.activeContext(false).pageStack
			local list = {
				SetupWindowResult2.entryWidthOf(PageStack[1]),
				SetupWindowResult2.entryWidthOf(PageStack[2])
			}
			local List1 = {}
			table.insert(List, (SignalsModule.createEffect(function(p2)
				-- upvalues: List1 (copy), list (copy)
				table.insert(List1, { list[1](p2), list[2](p2) })
			end)))
			SetupWindowResult.navigation.navigate("Charts")
			ExpectFunction(SetupWindowResult3.state.activeContext(false).isWindow).toBe(true)
			ExpectFunction(SetupWindowResult2.baseComposition(false)).toEqual(BaseCompositionResult)
			ExpectFunction(SetupWindowResult3.basePanes(false).mode).toBe("split")
			ExpectFunction(SetupWindowResult3.layoutMode.requestedSupportPaneMode(false)).toBe(RequestedSupportPaneModeResult)
			SetupWindowResult.navigation.goBack()
			ExpectFunction(SetupWindowResult2.baseComposition(false)).toEqual(BaseCompositionResult)
			ExpectFunction(#List1).toBe(1)
		end)
	end
	ItFunction("keeps the main collection layout width the source's while a window is open", function()
		-- upvalues: setupWindow (copy), GetMainCollectionLayoutStoreModule (upval), SignalsModule (upval), List (upval), ExpectFunction (upval)
		local SetupWindowResult = setupWindow(Vector2.new(1500, 1000))
		local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
		local ContainerWidths = {}
		table.insert(List, (SignalsModule.createEffect(function(p2)
			-- upvalues: ContainerWidths (copy), MainCollectionLayoutStoreModule (copy)
			table.insert(ContainerWidths, MainCollectionLayoutStoreModule.getContainerWidth(p2))
		end)))
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.goBack()
		ExpectFunction(ContainerWidths).toEqual({ 1500 })
	end)
	ItFunction("keeps the suspended source's pane width unchanged across window open and close", function()
		-- upvalues: setupWindow (copy), SignalsModule (upval), List (upval), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		local EntryWidthOfResult = SetupWindowResult2.entryWidthOf(SetupWindowResult3.state.activeContext(false).pageStack[1])
		local List1 = {}
		table.insert(List, (SignalsModule.createEffect(function(p2)
			-- upvalues: List1 (copy), EntryWidthOfResult (copy)
			table.insert(List1, EntryWidthOfResult(p2))
		end)))
		ExpectFunction(EntryWidthOfResult(false)).toBe(1500)
		SetupWindowResult.navigation.navigate("Charts")
		ExpectFunction(EntryWidthOfResult(false)).toBe(1500)
		SetupWindowResult.navigation.goBack()
		ExpectFunction(EntryWidthOfResult(false)).toBe(1500)
		ExpectFunction(List1).toEqual({ 1500 })
	end)
	ItFunction("returns the whole root when the window closes", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.goBack()
		ExpectFunction(SetupWindowResult2.windowFrame(false)).toBe(nil)
		ExpectFunction(SetupWindowResult2.composition(false).regions.content.width).toBe(1500)
	end)
	ItFunction("keeps a covered window's pages on the window rectangle when a contextual route is entered from it", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval), BoundsModule (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.navigate("SortDetail")
		local _Rect = SetupWindowResult2.windowFrame(false).rect
		local PageStack = SetupWindowResult3.state.activeContext(false).pageStack
		SetupWindowResult.navigation.navigate("Insights")
		ExpectFunction(SetupWindowResult3.state.activeContext(false).isWindow).toBe(false)
		ExpectFunction(SetupWindowResult2.windowFrame(false)).toBe(nil)
		ExpectFunction(SetupWindowResult2.composition(false).regions.content.width).toBe(1500)
		ExpectFunction(SetupWindowResult2.openWindowFrame(false).rect).toEqual(_Rect)
		
		for _, value in PageStack do
			ExpectFunction(SetupWindowResult2.entryWidthOf(value)(false)).toBe(844)
			ExpectFunction(SetupWindowResult2.chromeLayoutOf(value.key).getContentBounds(false)).toEqual(BoundsModule.fromRect(_Rect))
		end
	end)
	ItFunction("resolves a window's stack as one pane, even where the display could split", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.navigate("Details")
		ExpectFunction(SetupWindowResult3.panes(false).mode).never.toBe("split")
		ExpectFunction(#SetupWindowResult3.panes(false).support).toBe(0)
		ExpectFunction(SetupWindowResult2.entryWidthOf(SetupWindowResult3.state.activeContext(false).pageStack[2])(false)).toBe(844)
	end)
	ItFunction("covers the page under a support-role page in a window, after the display could split", function()
		-- upvalues: setupWindow (copy), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		SetupWindowResult.navigation.navigate("Charts")
		SetupWindowResult.navigation.navigate("Details")
		local PageStack = SetupWindowResult3.state.activeContext(false).pageStack
		local PageStackEntry = PageStack[1]
		local PageStackEntry1 = PageStack[2]
		ExpectFunction(SetupWindowResult3.panes(false).content).toEqual({ PageStackEntry1.key })
		
		for _, value in SetupWindowResult2.surfaces(false).main do
			if value.entry == PageStackEntry then
				ExpectFunction(value.isCurrent).toBe(false)
			elseif value.entry == PageStackEntry1 then
				ExpectFunction(value.isCurrent).toBe(true)
			end
		end
	end)
	ItFunction("makes no computed more than a plain store for a page entry, in a window or elsewhere", function()
		-- upvalues: setupWindow (copy), CountNodesModule (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3, SetupWindowResult4 = setupWindow(Vector2.new(1500, 1000))
		local PageStackEntry = SetupWindowResult3.state.activeContext(false).pageStack[1]
		SetupWindowResult.navigation.navigate("Details")
		local PageStackEntry1 = SetupWindowResult3.state.activeContext(false).pageStack[1]
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: CreateChromeLayoutStoreModule (upval), SetupWindowResult4 (copy)
			CreateChromeLayoutStoreModule({ getViewportSize = SetupWindowResult4.getViewportSize })
		end)
		
		for _, value in { PageStackEntry, PageStackEntry1 } do
			ExpectFunction((CountNodesModule(function()
				-- upvalues: SetupWindowResult2 (copy), value (copy)
				SetupWindowResult2.chromeLayoutOf(value.key)
			end))).toEqual(CountNodesModuleResult)
		end
	end)
	ItFunction("reads no contexts list for a page entry's content bounds, before or after a navigation", function()
		-- upvalues: setupWindow (copy), List (upval), ExpectFunction (upval)
		local SetupWindowResult, SetupWindowResult2, SetupWindowResult3 = setupWindow(Vector2.new(1500, 1000))
		local PageStackEntry = SetupWindowResult3.state.activeContext(false).pageStack[1]
		SetupWindowResult.navigation.navigate("Charts")
		local PageStackEntry1 = SetupWindowResult3.state.activeContext(false).pageStack[1]
		local State = SetupWindowResult3.state
		local ContextsFunction = State.contexts
		local Count = 0
		local Flag = false
		
		function State.contexts(p2)
			-- upvalues: Flag (ref), Count (ref), ContextsFunction (copy)
			if Flag then
				Count += 1
			end
			return ContextsFunction(p2)
		end
		
		table.insert(List, function()
			-- upvalues: State (copy), ContextsFunction (copy)
			State.contexts = ContextsFunction
		end)
		local list = {
			SetupWindowResult2.chromeLayoutOf(PageStackEntry.key),
			SetupWindowResult2.chromeLayoutOf(PageStackEntry1.key)
		}
		
		local function _()
			-- upvalues: SetupWindowResult2 (copy), Flag (ref), list (copy)
			SetupWindowResult2.openWindowFrame(false)
			Flag = true
			
			for _, value in list do
				value.getContentBounds(false)
			end
			Flag = false
		end
		
		SetupWindowResult2.openWindowFrame(false)
		Flag = true
		
		for _, value in list do
			value.getContentBounds(false)
		end
		Flag = false
		SetupWindowResult.navigation.navigate("SortDetail")
		SetupWindowResult2.openWindowFrame(false)
		Flag = true
		
		for _, value1 in list do
			value1.getContentBounds(false)
		end
		Flag = false
		SetupWindowResult.navigation.goBack()
		SetupWindowResult2.openWindowFrame(false)
		Flag = true
		
		for _, value2 in list do
			value2.getContentBounds(false)
		end
		Flag = false
		ExpectFunction(Count).toBe(0)
	end)
end)