local Parent = script:FindFirstAncestor("AppShell").Parent
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local ShouldUseDeviceSafeInsetsModule = require(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local SignalsModule = require(Parent.Signals)
local BoundsModule = require(Parent.Geometry.Bounds)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateChromeLayoutStoreModule = require(script.Parent.createChromeLayoutStore)
local CreateCompanionModule = require(script.Parent.createCompanion)
local DialogContentModule = require(script.Parent.dialogContent)
local CreateBackTimeModule = require(script.Parent.createBackTime)
local CreatePageMemoryModule = require(script.Parent.createPageMemory)
local CreateFocusFramesModule = require(script.Parent.createFocusFrames)
local HeaderKeyOfModule = require(script.Parent.headerKeyOf)
local IsOpaqueModule = require(script.Parent.isOpaque)
local OverSplitRectModule = require(script.Parent.overSplitRect)
local WindowFrameModule = require(script.Parent.windowFrame)
local SplitVariantOfModule = require(script.Parent.splitVariantOf)
local CreateTransientPresentationModule = require(script.Parent.createTransientPresentation)
local DismissSnackbarOnRouteChangeModule = require(script.Parent.dismissSnackbarOnRouteChange)
local NotificationGamepadModule = require(script.Parent.notificationGamepad)
local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)
local TransientRoutesModule = require(script.Parent.transientRoutes)
local TransientWidthModule = require(script.Parent.transientWidth)
local SpotlightCardWidthModule = require(script.Parent.spotlightCardWidth)
local Frozen = table.freeze({ top = 0, bottom = 0 })
local t = {}

local function _(p1, p2): boolean
	return p1.left == p2.left and (p1.top == p2.top and p1.right == p2.right) and p1.bottom == p2.bottom
end

local _ = function(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return if p1 == nil or p2 == nil then p1 == p2 else TypedTutilsModule.shallowEqual(p1, p2)
end

local function sameFrame(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	local Flag = true
	
	if p1 ~= p2 then
		Flag = false
		
		if p1 ~= nil then
			Flag = false
			
			if p2 ~= nil then
				Flag = false
				
				if p1.fillsArea == p2.fillsArea then
					local _Rect = p1.rect
					local _Rect1 = p2.rect
					
					if _Rect == nil or _Rect1 == nil then
						return _Rect == _Rect1
					end
					Flag = TypedTutilsModule.shallowEqual(_Rect, _Rect1)
				end
			end
		end
	end
	return Flag
end

local function sameComposition(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	local ShallowEqualResult = TypedTutilsModule.shallowEqual(p1, p2, { regions = true })
	
	if ShallowEqualResult then
		local Navigation = p1.regions.navigation
		local Navigation1 = p2.regions.navigation
		ShallowEqualResult = if Navigation == nil or Navigation1 == nil then Navigation == Navigation1 else TypedTutilsModule.shallowEqual(Navigation, Navigation1)
		
		if ShallowEqualResult then
			local Content = p1.regions.content
			local Content1 = p2.regions.content
			ShallowEqualResult = if Content == nil or Content1 == nil then Content == Content1 else TypedTutilsModule.shallowEqual(Content, Content1)
			
			if ShallowEqualResult then
				local Support = p1.regions.support
				local Support1 = p2.regions.support
				
				if Support == nil or Support1 == nil then
					return Support == Support1
				end
				ShallowEqualResult = TypedTutilsModule.shallowEqual(Support, Support1)
			end
		end
	end
	return ShallowEqualResult
end

return function(p1)
	-- upvalues: GetStoreModule (copy), GetCompositionLayoutModule (copy), ShouldUseDeviceSafeInsetsModule (copy), SignalsModule (copy), TypedTutilsModule (copy), WindowFrameModule (copy), sameFrame (copy), SplitVariantOfModule (copy), sameComposition (copy), DialogContentModule (copy), t (copy), TransientRoutesModule (copy), CreateFocusFramesModule (copy), CreateMeasureBeforeShowModule (copy), CreateBackTimeModule (copy), GetRuntimeHostFunction (copy), CreatePageMemoryModule (copy), Parent (copy), HeaderKeyOfModule (copy), IsOpaqueModule (copy), CreateSignalMapModule (copy), CreateTransientPresentationModule (copy), TransientWidthModule (copy), Frozen (copy), CreateChromeLayoutStoreModule (copy), WholePixelsModule (copy), SpotlightCardWidthModule (copy), DismissSnackbarOnRouteChangeModule (copy), NotificationGamepadModule (copy), GetInputStoreModule (copy), CreateCompanionModule (copy), OverSplitRectModule (copy), ShellHealthTelemetryModule (copy), BoundsModule (copy), GetMainCollectionLayoutStoreModule (copy)
	local Shell = p1.shell
	local Display = p1.display
	local StoreModule = GetStoreModule()
	local TransientWidths = GetCompositionLayoutModule().values.transientWidths
	local ChromeLayout = p1.chromeLayout
	local Registry = Shell.registry
	local LayoutMode = Shell.layoutMode
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Display (copy)
		local ViewportSize = Display.getViewportSize(p2)
		
		return ViewportSize.X > 1 and ViewportSize.Y > 1
	end)
	local GetViewportSizeFunction = Display.getViewportSize
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), GetViewportSizeFunction (copy)
		local OverscanMarginResult = p1.overscanMargin(p2)
		local ViewportSize = GetViewportSizeFunction(p2)
		
		return {
			x = OverscanMarginResult.left,
			y = OverscanMarginResult.top,
			width = math.max(0, ViewportSize.X - OverscanMarginResult.left - OverscanMarginResult.right),
			height = math.max(0, ViewportSize.Y - OverscanMarginResult.top - OverscanMarginResult.bottom)
		}
	end, TypedTutilsModule.shallowEqual)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), GetViewportSizeFunction (copy), ShouldUseDeviceSafeInsetsModule (copy), p1 (copy)
		local ComputedResult = Computed1(p2)
		local ViewportSize = GetViewportSizeFunction(p2)
		local SafeAreaResult = if ShouldUseDeviceSafeInsetsModule then p1.safeArea(p2) else { left = 0, top = 0, right = 0, bottom = 0 }
		
		return {
			left = ComputedResult.x + SafeAreaResult.left,
			top = ComputedResult.y + SafeAreaResult.top,
			right = ViewportSize.X - ComputedResult.x - ComputedResult.width + SafeAreaResult.right,
			bottom = ViewportSize.Y - ComputedResult.y - ComputedResult.height + SafeAreaResult.bottom
		}
	end, TypedTutilsModule.shallowEqual)
	local Computed3 = SignalsModule.createComputed(function(p2): Vector2
		-- upvalues: Computed1 (copy)
		local ComputedResult = Computed1(p2)
		
		return Vector2.new(ComputedResult.width, ComputedResult.height)
	end)
	local Computed4 = SignalsModule.createComputed(function(p2): Vector2
		-- upvalues: Computed1 (copy)
		local ComputedResult = Computed1(p2)
		
		return Vector2.new(ComputedResult.x, ComputedResult.y)
	end)
	local Computed5 = SignalsModule.createComputed(function(p2)
		-- upvalues: Shell (copy), Computed3 (copy), Display (copy), WindowFrameModule (upval)
		local v1 = false
		
		for _, value in Shell.state.contexts(p2) do
			v1 = v1 or value.isWindow
		end
		if v1 then
			local ComputedResult = Computed3(p2)
			local StatusBarHeight = Display.getStatusBarHeight(p2)
			
			return WindowFrameModule({
				area = {
					x = 0,
					y = StatusBarHeight,
					width = ComputedResult.X,
					height = math.max(0, ComputedResult.Y - StatusBarHeight)
				}
			})
		else
			return nil
		end
	end, sameFrame)
	local Computed6 = SignalsModule.createComputed(function(p3)
		-- upvalues: Shell (copy), Computed5 (copy)
		return if Shell.state.activeContext(p3).isWindow then Computed5(p3) else nil
	end, sameFrame)
	local Computed7 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed6 (copy), Computed4 (copy)
		local ComputedResult = Computed6(p3)
		
		if ComputedResult == nil then
			return nil
		else
			local ComputedResult1 = Computed4(p3)
			local ComputedResultRect = ComputedResult.rect
			
			return {
				rect = {
					x = ComputedResult1.X + ComputedResultRect.x,
					y = ComputedResult1.Y + ComputedResultRect.y,
					width = ComputedResultRect.width,
					height = ComputedResultRect.height
				},
				fillsArea = ComputedResult.fillsArea
			}
		end
	end, sameFrame)
	local Computed8 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed3 (copy), ChromeLayout (copy), Shell (copy), LayoutMode (copy), Display (copy), SplitVariantOfModule (upval), Registry (copy)
		local ComputedResult = Computed3(p3)
		local Smallest = math.min(ChromeLayout.getLeftInset(p3), ComputedResult.X)
		local PanelInset: number = ChromeLayout.getPanelInset(p3)
		local XDelta = ComputedResult.X - Smallest - PanelInset
		local YDelta = ComputedResult.Y - 2 * PanelInset
		local Config = if Smallest > 0 then {
			x = 0,
			y = 0,
			width = Smallest,
			height = ComputedResult.Y
		} else nil
		
		if Shell.basePanes(p3).mode == "split" then
			local SupportPaneModeResult = Shell.layoutFeatures.splitPane.supportPaneMode(p3)
			local IsCollapsed = SupportPaneModeResult == "collapsed"
			local Smallest1: number = if IsCollapsed then 0 else math.min(math.round(LayoutMode.supportWidth(p3) * Display.getPlatformScale(p3)), XDelta)
			local BaseContextResult = Shell.state.baseContext(p3)
			local PageStackEntry = if BaseContextResult.entryType == "global" then BaseContextResult.pageStack[1] else nil
			local SplitVariantOfModuleResult = SplitVariantOfModule(if PageStackEntry then Registry.get(PageStackEntry.name) else nil)
			local IsSplitLeft = SplitVariantOfModuleResult == "splitLeft"
			local Content = {
				x = if IsSplitLeft then Smallest + Smallest1 else Smallest,
				y = PanelInset,
				width = XDelta - Smallest1,
				height = YDelta
			}
			
			return if SupportPaneModeResult == "expanded" then {
				isSupportEdge = false,
				supportExpanded = true,
				variant = SplitVariantOfModuleResult,
				regions = {
					navigation = Config,
					content = Content,
					support = {
						x = Smallest,
						y = PanelInset,
						width = XDelta,
						height = YDelta
					}
				}
			} else {
				supportExpanded = false,
				variant = SplitVariantOfModuleResult,
				regions = {
					navigation = Config,
					content = Content,
					support = {
						x = if IsSplitLeft then Smallest else Smallest + XDelta - Smallest1,
						y = PanelInset,
						width = Smallest1,
						height = YDelta
					}
				},
				isSupportEdge = not IsCollapsed
			}
		else
			return {
				variant = "default",
				isSupportEdge = false,
				supportExpanded = false,
				regions = {
					support = nil,
					navigation = Config,
					content = {
						x = Smallest,
						y = PanelInset,
						width = XDelta,
						height = YDelta
					}
				}
			}
		end
	end, sameComposition)
	local Computed9 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed6 (copy), Computed8 (copy)
		local ComputedResult = Computed6(p3)
		
		return if ComputedResult == nil then Computed8(p3) else {
			variant = "default",
			isSupportEdge = false,
			supportExpanded = false,
			regions = {
				navigation = nil,
				support = nil,
				content = ComputedResult.rect
			}
		}
	end, sameComposition)
	
	local function transientSurface(Entry, p3)
		-- upvalues: Registry (copy), DialogContentModule (upval), t (upval), Shell (copy), TransientRoutesModule (upval)
		local Transient = Registry.getTransient(Entry.name, Entry.element)
		local Element = if Transient then Transient.element else "sheet"
		local Options = if Transient then Transient.options else {}
		local IsFullScreen = false
		local PropsWithResult = nil
		
		if Element == "dialog" then
			PropsWithResult = DialogContentModule.propsWith(Options.dialog, DialogContentModule.contentOf(Entry.key, p3))
		else
			local Sheet = Options.sheet
			IsFullScreen = Element == "sheet" and (Sheet ~= nil and Sheet.fullScreen == true)
			
			if Sheet and Sheet.fullScreen ~= nil then
				Sheet = table.clone(Sheet)
				Sheet.fullScreen = nil
			end
			PropsWithResult = Sheet
		end
		return {
			entry = Entry,
			element = Element,
			props = PropsWithResult or t,
			fullScreen = IsFullScreen,
			titleKey = Shell.titleKeyOf(Options.header, p3),
			isDismissible = Transient == nil or TransientRoutesModule.isDismissible(Transient, Entry.routeParameters),
			promotesTo = Options.promotesTo
		}
	end
	
	local t1 = {}
	local t2 = {}
	local t3 = {}
	local t4 = {}
	local FocusFramesModule = CreateFocusFramesModule()
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local DisposedPageEntry = CreateMeasureBeforeShowModule({ name = "disposed page entry" })
	
	local function ensureStep(DefaultSupportResult)
		-- upvalues: t3 (copy), CreateMeasureBeforeShowModule (upval), Shell (copy), FocusFramesModule (copy), t4 (copy), Signal2 (copy), Signal (copy)
		if t3[DefaultSupportResult.key] == nil and not DefaultSupportResult.scope.isDisposed() then
			local Key = DefaultSupportResult.key
			local MeasureBeforeShowModule = CreateMeasureBeforeShowModule({
				name = `page {DefaultSupportResult.name}`,
				route = DefaultSupportResult.name,
				ready = function()
					-- upvalues: Shell (upval), Key (copy)
					return Shell.state.isRevealReady(Key)
				end
			})
			t3[DefaultSupportResult.key] = MeasureBeforeShowModule
			local SetShownResult = FocusFramesModule.setShown(Key, MeasureBeforeShowModule.isShown)
			DefaultSupportResult.scope.onDispose(function()
				-- upvalues: SetShownResult (copy), t3 (upval), DefaultSupportResult (copy), t4 (upval), MeasureBeforeShowModule (copy)
				SetShownResult()
				t3[DefaultSupportResult.key] = nil
				t4[DefaultSupportResult.key] = nil
				MeasureBeforeShowModule.dispose()
			end)
			Signal2(Signal(false) + 1)
			
			return
		end
	end
	
	local function revealOf(p3)
		-- upvalues: ensureStep (copy), t3 (copy), DisposedPageEntry (copy)
		ensureStep(p3)
		
		return t3[p3.key] or DisposedPageEntry
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: Shell (copy), ensureStep (copy)
		local DefaultSupportResult = Shell.defaultSupport(p3)
		
		if DefaultSupportResult ~= nil then
			ensureStep(DefaultSupportResult)
		end
		for _, value in Shell.state.contexts(p3) do
			for _, value1 in value.pageStack do
				local SubtabState = value.subtabStates[value1.key]
				
				if SubtabState == nil then
					ensureStep(value1)
					continue
				end
				for _, value2 in SubtabState.visited do
					ensureStep(value2)
				end
			end
		end
	end)
	
	local function isShownEntry(p4)
		-- upvalues: t3 (copy)
		local Entry = t3[p4.key]
		
		return Entry ~= nil and Entry.isShown(false)
	end
	
	local function onPreRender(Callback)
		local PreRenderConnection = game:GetService("RunService").PreRender:Connect(function(_)
			-- upvalues: Callback (copy)
			Callback()
		end)
		
		return function()
			-- upvalues: PreRenderConnection (copy)
			PreRenderConnection:Disconnect()
		end
	end
	
	local BackTimeModule = CreateBackTimeModule({
		isShown = isShownEntry,
		clock = GetRuntimeHostFunction().clock,
		onFrame = onPreRender
	})
	local PageMemoryModule = CreatePageMemoryModule({
		isShown = isShownEntry,
		clock = GetRuntimeHostFunction().clock,
		onFrame = onPreRender,
		readMemory = require(Parent.TimeToInteractiveTracker.Utilities.getMemoryMb)
	})
	Shell.state.setActiveChangeListener(function(p4, p5)
		-- upvalues: BackTimeModule (copy), PageMemoryModule (copy)
		BackTimeModule.changed(p4, p5)
		PageMemoryModule.changed(p4)
	end)
	PageMemoryModule.changed(Shell.active(false).activePage)
	local t5 = {}
	local Computed10 = SignalsModule.createComputed(function(p4)
		-- upvalues: Shell (copy), FocusFramesModule (copy), HeaderKeyOfModule (upval), Signal (copy), t3 (copy), t1 (ref), LayoutMode (copy), t2 (ref), t5 (ref), IsOpaqueModule (upval), transientSurface (copy)
		local PanesResult = Shell.panes(p4)
		local EntriesResult = FocusFramesModule.entries(p4)
		local t = {}
		
		for _, value1 in PanesResult.content do
			t[value1] = true
		end
		local t6 = {}
		
		for _, value2 in PanesResult.support do
			t6[value2] = true
		end
		local t7 = {}
		local ContextsResult = Shell.state.contexts(p4)
		
		for _, value3 in PanesResult.overSplit do
			t7[HeaderKeyOfModule(ContextsResult, value3)] = true
		end
		local Key = Shell.state.activeContext(p4).key
		Signal(p4)
		local Main = {}
		local List = {}
		local SupportEntry = PanesResult.support[#PanesResult.support]
		local v2 = false
		
		local function surfaceOf(Entry, HeaderKey, IsCurrent, IsWindow, IsOverSplit)
			-- upvalues: t3 (upval), v2 (ref), EntriesResult (copy), p4 (copy)
			local Entry1 = t3[Entry.key]
			v2 = v2 or IsCurrent and EntriesResult[Entry.key] == nil
			
			return {
				isOutgoing = false,
				isUnderOverlay = false,
				entry = Entry,
				headerKey = HeaderKey,
				visible = IsCurrent,
				isShown = IsCurrent and (Entry1 ~= nil and Entry1.isShown(p4)),
				isCurrent = IsCurrent,
				isWindow = IsWindow,
				isOverSplit = IsOverSplit
			}
		end
		
		local t8 = {}
		local t9 = {}
		
		for _, value4 in ContextsResult do
			local IsKeyMatch = value4.key == Key
			local List1 = {}
			
			for _, value5 in value4.pageStack do
				local SubtabState = value4.subtabStates[value5.key]
				
				if SubtabState then
					table.move(SubtabState.visited, 1, #SubtabState.visited, #List1 + 1, List1)
				else
					table.insert(List1, value5)
				end
			end
			for _, value7 in List1 do
				local HeaderKeyOfModuleResult = HeaderKeyOfModule(ContextsResult, value7.key)
				
				if if IsKeyMatch then t6[value7.key] else t1[value7.key] and LayoutMode.splitAvailable(p4) then
					t8[value7.key] = true
					table.insert(List, (surfaceOf(value7, HeaderKeyOfModuleResult, IsKeyMatch and value7.key == SupportEntry, value4.isWindow, false)))
				else
					local IsEntry = if IsKeyMatch then t7[HeaderKeyOfModuleResult] == true else t2[value7.key] == true and LayoutMode.splitAvailable(p4)
					
					if IsEntry then
						t9[value7.key] = true
					end
					table.insert(Main, (surfaceOf(value7, HeaderKeyOfModuleResult, IsKeyMatch and t[value7.key] == true, value4.isWindow, IsEntry)))
				end
			end
		end
		t1 = t8
		t2 = t9
		local DefaultSupportResult = Shell.defaultSupport(p4)
		
		if DefaultSupportResult ~= nil then
			table.insert(List, (surfaceOf(DefaultSupportResult, DefaultSupportResult.key, not Shell.state.activeContext(p4).isWindow, false, false)))
		end
		local t10 = {}
		
		for _, value8 in { Main, List } do
			for _, value6 in value8 do
				if v2 and not value6.visible and t5[value6.entry.key] then
					value6.visible = true
					value6.isOutgoing = true
				end
				if value6.visible then
					t10[value6.entry.key] = true
				end
			end
		end
		t5 = t10
		local IsOverSplit = false
		local HeaderKey = nil
		local MainEntry = nil
		
		for i = #Main, 1, -1 do
			MainEntry = Main[i]
			
			if not MainEntry.visible then
				continue
			end
			local GetResult = Shell.registry.get(MainEntry.entry.name)
			
			if GetResult ~= nil and not IsOpaqueModule(GetResult) then
				HeaderKey = MainEntry.headerKey
				
				for i1 = 1, i - 1 do
					Main[i1].isUnderOverlay = Main[i1].visible
				end
			end
			IsOverSplit = MainEntry.isOverSplit
			break
		end
		if IsOverSplit then
			for _, value9 in List do
				value9.isUnderOverlay = value9.visible
			end
		end
		local Transients = {}
		
		for _, value10 in Shell.state.transients(p4) do
			table.insert(Transients, (transientSurface(value10, p4)))
		end
		local AppTransients = {}
		
		for _, value in Shell.appLayer(p4) do
			table.insert(AppTransients, (transientSurface(value.entry, p4)))
		end
		return {
			main = Main,
			support = List,
			isSupportUnderOverlay = IsOverSplit,
			scrimHeaderKey = HeaderKey,
			transients = Transients,
			appTransients = AppTransients
		}
	end)
	local Computed11 = SignalsModule.createComputed(function(p5)
		-- upvalues: Computed9 (copy)
		local ComputedResult = Computed9(p5)
		
		return {
			hasSupport = ComputedResult.regions.support ~= nil,
			isSupportEdge = ComputedResult.isSupportEdge,
			supportExpanded = ComputedResult.supportExpanded,
			direction = if ComputedResult.variant == "splitLeft" then "left" else "right"
		}
	end, TypedTutilsModule.shallowEqual)
	local SignalMapModule = CreateSignalMapModule({})
	
	local function setScrollSource(p5, p6)
		-- upvalues: SignalMapModule (copy)
		SignalMapModule.set(p5, p6)
		
		return function()
			-- upvalues: SignalMapModule (upval), p5 (copy), p6 (copy)
			if SignalMapModule.get(false)[p5] == p6 then
				SignalMapModule.set(p5, nil)
			end
		end
	end
	
	local Computed12 = SignalsModule.createComputed(function(p5)
		-- upvalues: SignalMapModule (copy), Shell (copy)
		return SignalMapModule.get(p5)[Shell.active(p5).activePage.key]
	end)
	
	local function scrollSourceOf(p5, p6)
		-- upvalues: SignalMapModule (copy)
		return SignalMapModule.get(p6)[p5]
	end
	
	local Callback = nil
	local TransientPresentationModule = CreateTransientPresentationModule({
		surfaces = Computed10,
		viewportHeight = function(p5)
			-- upvalues: Display (copy)
			return Display.getViewportSize(p5).Y
		end,
		safeArea = p1.safeArea,
		keyboardHeight = Display.getKeyboardHeight,
		activePageKey = function(p5)
			-- upvalues: Shell (copy)
			return Shell.active(p5).activePage.key
		end,
		isBottomSheet = function()
			-- upvalues: TransientWidthModule (upval), Display (copy), StoreModule (copy), TransientWidths (copy)
			return TransientWidthModule.isBottomSheet({
				viewport = Display.getViewportSize(false),
				displaySize = Display.getDisplaySize(false),
				tokens = StoreModule.getTokens(false),
				transientWidths = TransientWidths
			})
		end,
		activeContextKey = function()
			-- upvalues: Shell (copy)
			return Shell.state.activeContext(false).key
		end,
		promotedFrom = function()
			-- upvalues: Shell (copy)
			local LastMotionResult = Shell.state.lastMotion()
			
			return if LastMotionResult then LastMotionResult.promotedFrom else nil
		end,
		isRevealReady = Shell.state.isRevealReady,
		spotlightAnchor = function(p5)
			-- upvalues: Callback (ref)
			return Callback(p5)
		end
	})
	local Frozens = {}
	
	local function noContentBleed()
		-- upvalues: Frozen (upval)
		return Frozen
	end
	
	local function windowBottomInset(p5)
		-- upvalues: ChromeLayout (copy)
		return ChromeLayout.getBottomInset(p5) - ChromeLayout.getContentBleed().bottom
	end
	
	local function windowBottomReserve(p5)
		-- upvalues: ChromeLayout (copy)
		return ChromeLayout.getScreenBottomReservedHeight(p5) - ChromeLayout.getContentBleed().bottom
	end
	
	local function bottomInsetOf(p5, IsWindowEntry)
		-- upvalues: Registry (copy), windowBottomInset (copy), ChromeLayout (copy), windowBottomReserve (copy), SignalsModule (upval), Display (copy)
		local GetResult = Registry.get(p5.name)
		local NavBar = if GetResult and GetResult.options.chrome then GetResult.options.chrome.navBar else nil
		local WindowBottomInset = if IsWindowEntry then windowBottomInset else ChromeLayout.getBottomInset
		local WindowBottomReserve = if IsWindowEntry then windowBottomReserve else ChromeLayout.getScreenBottomReservedHeight
		
		return if NavBar == nil or NavBar == "visible" or NavBar == "policy" then WindowBottomInset elseif NavBar == "hidden" then WindowBottomReserve else SignalsModule.createComputed(function(p6)
			-- upvalues: Display (upval), NavBar (copy), WindowBottomReserve (copy), WindowBottomInset (copy)
			return (if NavBar({
				viewportSize = Display.getViewportSize(p6),
				isPortrait = not Display.getIsLandscape(p6)
			}) == "hidden" then WindowBottomReserve else WindowBottomInset)(p6)
		end)
	end
	
	local function _(GetBottomInset, p5)
		-- upvalues: noContentBleed (copy), ChromeLayout (copy)
		local NoContentBleed = if p5 then noContentBleed else ChromeLayout.getContentBleed
		
		return function(p6)
			-- upvalues: GetBottomInset (copy), NoContentBleed (copy)
			return GetBottomInset(p6) - NoContentBleed().bottom
		end
	end
	
	local function storeOf(p5)
		-- upvalues: Frozens (copy), Shell (copy), CreateChromeLayoutStoreModule (upval), Computed5 (copy), Computed3 (copy), Computed4 (copy), windowBottomReserve (copy), ChromeLayout (copy), noContentBleed (copy), bottomInsetOf (copy)
		local Key = p5.key
		local Frozen = Frozens[Key]
		
		if Frozen then
			return Frozen
		end
		local IsWindowEntry = Shell.state.isWindowEntry(Key)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule({
			getViewportSize = if IsWindowEntry then function(p6)
				-- upvalues: Computed5 (upval), Computed3 (upval)
				local ComputedResult = Computed5(p6)
				
				return if ComputedResult then Vector2.new(ComputedResult.rect.width, ComputedResult.rect.height) else Computed3(p6)
			end else Computed3,
			getViewportOrigin = if IsWindowEntry then function(p6)
				-- upvalues: Computed5 (upval), Computed4 (upval)
				local ComputedResult = Computed5(p6)
				
				return Computed4(p6) + (if ComputedResult then Vector2.new(ComputedResult.rect.x, ComputedResult.rect.y) else Vector2.zero)
			end else Computed4,
			getScreenBottomReservedHeight = if IsWindowEntry then windowBottomReserve else ChromeLayout.getScreenBottomReservedHeight,
			getPanelInset = if IsWindowEntry then nil else ChromeLayout.getPanelInset,
			getContentBleed = if IsWindowEntry then noContentBleed else ChromeLayout.getContentBleed
		})
		local BottomInsetOfResult = bottomInsetOf(p5, IsWindowEntry)
		local NoContentBleed = if IsWindowEntry then noContentBleed else ChromeLayout.getContentBleed
		local Frozen1 = table.freeze({
			getHeight = ChromeLayoutStoreModule.getHeight,
			getContentBounds = ChromeLayoutStoreModule.getContentBounds,
			getScrollAwayHeight = ChromeLayoutStoreModule.getScrollAwayHeight,
			getLiveHeight = ChromeLayoutStoreModule.getLiveHeight,
			setHeight = ChromeLayoutStoreModule.setHeight,
			setScrollAwayHeight = ChromeLayoutStoreModule.setScrollAwayHeight,
			setLiveHeight = ChromeLayoutStoreModule.setLiveHeight,
			getContentBleed = ChromeLayoutStoreModule.getContentBleed,
			setContentBleed = ChromeLayoutStoreModule.setContentBleed,
			onContentBleed = if IsWindowEntry then ChromeLayoutStoreModule.onContentBleed else ChromeLayout.onContentBleed,
			getSpotlightField = ChromeLayoutStoreModule.getSpotlightField,
			setSpotlightFieldSource = ChromeLayoutStoreModule.setSpotlightFieldSource,
			getBottomInset = BottomInsetOfResult,
			getVisibleBottomInset = function(p6)
				-- upvalues: BottomInsetOfResult (copy), NoContentBleed (copy)
				return BottomInsetOfResult(p6) - NoContentBleed().bottom
			end,
			getLeftInset = ChromeLayout.getLeftInset,
			getPanelInset = ChromeLayout.getPanelInset,
			getInsetsSourcePlacement = ChromeLayout.getInsetsSourcePlacement,
			getScreenBottomReservedHeight = if IsWindowEntry then windowBottomReserve else ChromeLayout.getScreenBottomReservedHeight,
			getScrollAway = ChromeLayout.getScrollAway,
			setBottomInset = ChromeLayout.setBottomInset,
			setLeftInset = ChromeLayout.setLeftInset,
			setPanelInset = ChromeLayout.setPanelInset,
			setInsetsSourcePlacement = ChromeLayout.setInsetsSourcePlacement,
			setScreenBottomReservedHeight = ChromeLayout.setScreenBottomReservedHeight,
			setScrollAway = ChromeLayout.setScrollAway
		})
		
		if not p5.scope.isDisposed() then
			Frozens[Key] = Frozen1
			p5.scope.onDispose(function()
				-- upvalues: Frozens (upval), Key (copy)
				Frozens[Key] = nil
			end)
		end
		return Frozen1
	end
	
	local function liveEntry(Key)
		-- upvalues: Shell (copy)
		for _, value in Shell.state.contexts(false) do
			for _, value1 in value.pageStack do
				if value1.key == Key then
					return value1
				end
				local SubtabState = value.subtabStates[value1.key]
				
				if SubtabState then
					for _, value2 in SubtabState.visited do
						if value2.key == Key then
							return value2
						end
					end
				end
			end
		end
		return nil
	end
	
	local function chromeLayoutOf(Key)
		-- upvalues: Frozens (copy), liveEntry (copy), storeOf (copy), CreateChromeLayoutStoreModule (upval), Computed3 (copy), Computed4 (copy)
		local Frozen = Frozens[Key]
		
		if Frozen then
			return Frozen
		else
			local LiveEntryResult = liveEntry(Key)
			
			return if LiveEntryResult then storeOf(LiveEntryResult) else CreateChromeLayoutStoreModule({
				getViewportSize = Computed3,
				getViewportOrigin = Computed4
			})
		end
	end
	
	local Computed13 = SignalsModule.createComputed(function(p5)
		-- upvalues: Shell (copy), Frozens (copy), liveEntry (copy), storeOf (copy), CreateChromeLayoutStoreModule (upval), Computed3 (copy), Computed4 (copy)
		local Key = Shell.active(p5).activePage.key
		local Frozen = Frozens[Key]
		
		if Frozen then
			return Frozen
		else
			local LiveEntryResult = liveEntry(Key)
			
			return if LiveEntryResult then storeOf(LiveEntryResult) else CreateChromeLayoutStoreModule({
				getViewportSize = Computed3,
				getViewportOrigin = Computed4
			})
		end
	end)
	local t11 = {}
	local t12 = {}
	
	local function anchorPlaceOf(Key)
		-- upvalues: t11 (copy), Shell (copy), SignalsModule (upval), Computed13 (copy), TypedTutilsModule (upval)
		local Entry = t11[Key]
		
		if Entry == nil then
			local Transient = Shell.registry.getTransient(Key)
			local Spotlight = if Transient then Transient.options.spotlight else nil
			local AnchorAction = if Spotlight then Spotlight.anchorAction else nil
			local Computed = SignalsModule.createComputed(function(p5)
				-- upvalues: Computed13 (upval), AnchorAction (copy)
				local SpotlightField = Computed13(p5).getSpotlightField(p5)
				
				return if SpotlightField == nil or AnchorAction == nil then nil else SpotlightField.actions[AnchorAction]
			end, function(p5, p6)
				-- upvalues: TypedTutilsModule (upval)
				return p5 == p6 or p5 ~= nil and (p6 ~= nil and TypedTutilsModule.shallowEqual(p5, p6))
			end)
			t11[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	Callback = function(Key)
		-- upvalues: t12 (copy), anchorPlaceOf (copy), SignalsModule (upval)
		local Entry = t12[Key]
		
		if Entry == nil then
			local AnchorPlaceOfResult = anchorPlaceOf(Key)
			local Computed = SignalsModule.createComputed(function(p5)
				-- upvalues: AnchorPlaceOfResult (copy)
				local AnchorPlaceOfResultResult = AnchorPlaceOfResult(p5)
				
				return if AnchorPlaceOfResultResult then AnchorPlaceOfResultResult.frame else nil
			end)
			t12[Key] = Computed
			
			return Computed
		else
			return Entry
		end
	end
	
	local _ = function(Content, p5, p6)
		return if Content then {
			x = p5 + Content.left,
			y = p6 + Content.top,
			width = Content.width,
			height = Content.height
		} else nil
	end
	
	local _ = function(p5): boolean
		-- upvalues: GetCompositionLayoutModule (upval), Display (copy)
		local ResolveBreakpointResult = GetCompositionLayoutModule().values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p5))
		
		return ResolveBreakpointResult ~= "XSmall" and ResolveBreakpointResult ~= "Small"
	end
	
	local _ = function(p5): boolean
		-- upvalues: Shell (copy)
		local Transient = Shell.registry.getTransient(p5)
		local Spotlight = if Transient then Transient.options.spotlight else nil
		
		return Spotlight ~= nil and Spotlight.anchorAction ~= nil
	end
	
	local _ = function(p5, p6, p7, p8): number
		-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval)
		return (math.max(math.min(WholePixelsModule(SpotlightCardWidthModule.of(p5, p6, p8)), p5 - 2 * p7.left), 0))
	end
	
	local function wideField(Content, X: number, PlatformScale, p5, Tokens)
		-- upvalues: WholePixelsModule (upval), SpotlightCardWidthModule (upval)
		local Largest = math.max(math.min(WholePixelsModule(SpotlightCardWidthModule.of(X, PlatformScale, Tokens)), X - 2 * p5.left), 0)
		
		return {
			x = (X - Largest) / 2 + p5.left,
			y = Content.y,
			width = math.max(Largest - p5.left - p5.right, 0),
			height = Content.height
		}
	end
	
	local _ = function(p5)
		-- upvalues: WholePixelsModule (upval), StoreModule (copy)
		return WholePixelsModule(StoreModule.getTokens(p5).Padding.Large)
	end
	
	local _ = function(p5)
		-- upvalues: GetCompositionLayoutModule (upval)
		return GetCompositionLayoutModule().getLayout(p5).margin
	end
	
	local _ = function(Tbl, p5: number)
		local Copy = table.clone(Tbl)
		Copy.left += p5
		Copy.width = math.max(Copy.width - p5 * 2, 0)
		
		return Copy
	end
	
	local function cardInsetsOf(p5)
		-- upvalues: WholePixelsModule (upval), StoreModule (copy)
		local WholePixelsModuleResult = WholePixelsModule(StoreModule.getTokens(p5).Padding.Large)
		
		return {
			bottom = 0,
			left = WholePixelsModuleResult,
			top = WholePixelsModule(StoreModule.getTokens(p5).Padding.Small),
			right = WholePixelsModuleResult
		}
	end
	
	local function iconStart(Content, p5)
		-- upvalues: StoreModule (copy), WholePixelsModule (upval)
		local Tokens = StoreModule.getTokens(p5)
		local WholePixelsModuleResult = WholePixelsModule(Tokens.Stroke.Standard)
		
		return {
			x = Content.x + Content.width / 2 - (WholePixelsModuleResult + WholePixelsModule(Tokens.Padding.Medium)) - WholePixelsModule(Tokens.Size.Size_500) / 2,
			y = Content.y + Content.height / 2 - (WholePixelsModuleResult + WholePixelsModule((Tokens.Size.Size_1000 - Tokens.Stroke.Standard) / 2)),
			width = Content.width,
			height = Content.height
		}
	end
	
	local function presentationOf(Name, Element)
		-- upvalues: SignalsModule (upval), Shell (copy), GetCompositionLayoutModule (upval), Display (copy), Computed13 (copy)
		return SignalsModule.createComputed(function(p5)
			-- upvalues: Shell (upval), Name (copy), Element (copy), GetCompositionLayoutModule (upval), Display (upval), Computed13 (upval)
			local Transient = Shell.registry.getTransient(Name, Element)
			
			if Transient == nil then
				return "page"
			end
			if Transient.element ~= "spotlight" then
				return Transient.element
			end
			local ResolveBreakpointResult = GetCompositionLayoutModule().values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p5))
			
			if ResolveBreakpointResult ~= "XSmall" and ResolveBreakpointResult ~= "Small" then
				local Transient1 = Shell.registry.getTransient(Name)
				local Spotlight = if Transient1 then Transient1.options.spotlight else nil
				
				if Spotlight ~= nil and Spotlight.anchorAction ~= nil and Computed13(p5).getSpotlightField(p5) ~= nil then
					return "spotlightContained"
				end
			end
			return "spotlightFullScreen"
		end)
	end
	
	local function spotlightFieldOf(Name, Callback)
		-- upvalues: anchorPlaceOf (copy), SignalsModule (upval), Shell (copy), GetCompositionLayoutModule (upval), Display (copy), Computed13 (copy), Computed4 (copy), iconStart (copy), cardInsetsOf (copy), wideField (copy), Computed3 (copy), StoreModule (copy), TypedTutilsModule (upval)
		local AnchorPlaceOfResult = anchorPlaceOf(Name)
		local v3 = nil
		local Computed = SignalsModule.createComputed(function(p5)
			-- upvalues: Shell (upval), Name (copy), v3 (copy), GetCompositionLayoutModule (upval), Display (upval), Computed13 (upval)
			local Transient = Shell.registry.getTransient(Name, v3)
			
			if Transient == nil then
				return "page"
			end
			if Transient.element ~= "spotlight" then
				return Transient.element
			end
			local ResolveBreakpointResult = GetCompositionLayoutModule().values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p5))
			
			if ResolveBreakpointResult ~= "XSmall" and ResolveBreakpointResult ~= "Small" then
				local Transient1 = Shell.registry.getTransient(Name)
				local Spotlight = if Transient1 then Transient1.options.spotlight else nil
				
				if Spotlight ~= nil and Spotlight.anchorAction ~= nil and Computed13(p5).getSpotlightField(p5) ~= nil then
					return "spotlightContained"
				end
			end
			return "spotlightFullScreen"
		end)
		
		return SignalsModule.createComputed(function(p5)
			-- upvalues: Computed13 (upval), Computed4 (upval), AnchorPlaceOfResult (copy), Callback (copy), iconStart (upval), GetCompositionLayoutModule (upval), Display (upval), Name (copy), Shell (upval), cardInsetsOf (upval), wideField (upval), Computed3 (upval), StoreModule (upval), Computed (copy)
			local SpotlightField = Computed13(p5).getSpotlightField(p5)
			
			if SpotlightField == nil then
				return {
					start = nil,
					button = nil,
					fullScreen = nil,
					wide = nil,
					cardInsets = nil
				}
			end
			local ComputedResult = Computed4(p5)
			local AnchorPlaceOfResultResult = AnchorPlaceOfResult(p5)
			local CallbackResult = Callback(p5)
			local Config = if AnchorPlaceOfResultResult == nil or CallbackResult == nil then nil else {
				x = CallbackResult.x - ComputedResult.X,
				y = CallbackResult.y - ComputedResult.Y,
				width = CallbackResult.width,
				height = AnchorPlaceOfResultResult.isInline and AnchorPlaceOfResultResult.fieldHeight or CallbackResult.height
			}
			local Config1 = if Config == nil or AnchorPlaceOfResultResult == nil or AnchorPlaceOfResultResult.isInline then Config else iconStart(Config, p5)
			local ResolveBreakpointResult = GetCompositionLayoutModule().values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p5))
			local v4 = nil
			repeat
				if ResolveBreakpointResult ~= "XSmall" and ResolveBreakpointResult ~= "Small" then
					local Transient = Shell.registry.getTransient(Name)
					local Spotlight = if Transient then Transient.options.spotlight else nil
					
					if Spotlight ~= nil and Spotlight.anchorAction ~= nil then
						v4 = cardInsetsOf(p5)
						break
					end
				end
				v4 = nil
			until true
			local Content = Config1
			
			if not Content then
				local FullScreen = SpotlightField.fullScreen
				Content = if FullScreen then {
					x = 0 + FullScreen.left,
					y = 0 + FullScreen.top,
					width = FullScreen.width,
					height = FullScreen.height
				} else nil
			end
			local WideFieldResult = if v4 == nil or Content == nil then nil else wideField({
				x = Content.x,
				y = Content.y,
				width = Content.width,
				height = SpotlightField.fullScreen.height
			}, Computed3(p5).X, Display.getPlatformScale(p5), v4, StoreModule.getTokens(p5))
			local Config2 = if AnchorPlaceOfResultResult == nil or AnchorPlaceOfResultResult.isInline then nil else Config
			local Margin = if Computed(p5) == "spotlightFullScreen" then GetCompositionLayoutModule().getLayout(p5).margin else 0
			local Copy = table.clone(SpotlightField.fullScreen)
			Copy.left += Margin
			Copy.width = math.max(Copy.width - Margin * 2, 0)
			
			return {
				start = Config1,
				button = Config2,
				fullScreen = if Copy then {
					x = 0 + Copy.left,
					y = 0 + Copy.top,
					width = Copy.width,
					height = Copy.height
				} else nil,
				wide = WideFieldResult,
				cardInsets = if WideFieldResult == nil then nil else v4
			}
		end, function(p5, p6)
			-- upvalues: TypedTutilsModule (upval)
			local Start = p5.start
			local Start1 = p6.start
			local IsStartMatch = if Start == nil or Start1 == nil then Start == Start1 else TypedTutilsModule.shallowEqual(Start, Start1)
			
			if IsStartMatch then
				local Button = p5.button
				local Button1 = p6.button
				IsStartMatch = if Button == nil or Button1 == nil then Button == Button1 else TypedTutilsModule.shallowEqual(Button, Button1)
				
				if IsStartMatch then
					local FullScreen = p5.fullScreen
					local FullScreen1 = p6.fullScreen
					IsStartMatch = if FullScreen == nil or FullScreen1 == nil then FullScreen == FullScreen1 else TypedTutilsModule.shallowEqual(FullScreen, FullScreen1)
					
					if IsStartMatch then
						local Wide = p5.wide
						local Wide1 = p6.wide
						IsStartMatch = if Wide == nil or Wide1 == nil then Wide == Wide1 and (p5.cardInsets == p6.cardInsets or p5.cardInsets ~= nil and (p6.cardInsets ~= nil and TypedTutilsModule.shallowEqual(p5.cardInsets, p6.cardInsets))) else TypedTutilsModule.shallowEqual(Wide, Wide1) and (p5.cardInsets == p6.cardInsets or p5.cardInsets ~= nil and (p6.cardInsets ~= nil and TypedTutilsModule.shallowEqual(p5.cardInsets, p6.cardInsets)))
					end
				end
			end
			return IsStartMatch
		end)
	end
	
	local function spotlightPanelMaxHeightOf(FieldRects)
		-- upvalues: SignalsModule (upval), Computed1 (copy)
		return SignalsModule.createComputed(function(p5)
			-- upvalues: FieldRects (copy), Computed1 (upval)
			local v3 = FieldRects(p5)
			local Wide = v3.wide
			local CardInsets = v3.cardInsets
			local Height = Computed1(p5).height
			
			return if Wide == nil or CardInsets == nil then Height else math.max(0, Height - (math.round(Wide.y) - math.round(CardInsets.top)))
		end)
	end
	
	local function spotlightBodyTopOf(p5, p6)
		local Wide = p5.wide
		local CardInsets = p5.cardInsets
		
		return if Wide == nil or CardInsets == nil then nil else math.round(Wide.height + CardInsets.top) + p6
	end
	
	local function spotlightDividerHeight(p5)
		-- upvalues: WholePixelsModule (upval), StoreModule (copy)
		return WholePixelsModule(StoreModule.getTokens(p5).Stroke.Standard)
	end
	
	local t13 = {}
	
	local function spotlightRestHeightOf(p5)
		-- upvalues: t13 (copy)
		return t13[p5]
	end
	
	local function setSpotlightRestHeight(Key, p5)
		-- upvalues: t13 (copy)
		t13[Key] = p5
	end
	
	local Requests = Shell.requests
	local Computed14 = SignalsModule.createComputed(function(p5)
		-- upvalues: Shell (copy)
		return Shell.active(p5).activePage.key
	end)
	local Values = GetCompositionLayoutModule().values
	local Computed15 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: Values (copy), Display (copy)
		local ResolveBreakpointResult = Values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p5))
		
		return (ResolveBreakpointResult == "XSmall" or ResolveBreakpointResult == "Small") and not Display.getIsLandscape(p5)
	end)
	local Computed16 = SignalsModule.createComputed(function(p5): string
		-- upvalues: Computed15 (copy)
		return if Computed15(p5) then "TopCentre" else "TopRight"
	end)
	local DismissSnackbarOnRouteChangeModuleResult = DismissSnackbarOnRouteChangeModule(Requests, Computed14)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local v3 = nil
	local Computed17 = SignalsModule.createComputed(function(p5)
		-- upvalues: Requests (copy), Signal1 (copy), v3 (ref)
		local CurrentNotificationResult = Requests.currentNotification(p5)
		local SignalResult = Signal1(p5)
		
		if CurrentNotificationResult ~= nil then
			v3 = CurrentNotificationResult
			
			return { isOpen = true, notification = CurrentNotificationResult }
		end
		local Notification = v3
		
		if Notification == nil or Notification.sequenceNumber == SignalResult then
			v3 = nil
			
			return nil
		else
			return { isOpen = false, notification = Notification }
		end
	end, function(p5, p6): boolean
		return if p5 == nil or p6 == nil then p5 == p6 else p5.notification == p6.notification and p5.isOpen == p6.isOpen
	end)
	local Computed18 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: Requests (copy), NotificationGamepadModule (upval), Shell (copy)
		local CurrentNotificationResult = Requests.currentNotification(p5)
		
		return CurrentNotificationResult ~= nil and (NotificationGamepadModule.focusTarget(CurrentNotificationResult.actions) ~= nil and (not Requests.notificationFocused(p5) and (#Shell.active(p5).context.transients == 0 and #Shell.appLayer(p5) == 0 and not Requests.drawerOpen(p5))))
	end)
	local Computed19 = SignalsModule.createComputed(function(p5)
		-- upvalues: GetInputStoreModule (upval), Computed16 (copy), Requests (copy), Computed18 (copy)
		local InputStoreModule = GetInputStoreModule()
		
		return {
			placement = Computed16(p5),
			isHovered = Requests.notificationHovered(p5),
			isPointer = InputStoreModule.getLastInput(p5) == "Pointer",
			isDirectional = InputStoreModule.getPreferredInput(p5) == "Directional",
			holdAvailable = Computed18(p5),
			isFocused = Requests.notificationFocused(p5)
		}
	end, TypedTutilsModule.shallowEqual)
	local Computed20 = SignalsModule.createComputed(function(p5)
		-- upvalues: p1 (copy), Display (copy), Computed1 (copy)
		local OverscanMarginResult = p1.overscanMargin(p5)
		
		return {
			viewportWidth = Display.getViewportSize(p5).X,
			areaWidth = Computed1(p5).width,
			marginLeft = OverscanMarginResult.left,
			marginTop = OverscanMarginResult.top,
			marginRight = OverscanMarginResult.right
		}
	end, TypedTutilsModule.shallowEqual)
	local t14 = {}
	
	local function companionOf(Companion, Transient)
		-- upvalues: t14 (copy), CreateCompanionModule (upval), Shell (copy)
		local Key = Companion.key
		local Entry = t14[Key]
		
		if Entry then
			return Entry
		else
			local Companion1 = Transient.options.companion
			local CompanionModule = CreateCompanionModule(Companion1 and Companion1.defaultPresentation or "collapsed", function()
				-- upvalues: Shell (upval), Key (copy)
				Shell.commands.dismiss(Key)
			end)
			t14[Key] = CompanionModule
			Companion.scope.onDispose(function()
				-- upvalues: t14 (upval), Key (copy)
				t14[Key] = nil
			end)
			
			return CompanionModule
		end
	end
	
	local function isSameCompanion(p5, p6): boolean
		return (p5 and p5.entry) == (p6 and p6.entry)
	end
	
	local Computed21 = SignalsModule.createComputed(function(p5)
		-- upvalues: Shell (copy), companionOf (copy)
		local AppCompanionResult = Shell.appCompanion(p5)
		
		return if AppCompanionResult == nil then nil else {
			entry = AppCompanionResult.entry,
			companion = companionOf(AppCompanionResult.entry, AppCompanionResult.request.route)
		}
	end, isSameCompanion)
	local Computed22 = SignalsModule.createComputed(function(p5)
		-- upvalues: Shell (copy), companionOf (copy)
		local Companion = Shell.active(p5).context.companion
		local Transient = if Companion then Shell.registry.getTransient(Companion.name, Companion.element) else nil
		
		return if Companion == nil or Transient == nil then nil else {
			entry = Companion,
			companion = companionOf(Companion, Transient)
		}
	end, isSameCompanion)
	local Computed23 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: Computed21 (copy), Computed22 (copy), Computed18 (copy), Requests (copy), Shell (copy)
		return if Computed21(p5) == nil then Computed22(p5) ~= nil and (not Computed18(p5) and (not Requests.notificationFocused(p5) and (#Shell.active(p5).context.transients == 0 and #Shell.appLayer(p5) == 0 and not Requests.drawerOpen(p5)))) else not Computed18(p5) and (not Requests.notificationFocused(p5) and (#Shell.active(p5).context.transients == 0 and #Shell.appLayer(p5) == 0 and not Requests.drawerOpen(p5)))
	end)
	local Computed24 = SignalsModule.createComputed(function(p5)
		-- upvalues: Shell (copy)
		local DrawerResult = Shell.drawer(p5)
		
		return if DrawerResult then { entry = DrawerResult.entry } else nil
	end, function(p5, p6): boolean
		return (p5 and p5.entry) == (p6 and p6.entry)
	end)
	
	local function transientBodyWidth(p5, p6, p7)
		-- upvalues: Registry (copy), Display (copy), StoreModule (copy), TransientWidths (copy), TransientWidthModule (upval), t (upval), DialogContentModule (upval), companionOf (copy), Computed15 (copy)
		local Transient = Registry.getTransient(p5.name, p5.element)
		
		if Transient == nil then
			return 0
		else
			local config = {
				viewport = Display.getViewportSize(p7),
				displaySize = Display.getDisplaySize(p7),
				tokens = StoreModule.getTokens(p7),
				transientWidths = TransientWidths
			}
			
			return if p6 == "sheet" then TransientWidthModule.sheet(config, Transient.options.sheet or t) elseif p6 == "dialog" then TransientWidthModule.dialog(config, DialogContentModule.propsWith(Transient.options.dialog, DialogContentModule.contentOf(p5.key, p7))) elseif p6 == "drawer" then TransientWidthModule.drawer(config, Transient.options.drawer) elseif p6 == "companion" then TransientWidthModule.companion(config, companionOf(p5, Transient).presentation(p7) == "expanded", Computed15(p7)) else 0
		end
	end
	
	local function paneRectOf(Key, p5)
		-- upvalues: Computed5 (copy), Shell (copy), Computed8 (copy), Computed10 (copy), OverSplitRectModule (upval)
		local ComputedResult = Computed5(p5)
		
		if ComputedResult ~= nil and Shell.state.isWindowEntry(Key) then
			return ComputedResult.rect
		end
		local ComputedResult1 = Computed8(p5)
		local ComputedResult2 = Computed10(p5)
		
		for _, value in ComputedResult2.support do
			if value.entry.key == Key or value.headerKey == Key then
				return ComputedResult1.regions.support
			end
		end
		for _, value1 in ComputedResult2.main do
			if (value1.entry.key == Key or value1.headerKey == Key) and value1.isOverSplit then
				return OverSplitRectModule(ComputedResult1)
			end
		end
		return ComputedResult1.regions.content
	end
	
	local function countCoveredRelayout(p6, p7)
		-- upvalues: Shell (copy), t6 (copy), paneRectOf (copy), Display (copy), ChromeLayout (copy), p1 (copy), ShellHealthTelemetryModule (upval)
		local Key = p6.key
		
		if table.find(Shell.panes(p7).onScreen, Key) ~= nil then
			t6[Key] = nil
			
			return
		end
		local PaneRectOfResult = paneRectOf(Key, p7)
		local Width = if PaneRectOfResult then PaneRectOfResult.width else 0
		local Entry = t6[Key]
		local ViewportSize = Display.getViewportSize(p7)
		local TextSizeOffset = Display.getTextSizeOffset(p7)
		local PlatformScale = Display.getPlatformScale(p7)
		local InsetsSourcePlacement = ChromeLayout.getInsetsSourcePlacement()
		local IsLandscape = Display.getIsLandscape(p7)
		local SafeAreaResult = p1.safeArea(p7)
		local StatusBarHeight = Display.getStatusBarHeight(p7)
		
		if Entry ~= nil and Entry.width ~= Width and Entry.viewport == ViewportSize and Entry.textSizeOffset == TextSizeOffset and Entry.platformScale == PlatformScale and Entry.insetsSourcePlacement == InsetsSourcePlacement and Entry.isLandscape == IsLandscape then
			local SafeArea = Entry.safeArea
			
			if SafeArea.left == SafeAreaResult.left and (SafeArea.top == SafeAreaResult.top and (SafeArea.right == SafeAreaResult.right and SafeArea.bottom == SafeAreaResult.bottom)) and Entry.statusBarHeight == StatusBarHeight then
				ShellHealthTelemetryModule.sendLuaAppLayout_CoveredRelayout({ route = p6.name })
			end
		end
		t6[Key] = {
			width = Width,
			viewport = ViewportSize,
			textSizeOffset = TextSizeOffset,
			platformScale = PlatformScale,
			insetsSourcePlacement = InsetsSourcePlacement,
			isLandscape = IsLandscape,
			safeArea = SafeAreaResult,
			statusBarHeight = StatusBarHeight
		}
	end
	
	local Effect1 = SignalsModule.createEffect(function(p6)
		-- upvalues: Shell (copy), countCoveredRelayout (copy)
		for _, value in Shell.state.contexts(p6) do
			for _, value1 in value.pageStack do
				local SubtabState = value.subtabStates[value1.key]
				
				if SubtabState == nil then
					if not value1.scope.isDisposed() then
						countCoveredRelayout(value1, p6)
						continue
					end
					continue
				end
				for _, value2 in SubtabState.visited do
					if not value2.scope.isDisposed() then
						countCoveredRelayout(value2, p6)
					end
				end
			end
		end
	end)
	
	local _ = function(p7, Presentation)
		-- upvalues: Shell (copy), SignalsModule (upval), WholePixelsModule (upval), StoreModule (copy), GetCompositionLayoutModule (upval)
		local Transient = Shell.registry.getTransient(p7.name, p7.element)
		
		return if Transient == nil or Transient.element ~= "spotlight" then nil else SignalsModule.createComputed(function(p8)
			-- upvalues: Presentation (copy), WholePixelsModule (upval), StoreModule (upval), GetCompositionLayoutModule (upval)
			return if Presentation(p8) == "spotlightContained" then WholePixelsModule(StoreModule.getTokens(p8).Padding.Large) else GetCompositionLayoutModule().getLayout(p8).margin
		end)
	end
	
	local t15 = {}
	
	local function spotlightGeometryOf(p7)
		-- upvalues: t15 (copy), spotlightFieldOf (copy), TransientPresentationModule (copy), SignalsModule (upval), Computed1 (copy)
		local Entry = t15[p7.key]
		
		if Entry ~= nil then
			return Entry
		end
		local SpotlightFieldOfResult = spotlightFieldOf(p7.name, TransientPresentationModule.spotlight(p7.key, p7.name).reveal.anchorRect)
		local config = {
			fieldRects = SpotlightFieldOfResult,
			panelMaxHeight = SignalsModule.createComputed(function(p8)
				-- upvalues: SpotlightFieldOfResult (copy), Computed1 (upval)
				local v4 = SpotlightFieldOfResult(p8)
				local Wide = v4.wide
				local CardInsets = v4.cardInsets
				local Height = Computed1(p8).height
				
				return if Wide == nil or CardInsets == nil then Height else math.max(0, Height - (math.round(Wide.y) - math.round(CardInsets.top)))
			end)
		}
		
		if not p7.scope.isDisposed() then
			local Key = p7.key
			t15[Key] = config
			p7.scope.onDispose(function()
				-- upvalues: t15 (upval), Key (copy), TransientPresentationModule (upval)
				t15[Key] = nil
				TransientPresentationModule.discardUnshownSpotlight(Key)
			end)
		end
		return config
	end
	
	local function entryHeightWith(p7, Callback)
		-- upvalues: Shell (copy), spotlightGeometryOf (copy), SignalsModule (upval), Computed1 (copy), WholePixelsModule (upval), StoreModule (copy)
		local Transient = Shell.registry.getTransient(p7.name, p7.element)
		
		if Transient == nil or Transient.element ~= "spotlight" then
			return nil
		else
			local SpotlightGeometryOfResult = spotlightGeometryOf(p7)
			local FieldRectsFunction = SpotlightGeometryOfResult.fieldRects
			local PanelMaxHeightFunction = SpotlightGeometryOfResult.panelMaxHeight
			
			return SignalsModule.createComputed(function(p8)
				-- upvalues: Callback (copy), Computed1 (upval), FieldRectsFunction (copy), WholePixelsModule (upval), StoreModule (upval), PanelMaxHeightFunction (copy)
				if Callback(p8) == "spotlightContained" then
					local FieldRectsResult = FieldRectsFunction(p8)
					local WholePixelsModuleResult = WholePixelsModule(StoreModule.getTokens(p8).Stroke.Standard)
					local Wide = FieldRectsResult.wide
					local CardInsets = FieldRectsResult.cardInsets
					local NewRounded = if Wide == nil or CardInsets == nil then nil else math.round(Wide.height + CardInsets.top) + WholePixelsModuleResult
					
					return if NewRounded == nil then PanelMaxHeightFunction(p8) else math.max(0, PanelMaxHeightFunction(p8) - NewRounded)
				else
					return Computed1(p8).height
				end
			end)
		end
	end
	
	local _ = function(p7, Presentation)
		-- upvalues: Shell (copy)
		local Transient = Shell.registry.getTransient(p7.name, p7.element)
		
		return if Transient == nil or Transient.element ~= "spotlight" then nil else function(p8): boolean
			-- upvalues: Presentation (copy)
			return Presentation(p8) == "spotlightContained"
		end
	end
	
	local function entryWidthWith(p7, Presentation)
		-- upvalues: SignalsModule (upval), Computed3 (copy), Display (copy), cardInsetsOf (copy), StoreModule (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), transientBodyWidth (copy), paneRectOf (copy)
		local Key = p7.key
		
		return SignalsModule.createComputed(function(p8)
			-- upvalues: Presentation (copy), Computed3 (upval), Display (upval), cardInsetsOf (upval), StoreModule (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), transientBodyWidth (upval), p7 (copy), paneRectOf (upval), Key (copy)
			local v4 = Presentation(p8)
			
			if v4 == "spotlightFullScreen" then
				return Computed3(p8).X
			elseif v4 == "spotlightContained" then
				local X = Computed3(p8).X
				
				return (math.max(math.min(WholePixelsModule(SpotlightCardWidthModule.of(X, Display.getPlatformScale(p8), (StoreModule.getTokens(p8)))), X - 2 * cardInsetsOf(p8).left), 0))
			elseif v4 == "page" then
				local v5 = paneRectOf(Key, p8)
				
				return if v5 then v5.width else 0
			else
				return transientBodyWidth(p7, v4, p8)
			end
		end)
	end
	
	local _ = function(p7)
		-- upvalues: SignalsModule (upval), paneRectOf (copy), BoundsModule (upval), Computed4 (copy)
		local Key = p7.key
		
		return SignalsModule.createComputed(function(p8)
			-- upvalues: paneRectOf (upval), Key (copy), BoundsModule (upval), Computed4 (upval)
			local Content = paneRectOf(Key, p8)
			
			if Content == nil then
				return BoundsModule.EMPTY
			else
				local Vector = Computed4(p8)
				
				return BoundsModule.fromPositionSize(Vector2.new(Vector.X + Content.x, Vector.Y + Content.y), Vector2.new(Content.width, Content.height))
			end
		end, BoundsModule.equals)
	end
	
	local Signal3 = SignalsModule.createSignal(nil)
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule({ getViewportSize = GetViewportSizeFunction })
	local ChromeLayoutStoreModule1 = CreateChromeLayoutStoreModule({
		getViewportSize = Computed3,
		getViewportOrigin = Computed4
	})
	
	local _ = function(p7, p8)
		-- upvalues: FocusFramesModule (copy)
		local SetScreenDefaultResult = nil
		
		return function(p9)
			-- upvalues: SetScreenDefaultResult (ref), p8 (copy), FocusFramesModule (upval), p7 (copy)
			local Callback: () -> () = SetScreenDefaultResult
			SetScreenDefaultResult = nil
			
			if Callback ~= nil then
				Callback()
			end
			if p9 ~= nil then
				SetScreenDefaultResult = if p8 then FocusFramesModule.setScreenDefault(p7, p9) else FocusFramesModule.setDefault(p7, p9)
			end
		end
	end
	
	local function subtabsOf(p7)
		-- upvalues: Shell (copy), SignalsModule (upval)
		return if Shell.navigationStructure.structure(false).containers[p7.name] == nil then nil else {
			visible = function()
				-- upvalues: Shell (upval), p7 (copy)
				return Shell.state.shownSubtabs(p7)
			end,
			selectedSubtab = SignalsModule.createComputed(function(p8)
				-- upvalues: Shell (upval), p7 (copy)
				local SubtabState = nil
				for _, value in Shell.state.contexts(p8) do
					SubtabState = value.subtabStates[p7.key]
					
					if SubtabState then
						return SubtabState.selected.name
					end
				end
				return ""
			end),
			pressSubtab = function(p9)
				-- upvalues: Shell (upval), p7 (copy)
				Shell.commands.pressSubtab(p9, p7.key)
			end
		}
	end
	
	Shell.bindViewModels(function(p8, p9)
		-- upvalues: Shell (copy), SignalsModule (upval), GetCompositionLayoutModule (upval), Display (copy), Computed13 (copy), FocusFramesModule (copy), companionOf (copy), Signal3 (copy), p1 (copy), storeOf (copy), ChromeLayoutStoreModule1 (copy), ChromeLayoutStoreModule (copy), paneRectOf (copy), BoundsModule (upval), Computed4 (copy), Computed3 (copy), cardInsetsOf (copy), StoreModule (copy), WholePixelsModule (upval), SpotlightCardWidthModule (upval), transientBodyWidth (copy), entryHeightWith (copy), subtabsOf (copy)
		local Name = p8.name
		local Element = p8.element
		local Computed = SignalsModule.createComputed(function(p10)
			-- upvalues: Shell (upval), Name (copy), Element (copy), GetCompositionLayoutModule (upval), Display (upval), Computed13 (upval)
			local Transient = Shell.registry.getTransient(Name, Element)
			
			if Transient == nil then
				return "page"
			end
			if Transient.element ~= "spotlight" then
				return Transient.element
			end
			local ResolveBreakpointResult = GetCompositionLayoutModule().values.resolveBreakpoint(Display.getDesignSpaceViewportWidth(p10))
			
			if ResolveBreakpointResult ~= "XSmall" and ResolveBreakpointResult ~= "Small" then
				local Transient1 = Shell.registry.getTransient(Name)
				local Spotlight = if Transient1 then Transient1.options.spotlight else nil
				
				if Spotlight ~= nil and Spotlight.anchorAction ~= nil and Computed13(p10).getSpotlightField(p10) ~= nil then
					return "spotlightContained"
				end
			end
			return "spotlightFullScreen"
		end)
		local Key = p8.key
		local IsDialog: boolean = p9.kind == "transient" and (p9.element == "dialog" or p9.element == "sheet")
		local SetScreenDefaultResult = nil
		local config = {
			presentation = Computed,
			tethered = Shell.tethered,
			focusFrames = FocusFramesModule,
			companion = if p9.kind == "transient" and p9.element == "companion" then companionOf(p8, p9) else nil,
			attached = Shell.isEntryOnScreen(p8.key),
			isEntryActive = Shell.isEntryActive(p8.key),
			defaultFocusRef = function(p10)
				-- upvalues: SetScreenDefaultResult (ref), IsDialog (copy), FocusFramesModule (upval), Key (copy)
				local Callback: () -> () = SetScreenDefaultResult
				SetScreenDefaultResult = nil
				
				if Callback ~= nil then
					Callback()
				end
				if p10 ~= nil then
					SetScreenDefaultResult = if IsDialog then FocusFramesModule.setScreenDefault(Key, p10) else FocusFramesModule.setDefault(Key, p10)
				end
			end,
			navPlacement = if p9.kind == "transient" then Signal3 else p1.navPlacement,
			chromeLayout = if p9.kind == "transient" then if p9.element == "spotlight" then ChromeLayoutStoreModule1 else ChromeLayoutStoreModule else storeOf(p8)
		}
		local Computed1 = nil
		
		if p9.kind == "transient" then
			Computed1 = nil
		else
			local Key1 = p8.key
			Computed1 = SignalsModule.createComputed(function(p10)
				-- upvalues: paneRectOf (upval), Key1 (copy), BoundsModule (upval), Computed4 (upval)
				local Content = paneRectOf(Key1, p10)
				
				if Content == nil then
					return BoundsModule.EMPTY
				else
					local Vector = Computed4(p10)
					
					return BoundsModule.fromPositionSize(Vector2.new(Vector.X + Content.x, Vector.Y + Content.y), Vector2.new(Content.width, Content.height))
				end
			end, BoundsModule.equals)
		end
		config.paneBounds = Computed1
		local Key2 = p8.key
		config.width = SignalsModule.createComputed(function(p10)
			-- upvalues: Computed (copy), Computed3 (upval), Display (upval), cardInsetsOf (upval), StoreModule (upval), WholePixelsModule (upval), SpotlightCardWidthModule (upval), transientBodyWidth (upval), p8 (copy), paneRectOf (upval), Key2 (copy)
			local v4 = Computed(p10)
			
			if v4 == "spotlightFullScreen" then
				return Computed3(p10).X
			elseif v4 == "spotlightContained" then
				local X = Computed3(p10).X
				
				return (math.max(math.min(WholePixelsModule(SpotlightCardWidthModule.of(X, Display.getPlatformScale(p10), (StoreModule.getTokens(p10)))), X - 2 * cardInsetsOf(p10).left), 0))
			elseif v4 == "page" then
				local v5 = paneRectOf(Key2, p10)
				
				return if v5 then v5.width else 0
			else
				return transientBodyWidth(p8, v4, p10)
			end
		end)
		local Transient = Shell.registry.getTransient(p8.name, p8.element)
		config.margin = if Transient == nil or Transient.element ~= "spotlight" then nil else SignalsModule.createComputed(function(p10)
			-- upvalues: Computed (copy), WholePixelsModule (upval), StoreModule (upval), GetCompositionLayoutModule (upval)
			return if Computed(p10) == "spotlightContained" then WholePixelsModule(StoreModule.getTokens(p10).Padding.Large) else GetCompositionLayoutModule().getLayout(p10).margin
		end)
		config.height = entryHeightWith(p8, Computed)
		local Transient1 = Shell.registry.getTransient(p8.name, p8.element)
		config.waitsForData = if Transient1 == nil or Transient1.element ~= "spotlight" then nil else function(p10): boolean
			-- upvalues: Computed (copy)
			return Computed(p10) == "spotlightContained"
		end
		config.subtabs = subtabsOf(p8)
		
		return config
	end)
	local NavPlacementFunction = p1.navPlacement
	local Computed25 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: NavPlacementFunction (copy)
		return NavPlacementFunction ~= nil and NavPlacementFunction(p8) == "rail"
	end)
	local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
	MainCollectionLayoutStoreModule.setContentRegionWidthSource(SignalsModule.createComputed(function(p8)
		-- upvalues: Computed8 (copy)
		return Computed8(p8).regions.content.width
	end))
	
	return {
		shell = Shell,
		display = Display,
		presentationOf = presentationOf,
		chromeLayout = ChromeLayout,
		chromeLayoutOf = chromeLayoutOf,
		activeChromeLayout = Computed13,
		isResolved = Computed,
		isWideLayout = Computed25,
		composition = Computed9,
		baseComposition = Computed8,
		supportShape = Computed11,
		surfaces = Computed10,
		entryWidthOf = function(p8)
			-- upvalues: entryWidthWith (copy), presentationOf (copy)
			return entryWidthWith(p8, presentationOf(p8.name, p8.element))
		end,
		guiSize = GetViewportSizeFunction,
		appArea = Computed1,
		beyondAppArea = Computed2,
		contentBleed = {
			get = ChromeLayout.getContentBleed,
			subscribe = ChromeLayout.onContentBleed
		},
		paneRectOf = paneRectOf,
		windowFrame = Computed6,
		windowFrameInGui = Computed7,
		openWindowFrame = Computed5,
		setScrollSource = setScrollSource,
		activeScrollSource = Computed12,
		scrollSourceOf = scrollSourceOf,
		spotlightFieldOf = spotlightFieldOf,
		spotlightPanelMaxHeightOf = spotlightPanelMaxHeightOf,
		spotlightBodyTopOf = spotlightBodyTopOf,
		spotlightDividerHeight = spotlightDividerHeight,
		spotlightGeometryOf = spotlightGeometryOf,
		spotlightRestHeightOf = spotlightRestHeightOf,
		setSpotlightRestHeight = setSpotlightRestHeight,
		spotlightAnchorPlaceOf = anchorPlaceOf,
		closingSpotlights = TransientPresentationModule.closingSpotlights,
		focusFrames = FocusFramesModule,
		reveal = revealOf,
		snackbar = Requests.currentSnackbar,
		removeSnackbar = Requests.removeCurrentSnackbar,
		notification = Requests.currentNotification,
		notificationPlacement = Computed16,
		dismissNotification = Requests.dismissCurrentNotification,
		setNotificationPaused = Requests.setNotificationPaused,
		notificationHovered = Requests.notificationHovered,
		drawnNotification = Computed17,
		notificationClosed = function(p8)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p8)
		end,
		transientPresentation = TransientPresentationModule,
		notificationHoldAvailable = Computed18,
		notificationView = Computed19,
		notificationWidths = Computed20,
		notificationHeldSince = Requests.notificationHeldSince,
		notificationHoldProgress = Requests.notificationHoldProgress,
		notificationFocused = Requests.notificationFocused,
		notificationCountdowns = Requests.notificationCountdowns,
		safeArea = p1.safeArea,
		appCompanion = Computed21,
		contextCompanion = Computed22,
		companionFillsViewport = Computed15,
		companionHoldAvailable = Computed23,
		drawer = Computed24,
		drawerOpen = Requests.drawerOpen,
		closeDrawer = Requests.closeDrawerByUser,
		destroy = function()
			-- upvalues: MainCollectionLayoutStoreModule (copy), Effect (copy), Effect1 (copy), Shell (copy), BackTimeModule (copy), PageMemoryModule (copy), DismissSnackbarOnRouteChangeModuleResult (copy), TransientPresentationModule (copy)
			MainCollectionLayoutStoreModule.setContentRegionWidthSource(nil)
			Effect()
			Effect1()
			Shell.state.setActiveChangeListener(nil)
			BackTimeModule.stop()
			PageMemoryModule.stop()
			DismissSnackbarOnRouteChangeModuleResult()
			TransientPresentationModule.destroy()
		end
	}
end