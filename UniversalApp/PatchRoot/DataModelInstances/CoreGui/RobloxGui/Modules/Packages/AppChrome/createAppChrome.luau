local Parent = script:FindFirstAncestor("AppChrome").Parent
local NavigationAnalyticsModule = require(Parent.AppShell.NavigationAnalytics)
local HeaderKeyOfModule = require(Parent.AppShell.headerKeyOf)
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local SplitVariantOfModule = require(Parent.AppShell.splitVariantOf)
local CreateSafeAreaInsetsModule = require(Parent.Adaptivity.Display.createSafeAreaInsets)
local CreateSystemBarInsetsModule = require(Parent.Adaptivity.Display.createSystemBarInsets)
local ShouldUseDeviceSafeInsetsModule = require(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local AppChromeAnalyticsModule = require(script.Parent.AppChromeAnalytics)
local ChromeExperimentsStateStoreModule = require(script.Parent.Generated.StateStores.ChromeExperimentsStateStore)
local AffixedElementsModule = require(script.Parent.affixedElements)
local ComputeChromeInsetsModule = require(script.Parent.computeChromeInsets)
local CreateHeaderArtModule = require(script.Parent.createHeaderArt)
local CreateHeaderBarFitModule = require(script.Parent.createHeaderBarFit)
local CreateNavItemsModule = require(script.Parent.createNavItems)
local GetNavLabelModule = require(script.Parent.getNavLabel)
local IsLongNavNamesOnModule = require(script.Parent.isLongNavNamesOn)
local PerHeaderModule = require(script.Parent.perHeader)
local ResolveInsetBackgroundModule = require(script.Parent.resolveInsetBackground)
local DeriveNavBarModule = require(script.Parent.deriveNavBar)
local DeriveHeaderBarModule = require(script.Parent.deriveHeaderBar)
local DeriveReturnAffordanceModule = require(script.Parent.deriveReturnAffordance)
local ResolveUiModule = require(script.Parent.resolveUi)
local RouteChromeModule = require(script.Parent.routeChrome)
local SameResolvedUiModule = require(script.Parent.sameResolvedUi)
local config = { left = 0, top = 0, right = 0, bottom = 0 }
local t = {}
local t1 = {}

local function _()
	-- upvalues: GetStoreModule (copy), SignalsModule (copy)
	local StoreModule = GetStoreModule()
	
	return SignalsModule.createComputed(function(p1)
		-- upvalues: StoreModule (copy)
		local Tokens = StoreModule.getTokens(p1)
		local Color = Tokens.Color
		
		return {
			surface = Color.Surface.Surface_0,
			navigationBar = Color.Common.NavigationBar,
			windowRadius = Tokens.Radius.Medium,
			panel = Color.Surface.Surface_100,
			headerClear = {
				Transparency = 1,
				Color3 = Color.Surface.Surface_0.Color3
			}
		}
	end)
end

local function noAppArea(_)
	return { x = 0, y = 0, width = 0, height = 0 }
end

local function sameTrailing(Trailing, Trailing1): boolean
	-- upvalues: TypedTutilsModule (copy)
	if #Trailing ~= #Trailing1 then
		return false
	end
	for i, value in Trailing do
		if not TypedTutilsModule.shallowEqual(value, Trailing1[i]) then
			return false
		end
	end
	return true
end

local function sameHeaderBar(p1, p2)
	-- upvalues: TypedTutilsModule (copy), sameTrailing (copy)
	return TypedTutilsModule.shallowEqual(p1, p2, { actions = true, declaredActions = true, trailing = true }) and (TypedTutilsModule.shallowEqual(p1.actions, p2.actions) and (TypedTutilsModule.shallowEqual(p1.declaredActions, p2.declaredActions) and sameTrailing(p1.trailing, p2.trailing)))
end

local function headerStackOf(List, Key)
	local PageStack = nil
	local SubtabStates = nil
	for _, value in List do
		PageStack = value.pageStack
		SubtabStates = value.subtabStates
		
		for i, value1 in PageStack do
			if value1.key == Key then
				local MoveResult = table.move(PageStack, 1, i, 1, {})
				
				for i1, value2 in MoveResult do
					local SubtabState = SubtabStates[value2.key]
					
					if SubtabState then
						MoveResult[i1] = SubtabState.selected
					end
				end
				local SubtabState = SubtabStates[value1.key]
				
				return {
					entries = MoveResult,
					active = if SubtabState then SubtabState.selected else value1,
					headerEntry = if SubtabState then value1 else nil,
					isWindow = value.isWindow,
					below = if SubtabState == nil and i > 1 then PageStack[i - 1] else nil,
					above = table.move(PageStack, i + 1, #PageStack, 1, {})
				}
			end
		end
	end
	return nil
end

local function splitEntriesOf(p1, Callback)
	local Copy = table.clone(p1.entries)
	
	for _, value in p1.above do
		if not Callback(value.name) then break end
		table.insert(Copy, value)
	end
	return Copy
end

local function liveEntryKeys(List)
	local Keys = {}
	
	for _, value in List do
		for _, value1 in value.pageStack do
			local SubtabState = value.subtabStates[value1.key]
			
			if not SubtabState then
				table.insert(Keys, value1.key)
				continue
			end
			for _, value2 in SubtabState.visited do
				table.insert(Keys, value2.key)
			end
		end
	end
	return Keys
end

return function(p2)
	-- upvalues: t1 (copy), AffixedElementsModule (copy), t (copy), SignalsModule (copy), HeaderKeyOfModule (copy), DeriveNavBarModule (copy), PerHeaderModule (copy), headerStackOf (copy), splitEntriesOf (copy), DeriveHeaderBarModule (copy), sameHeaderBar (copy), DeriveReturnAffordanceModule (copy), ChromeExperimentsStateStoreModule (copy), CreateSafeAreaInsetsModule (copy), CreateSystemBarInsetsModule (copy), ShouldUseDeviceSafeInsetsModule (copy), config (copy), GetNavLabelModule (copy), TypedTutilsModule (copy), RouteChromeModule (copy), ComputeChromeInsetsModule (copy), SplitVariantOfModule (copy), ResolveUiModule (copy), SameResolvedUiModule (copy), ReportShellErrorModule (copy), ResolveInsetBackgroundModule (copy), Parent (copy), NavigationAnalyticsModule (copy), GetCompositionLayoutModule (copy), CreateHeaderBarFitModule (copy), liveEntryKeys (copy), SignalsExperimentalModule (copy), CreateHeaderArtModule (copy), noAppArea (copy), AppChromeAnalyticsModule (copy), CreateNavItemsModule (copy), IsLongNavNamesOnModule (copy), GetStoreModule (copy)
	local Shell = p2.shell
	local Registry = Shell.registry
	local RouteStackFunction = Shell.state.routeStack
	local ContextsFunction = Shell.state.contexts
	local Display = p2.display
	local Metrics = p2.metrics
	local Definition = p2.definition
	local CompositionFunction = p2.composition
	local Contributions = Definition.contributions or t1
	for contribution in Contributions do
		assert(AffixedElementsModule.byPosition[contribution] ~= nil, `createAppChrome: contribution position "{contribution}" has no row in affixedElements; add its region and kind there`)
	end
	local GetHeightFunction2 = (Contributions.headerBelowRow or t).getHeight
	local GetHeightFunction1 = (Contributions.subtab or t).getHeight
	local GetHeightFunction3 = (Contributions.screenTop or t).getHeight
	local ScreenBottom = Contributions.screenBottom or t
	local GetShownFunction = ScreenBottom.getShown
	local GetHeightFunction = ScreenBottom.getHeight
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: GetShownFunction (copy)
		return GetShownFunction ~= nil and GetShownFunction(p3)
	end)
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: GetHeightFunction (copy), Computed (copy)
		return if GetHeightFunction == nil or not Computed(p3) then 0 else GetHeightFunction(p3)
	end)
	local GetShownFunction1 = (Contributions.navigationLeading or t).getShown
	local GetShownFunction2 = (Contributions.navigationTrailing or t).getShown
	local IsNavBarUsuallyPresentFunction = Definition.isNavBarUsuallyPresent
	local Policy = p2.policy
	local IsActionAvailable = if Policy then Policy.isActionAvailable else nil
	local HasHeaderWidgetsOf = p2.headerWidgetsOf ~= nil
	local LayoutMode = Shell.layoutMode
	local GetPreferredInput = p2.input.getPreferredInput
	local GetOwnNavBarVisibleFunction = Definition.getOwnNavBarVisible
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: HeaderKeyOfModule (upval), ContextsFunction (copy), Shell (copy)
		return HeaderKeyOfModule(ContextsFunction(p3), Shell.active(p3).activePage.key)
	end)
	local Computed3 = SignalsModule.createComputed(function(p3)
		-- upvalues: DeriveNavBarModule (upval), p2 (copy), Display (copy)
		return DeriveNavBarModule.resolvePlacement(p2.input.getTouchEnabled(p3), Display.getIsLandscape(p3))
	end)
	
	local function _(p3)
		-- upvalues: Shell (copy)
		return function(p4)
			-- upvalues: Shell (upval), p3 (copy)
			return Shell.isInSupportRegion(p4, p3)
		end
	end
	
	local PerHeaderModuleResult = PerHeaderModule(ContextsFunction, function(p3)
		-- upvalues: SignalsModule (upval), headerStackOf (upval), ContextsFunction (copy), Shell (copy), splitEntriesOf (upval), DeriveHeaderBarModule (upval), Registry (copy), LayoutMode (copy), GetPreferredInput (copy), p2 (copy), IsActionAvailable (copy), HasHeaderWidgetsOf (copy), Definition (copy), Computed3 (copy), sameHeaderBar (upval)
		local Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: headerStackOf (upval), ContextsFunction (upval), p3 (copy), Shell (upval), splitEntriesOf (upval)
			local HeaderStackOfResult = headerStackOf(ContextsFunction(p4), p3)
			
			return if HeaderStackOfResult == nil or HeaderStackOfResult.isWindow then "collapsed" else Shell.supportPaneModeFor(splitEntriesOf(HeaderStackOfResult, function(p5)
				-- upvalues: Shell (upval), p4 (copy)
				return Shell.isInSupportRegion(p5, p4)
			end), p4)
		end)
		
		return SignalsModule.createComputed(function(p4)
			-- upvalues: headerStackOf (upval), ContextsFunction (upval), p3 (copy), DeriveHeaderBarModule (upval), Registry (upval), splitEntriesOf (upval), Shell (upval), Computed (copy), LayoutMode (upval), GetPreferredInput (upval), p2 (upval), IsActionAvailable (upval), HasHeaderWidgetsOf (upval), Definition (upval), Computed3 (upval)
			local HeaderStackOfResult = headerStackOf(ContextsFunction(p4), p3)
			
			if HeaderStackOfResult == nil then
				return DeriveHeaderBarModule({ entries = {}, registry = Registry }, p4)
			end
			local Entries = HeaderStackOfResult.entries
			local Entries1 = if HeaderStackOfResult.isWindow then Entries else splitEntriesOf(HeaderStackOfResult, function(p5)
				-- upvalues: Shell (upval), p4 (copy)
				return Shell.isInSupportRegion(p5, p4)
			end)
			local ActionContext = {
				headerEntries = Entries,
				supportPaneMode = Computed,
				canSplit = function(p5)
					-- upvalues: LayoutMode (upval), Shell (upval), Entries1 (ref)
					return LayoutMode.splitAvailable(p5) and Shell.isSplitEligible(Entries1)
				end,
				hasSupportContent = function(p5)
					-- upvalues: Shell (upval), Entries1 (ref)
					return Shell.hasSupportContent(Entries1, p5 or false)
				end,
				preferredInput = GetPreferredInput,
				isTvRemote = p2.input.getIsTvRemote
			}
			local Below = HeaderStackOfResult.below
			local LookupResult = Shell.navigationStructure.lookup(p4)
			local Container = if Below then Shell.navigationStructure.structure(p4).containers[Below.name] else nil
			local LeadingFrom = nil
			
			if Container ~= nil and LookupResult.viewContainers[HeaderStackOfResult.active.name] == nil then
				for _, subtab in Container.subtabs do
					if subtab.route == HeaderStackOfResult.active.name then
						LeadingFrom = Below
						break
					end
				end
			end
			return DeriveHeaderBarModule({
				entries = HeaderStackOfResult.entries,
				registry = Registry,
				active = HeaderStackOfResult.active.key,
				leadingFrom = LeadingFrom,
				headerEntry = HeaderStackOfResult.headerEntry,
				viewModelOf = Shell.state.viewModelOf,
				headerOverrides = Shell.state.headerOverrides,
				isActionAvailable = IsActionAvailable,
				actionContext = ActionContext,
				hasAppActions = HasHeaderWidgetsOf,
				titleKeyOf = Shell.titleKeyOf,
				isInnerNavigationAtRoot = Definition.isInnerNavigationAtRoot,
				shouldShowBackOverNativeWrapper = Definition.shouldShowBackOverNativeWrapper,
				isNavigationDrawerAvailable = Registry.drawer ~= nil and Computed3(p4) == "bottom",
				isWindow = HeaderStackOfResult.isWindow
			}, p4)
		end, sameHeaderBar)
	end)
	local PerHeaderModuleResult1 = PerHeaderModule(ContextsFunction, function(p4)
		-- upvalues: PerHeaderModuleResult (copy)
		local PerHeaderModuleResultResult = PerHeaderModuleResult(p4)
		
		return function(p5)
			-- upvalues: PerHeaderModuleResultResult (copy)
			return PerHeaderModuleResultResult(p5).declaredActions
		end
	end)
	local PerHeaderModuleResult2 = PerHeaderModule(ContextsFunction, function(p4)
		-- upvalues: headerStackOf (upval), ContextsFunction (copy), DeriveReturnAffordanceModule (upval), Registry (copy), Definition (copy)
		return function(p5)
			-- upvalues: headerStackOf (upval), ContextsFunction (upval), p4 (copy), DeriveReturnAffordanceModule (upval), Registry (upval), Definition (upval)
			local HeaderStackOfResult = headerStackOf(ContextsFunction(p5), p4)
			
			return HeaderStackOfResult ~= nil and DeriveReturnAffordanceModule({
				entries = HeaderStackOfResult.entries,
				registry = Registry,
				active = HeaderStackOfResult.active.key,
				headerEntry = HeaderStackOfResult.headerEntry,
				isInnerNavigationAtRoot = Definition.isInnerNavigationAtRoot,
				shouldShowBackOverNativeWrapper = Definition.shouldShowBackOverNativeWrapper,
				isWindow = HeaderStackOfResult.isWindow
			}, p5)
		end
	end)
	local PerHeaderModuleResult3 = PerHeaderModule(ContextsFunction, function(p4)
		-- upvalues: Shell (copy), headerStackOf (upval), ContextsFunction (copy)
		local IsWindowEntry = Shell.state.isWindowEntry(p4)
		
		return function(p5): boolean
			-- upvalues: IsWindowEntry (copy), headerStackOf (upval), ContextsFunction (upval), p4 (copy)
			if IsWindowEntry then
				local HeaderStackOfResult = headerStackOf(ContextsFunction(p5), p4)
				
				return HeaderStackOfResult ~= nil and (HeaderStackOfResult.isWindow and HeaderStackOfResult.active.key == HeaderStackOfResult.entries[1].key)
			else
				return false
			end
		end
	end)
	ChromeExperimentsStateStoreModule.get().setIsNavBarAvailable(Definition.hasNavBar)
	local Computed4 = SignalsModule.createComputed(function(p4)
		-- upvalues: Definition (copy), DeriveNavBarModule (upval), RouteStackFunction (copy), Registry (copy), Display (copy), IsNavBarUsuallyPresentFunction (copy), GetOwnNavBarVisibleFunction (copy), Shell (copy)
		return if Definition.hasNavBar then DeriveNavBarModule.resolveVisible({
			entries = RouteStackFunction(p4),
			registry = Registry,
			viewportSize = Display.getViewportSize(p4),
			isLandscape = Display.getIsLandscape(p4),
			isUsuallyPresent = not IsNavBarUsuallyPresentFunction or IsNavBarUsuallyPresentFunction(p4),
			isOwnVisible = not GetOwnNavBarVisibleFunction or GetOwnNavBarVisibleFunction(p4),
			transient = Shell.active(p4).transient
		}) else false
	end)
	local SafeAreaFunction = nil
	
	local function v73() end
	
	if p2.safeArea then
		SafeAreaFunction = p2.safeArea
	else
		SafeAreaFunction, v73 = CreateSafeAreaInsetsModule(Display)
	end
	local SystemBarInsetsModule, SystemBarInsetsModule2 = CreateSystemBarInsetsModule()
	local Computed5 = SignalsModule.createComputed(function(p4)
		-- upvalues: SafeAreaFunction (ref), ShouldUseDeviceSafeInsetsModule (copy), config (upval)
		local SafeAreaResult = SafeAreaFunction(p4)
		
		return if ShouldUseDeviceSafeInsetsModule then SafeAreaResult else config
	end)
	local Computed6 = SignalsModule.createComputed(function(p4)
		-- upvalues: p2 (copy), GetNavLabelModule (upval), Metrics (copy)
		local List = {}
		
		for _, value in p2.visibleTabs(p4) do
			table.insert(List, GetNavLabelModule(value.labelKey, p4))
		end
		return Metrics.navigationRailCaptionsFit(List, p4)
	end)
	local Computed7 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: Definition (copy), ChromeExperimentsStateStoreModule (upval), Computed3 (copy)
		return Definition.hasNavBar and (ChromeExperimentsStateStoreModule.get().getIsContainedEnabled(p5) and Computed3(p5) == "rail")
	end)
	local GetIsContentUnderInsetsEnabledFunction = ChromeExperimentsStateStoreModule.get().getIsContentUnderInsetsEnabled
	local Frozen = table.freeze({ top = 0, bottom = 0 })
	
	local _ = function(p5: number, p6)
		-- upvalues: GetIsContentUnderInsetsEnabledFunction (copy), Frozen (copy), Computed5 (copy)
		if p5 > 0 or not GetIsContentUnderInsetsEnabledFunction(p6) then
			return Frozen
		else
			local ComputedResult = Computed5(p6)
			
			return { top = ComputedResult.top, bottom = ComputedResult.bottom }
		end
	end
	
	local Computed8 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: ChromeExperimentsStateStoreModule (upval), Definition (copy), Computed3 (copy), Computed7 (copy), Display (copy), Metrics (copy), Computed6 (copy)
		local GetResult = ChromeExperimentsStateStoreModule.get()
		
		return if Definition.hasNavBar and GetResult.getIsRailExpandEnabled(p5) and Computed3(p5) == "rail" and not Computed7(p5) then Metrics.navigationRailExpandsAt(Display.getViewportSize(p5).X, p5) and not Computed6(p5) else false
	end)
	local Computed9 = SignalsModule.createComputed(function(p5): boolean
		-- upvalues: Definition (copy), ChromeExperimentsStateStoreModule (upval), Computed3 (copy)
		return Definition.hasNavBar and (ChromeExperimentsStateStoreModule.get().getIsFloatingBarEnabled(p5) and Computed3(p5) == "bottom")
	end)
	local Computed10 = SignalsModule.createComputed(function(p5)
		-- upvalues: Computed3 (copy), GetShownFunction1 (copy), GetShownFunction2 (copy)
		local IsRail = Computed3(p5) == "rail"
		
		return {
			hasLeading = GetShownFunction1 ~= nil and (IsRail and GetShownFunction1(p5)),
			hasTrailing = GetShownFunction2 ~= nil and (IsRail and GetShownFunction2(p5))
		}
	end, TypedTutilsModule.shallowEqual)
	
	local function screenTopHidden(p5): boolean
		-- upvalues: RouteChromeModule (upval), Registry (copy)
		for i, entry in p5.entries do
			if i == 1 or entry.key == p5.active.key then
				local RouteChromeModuleResult = RouteChromeModule(Registry, entry)
				
				if RouteChromeModuleResult and RouteChromeModuleResult.shouldDisableTopBanner == true then
					return true
				end
			end
		end
		return false
	end
	
	local PerHeaderModuleResult4 = PerHeaderModule(ContextsFunction, function(p6)
		-- upvalues: SignalsModule (upval), Computed7 (copy), headerStackOf (upval), ContextsFunction (copy), screenTopHidden (copy), ComputeChromeInsetsModule (upval), PerHeaderModuleResult (copy), Display (copy), Metrics (copy), GetHeightFunction2 (copy), GetHeightFunction1 (copy), GetHeightFunction3 (copy), Computed1 (copy), Computed5 (copy), Definition (copy), Computed4 (copy), Computed3 (copy), Computed8 (copy), Computed9 (copy), Computed10 (copy), TypedTutilsModule (upval)
		return SignalsModule.createComputed(function(Scope)
			-- upvalues: Computed7 (upval), headerStackOf (upval), ContextsFunction (upval), p6 (copy), screenTopHidden (upval), ComputeChromeInsetsModule (upval), PerHeaderModuleResult (upval), Display (upval), Metrics (upval), GetHeightFunction2 (upval), GetHeightFunction1 (upval), GetHeightFunction3 (upval), Computed1 (upval), Computed5 (upval), Definition (upval), Computed4 (upval), Computed3 (upval), Computed8 (upval), Computed9 (upval), Computed10 (upval)
			local ComputedResult = Computed7(Scope)
			local HeaderStackOfResult = headerStackOf(ContextsFunction(Scope), p6)
			local HasHeaderEntry: boolean = HeaderStackOfResult ~= nil and HeaderStackOfResult.headerEntry ~= nil
			local Inverted: boolean = HeaderStackOfResult ~= nil and not screenTopHidden(HeaderStackOfResult)
			
			return ComputeChromeInsetsModule({
				isHeaderBarVisible = PerHeaderModuleResult(p6)(Scope).visible,
				statusBarHeight = if HeaderStackOfResult == nil or not HeaderStackOfResult.isWindow then Display.getStatusBarHeight(Scope) else 0,
				viewportWidth = Display.getViewportSize(Scope).X,
				metrics = Metrics,
				scope = Scope,
				headerBelowRowHeight = if GetHeightFunction2 then GetHeightFunction2(Scope) else 0,
				subtabHeight = if GetHeightFunction1 and HasHeaderEntry then GetHeightFunction1(Scope) else 0,
				screenTopHeight = if GetHeightFunction3 and Inverted then GetHeightFunction3(Scope) else 0,
				screenBottomHeight = Computed1(Scope),
				deviceBottomInset = Computed5(Scope).bottom,
				hasNavBar = Definition.hasNavBar,
				isNavBarVisible = Computed4(Scope),
				placement = Computed3(Scope),
				isRailExpanded = Computed8(Scope),
				isFloatingBar = Computed9(Scope),
				isContained = ComputedResult,
				hasLeading = ComputedResult and Computed10(Scope).hasLeading,
				hasTrailing = ComputedResult and Computed10(Scope).hasTrailing
			})
		end, TypedTutilsModule.shallowEqual)
	end)
	local Computed11 = SignalsModule.createComputed(function(p6)
		-- upvalues: PerHeaderModuleResult4 (copy), Computed2 (copy)
		local v1 = PerHeaderModuleResult4(Computed2(p6))(p6)
		
		return {
			bottom = v1.bottom,
			left = v1.left,
			panel = v1.panel,
			navTop = v1.navTop,
			screenTop = v1.screenTop,
			screenBottom = v1.screenBottom
		}
	end, TypedTutilsModule.shallowEqual)
	
	local function isContentUnderInsets(p6): boolean
		-- upvalues: GetIsContentUnderInsetsEnabledFunction (copy), Computed11 (copy), Computed5 (copy)
		return GetIsContentUnderInsetsEnabledFunction(p6) and (Computed11(p6).panel == 0 and Computed5(p6).bottom > 0)
	end
	
	local Computed12 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed11 (copy), p2 (copy)
		local ComputedResult = Computed11(p6)
		
		if ComputedResult.panel <= 0 then
			return nil
		else
			local AppAreaResult = if p2.appArea then p2.appArea(p6) else nil
			
			return if AppAreaResult == nil then {
				position = UDim2.fromOffset(ComputedResult.left, ComputedResult.panel),
				size = UDim2.new(1, -(ComputedResult.left + ComputedResult.panel), 1, -2 * ComputedResult.panel)
			} else {
				position = UDim2.fromOffset(AppAreaResult.x + ComputedResult.left, AppAreaResult.y + ComputedResult.panel),
				size = UDim2.fromOffset(AppAreaResult.width - ComputedResult.left - ComputedResult.panel, AppAreaResult.height - 2 * ComputedResult.panel)
			}
		end
	end, TypedTutilsModule.shallowEqual)
	local Computed13 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed2 (copy), headerStackOf (upval), ContextsFunction (copy), Shell (copy), SplitVariantOfModule (upval), Registry (copy), ResolveUiModule (upval), Computed4 (copy), Computed3 (copy), PerHeaderModuleResult (copy), GetHeightFunction3 (copy), GetHeightFunction2 (copy), GetHeightFunction1 (copy), Computed (copy), screenTopHidden (copy)
		local ComputedResult = Computed2(p6)
		local HeaderStackOfResult = headerStackOf(ContextsFunction(p6), ComputedResult)
		local Screen = Shell.active(p6).screen
		
		return ResolveUiModule({
			variant = if Shell.panes(p6).mode == "split" then SplitVariantOfModule(if Screen then Registry.get(Screen.name) else nil) else "default",
			isNavigationShown = Computed4(p6),
			placement = Computed3(p6),
			isHeaderBarShown = PerHeaderModuleResult(ComputedResult)(p6).visible,
			isContainer = HeaderStackOfResult ~= nil and HeaderStackOfResult.headerEntry ~= nil,
			hasScreenTop = GetHeightFunction3 ~= nil,
			hasHeaderBelowRow = GetHeightFunction2 ~= nil,
			hasSubtab = GetHeightFunction1 ~= nil,
			isScreenBottomShown = Computed(p6),
			isScreenTopHiddenByRequest = HeaderStackOfResult ~= nil and screenTopHidden(HeaderStackOfResult)
		})
	end, SameResolvedUiModule)
	local t2 = {}
	local Effect = SignalsModule.createEffect(function(p6)
		-- upvalues: Computed13 (copy), Shell (copy), t2 (copy), ReportShellErrorModule (upval)
		local ComputedResult = Computed13(p6)
		
		if #ComputedResult.ignoredRequests == 0 then return end
		local Name = Shell.active(p6).activePage.name
		
		for _, ignoredRequest in ComputedResult.ignoredRequests do
			local Text: string = `{Name}:{ignoredRequest}`
			
			if not t2[Text] then
				t2[Text] = true
				ReportShellErrorModule(`{Name} requests {ignoredRequest} hidden, but the host contributes none; the request is ignored`, {
					source = "AppChrome",
					route = Name,
					element = ignoredRequest
				})
			end
		end
	end)
	local Computed14 = SignalsModule.createComputed(function(p7)
		-- upvalues: Shell (copy), RouteStackFunction (copy), RouteChromeModule (upval), Registry (copy), CompositionFunction (copy), p2 (copy), ResolveInsetBackgroundModule (upval), ShouldUseDeviceSafeInsetsModule (copy), SafeAreaFunction (ref), Computed3 (copy), Definition (copy), Computed4 (copy), Metrics (copy), Computed8 (copy)
		local Key = Shell.active(p7).activePage.key
		local IsRevealingSceneBehind = false
		local ShouldKeepInsetBackground = false
		
		for _, value in RouteStackFunction(p7) do
			local RouteChromeModuleResult = RouteChromeModule(Registry, value)
			
			if RouteChromeModuleResult then
				if value.key == Key and RouteChromeModuleResult.doesRevealSceneBehind == true then
					IsRevealingSceneBehind = true
				end
				if RouteChromeModuleResult.doesKeepInsetBackground == true then
					ShouldKeepInsetBackground = true
				end
			end
		end
		local NewX = nil
		local CompositionResult = if CompositionFunction then CompositionFunction(p7) else nil
		
		if CompositionResult ~= nil and CompositionResult.variant == "splitRight" and not CompositionResult.supportExpanded then
			local Support = CompositionResult.regions.support
			
			if Support ~= nil and Support.width > 0 then
				local AppAreaResult = if p2.appArea then p2.appArea(p7) else nil
				NewX = (if AppAreaResult then AppAreaResult.x else 0) + CompositionResult.regions.content.x + CompositionResult.regions.content.width
			end
		end
		return ResolveInsetBackgroundModule({
			isUsingDeviceSafeInsets = ShouldUseDeviceSafeInsetsModule,
			contentRight = NewX,
			insets = SafeAreaFunction(p7),
			isTouch = p2.input.getTouchEnabled(p7),
			isRevealingSceneBehind = IsRevealingSceneBehind,
			shouldKeepInsetBackground = ShouldKeepInsetBackground,
			placement = Computed3(p7),
			isNavBarVisible = Definition.hasNavBar and Computed4(p7),
			railWidth = Metrics.navigationRailWidth(Computed8(p7), p7)
		})
	end)
	local Computed15 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Registry (copy), Shell (copy)
		local GetResult = Registry.get(Shell.active(p8).activePage.name)
		local Chrome = if GetResult then GetResult.options.chrome else nil
		
		return Chrome ~= nil and Chrome.doesRevealSceneBehind == true
	end)
	local Computed16 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: Registry (copy), Shell (copy)
		local GetResult = Registry.get(Shell.active(p8).activePage.name)
		local Chrome = if GetResult then GetResult.options.chrome else nil
		
		return Chrome ~= nil and Chrome.hasThemeBackground == true
	end)
	local IsScrollAwayEnabled = Policy ~= nil and (Policy.isScrollAwayEnabled ~= nil and Policy.isScrollAwayEnabled())
	local DrawerOpenFunction = Shell.requests.drawerOpen
	
	local function isScrollAwayOn(p8)
		-- upvalues: ChromeExperimentsStateStoreModule (upval), IsScrollAwayEnabled (copy)
		local ScrollAwayOverride = ChromeExperimentsStateStoreModule.get().getScrollAwayOverride(p8)
		
		return if ScrollAwayOverride == nil then IsScrollAwayEnabled else ScrollAwayOverride
	end
	
	local Computed17 = SignalsModule.createComputed(function(p8): boolean
		-- upvalues: ChromeExperimentsStateStoreModule (upval), IsScrollAwayEnabled (copy), Computed4 (copy), DrawerOpenFunction (copy), Registry (copy), Shell (copy)
		local ScrollAwayOverride = ChromeExperimentsStateStoreModule.get().getScrollAwayOverride(p8)
		
		if not (if ScrollAwayOverride == nil then IsScrollAwayEnabled else ScrollAwayOverride) or not Computed4(p8) or DrawerOpenFunction(p8) then
			return false
		elseif ChromeExperimentsStateStoreModule.get().getScrollAwayOverride(p8) == true then
			return true
		else
			local GetResult = Registry.get(Shell.active(p8).activePage.name)
			local Chrome = if GetResult then GetResult.options.chrome else nil
			
			return Chrome ~= nil and Chrome.shouldScrollAway == true
		end
	end)
	local Computed18 = SignalsModule.createComputed(function(p8)
		-- upvalues: Registry (copy), Shell (copy)
		local GetResult = Registry.get(Shell.active(p8).activePage.name)
		local Header = if GetResult then GetResult.options.header else nil
		local Chrome = if GetResult then GetResult.options.chrome else nil
		
		return {
			shouldDisableHeaderScrollAway = Header ~= nil and Header.isSticky == true,
			shouldDisableGlobalScrollAwayTouch = Chrome ~= nil and Chrome.shouldDisableGlobalScrollAwayTouch == true
		}
	end, TypedTutilsModule.shallowEqual)
	local PerHeaderModuleResult5 = PerHeaderModule(ContextsFunction, function(p8)
		-- upvalues: PerHeaderModuleResult4 (copy), Shell (copy), SignalsModule (upval), Display (copy), Computed5 (copy), GetIsContentUnderInsetsEnabledFunction (copy), TypedTutilsModule (upval)
		local PerHeaderModuleResultResult = PerHeaderModuleResult4(p8)
		local IsWindowEntry = Shell.state.isWindowEntry(p8)
		
		return SignalsModule.createComputed(function(p9)
			-- upvalues: PerHeaderModuleResultResult (copy), IsWindowEntry (copy), Display (upval), Computed5 (upval), GetIsContentUnderInsetsEnabledFunction (upval)
			local PerHeaderModuleResultResultResult = PerHeaderModuleResultResult(p9)
			local TopDelta = PerHeaderModuleResultResultResult.top - PerHeaderModuleResultResultResult.screenTop
			local StatusBarHeight = if IsWindowEntry then 0 else Display.getStatusBarHeight(p9)
			local Top = if IsWindowEntry or PerHeaderModuleResultResultResult.panel > 0 then 0 else Computed5(p9).top
			local IsContentUnderInsetsEnabled = Top > 0 and (PerHeaderModuleResultResultResult.pinned == 0 and PerHeaderModuleResultResultResult.screenTop == 0) and GetIsContentUnderInsetsEnabledFunction(p9)
			
			return {
				top = PerHeaderModuleResultResultResult.screenTop,
				height = TopDelta,
				travel = TopDelta - PerHeaderModuleResultResultResult.pinned + (if IsContentUnderInsetsEnabled then Top else 0),
				statusBar = StatusBarHeight,
				insetTop = Top,
				hasInsetCover = Top > 0 and not IsContentUnderInsetsEnabled,
				barHeight = TopDelta - PerHeaderModuleResultResultResult.subtab - PerHeaderModuleResultResultResult.headerBelowRow - StatusBarHeight,
				belowRowTop = TopDelta - PerHeaderModuleResultResultResult.subtab - PerHeaderModuleResultResultResult.headerBelowRow,
				belowRow = PerHeaderModuleResultResultResult.headerBelowRow,
				subtabTop = TopDelta - PerHeaderModuleResultResultResult.subtab,
				subtab = PerHeaderModuleResultResultResult.subtab,
				isContained = PerHeaderModuleResultResultResult.panel > 0
			}
		end, TypedTutilsModule.shallowEqual)
	end)
	
	local function activateLeading(p8)
		-- upvalues: Parent (upval), PerHeaderModuleResult (copy), Shell (copy), headerStackOf (upval), ContextsFunction (copy), NavigationAnalyticsModule (upval)
		local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
		local v1 = PerHeaderModuleResult(p8)(false)
		
		if v1.leadingAction == "navigationDrawer" then
			local TitleKey = v1.titleKey
			Shell.requests.showDrawer(v1.titleText or (if TitleKey then GetLocalizationStoreFunction().getText(TitleKey)(false) else nil))
			
			return
		end
		if v1.leadingAction ~= "none" then
			local HeaderStackOfResult = headerStackOf(ContextsFunction(false), p8)
			
			if v1.leadingAction ~= "close" or (HeaderStackOfResult == nil or not HeaderStackOfResult.isWindow) then
				NavigationAnalyticsModule.logButtonClick(v1.entryName, "back")
			end
			Shell.commands.handleBackButton()
		end
	end
	
	local function activateReturn(p8)
		-- upvalues: PerHeaderModuleResult2 (copy), Shell (copy)
		if PerHeaderModuleResult2(p8)(false) then
			Shell.commands.handleBackButton()
		end
	end
	
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local HeaderWidgetsOfFunction = p2.headerWidgetsOf
	local Frozen1 = table.freeze({})
	local ClosingSpotlightsFunction = p2.closingSpotlights
	local Computed19 = SignalsModule.createComputed(function(p8)
		-- upvalues: Registry (copy), Shell (copy), ClosingSpotlightsFunction (copy), Frozen1 (copy)
		local Tbl = nil
		
		local function hold(p9)
			-- upvalues: Registry (upval), Tbl (ref)
			local Transient = Registry.getTransient(p9.name, p9.element)
			local Spotlight = if Transient and Transient.element == "spotlight" then Transient.options.spotlight else nil
			local AnchorAction = if Spotlight then Spotlight.anchorAction else nil
			
			if AnchorAction then
				local Tbl1 = Tbl or {}
				Tbl1[AnchorAction] = true
				Tbl = Tbl1
			end
		end
		
		for _, transient in Shell.active(p8).context.transients do
			hold(transient)
		end
		if ClosingSpotlightsFunction ~= nil then
			for _, value in ClosingSpotlightsFunction(p8) do
				hold(value)
			end
		end
		return if Tbl then table.freeze(Tbl) else Frozen1
	end, TypedTutilsModule.shallowEqual)
	local PerHeaderModuleResult6 = PerHeaderModule(ContextsFunction, function(p9)
		-- upvalues: headerStackOf (upval), ContextsFunction (copy), CreateHeaderBarFitModule (upval), Computed2 (copy), Computed19 (copy), Frozen1 (copy), PerHeaderModuleResult (copy), p2 (copy), Metrics (copy), HeaderWidgetsOfFunction (copy), CompositionLayoutModule (copy)
		local HeaderStackOfResult = headerStackOf(ContextsFunction(false), p9)
		local HeaderEntry = if HeaderStackOfResult then HeaderStackOfResult.headerEntry or HeaderStackOfResult.active else nil
		
		return CreateHeaderBarFitModule({
			anchored = function(p10)
				-- upvalues: Computed2 (upval), p9 (copy), Computed19 (upval), Frozen1 (upval)
				return if Computed2(p10) == p9 then Computed19(p10) else Frozen1
			end,
			bar = PerHeaderModuleResult(p9),
			entryWidth = if HeaderEntry then p2.entryWidthOf(HeaderEntry) else nil,
			metrics = Metrics,
			widgets = function()
				-- upvalues: HeaderWidgetsOfFunction (upval), p9 (copy)
				return if HeaderWidgetsOfFunction then HeaderWidgetsOfFunction(p9) else nil
			end,
			composition = CompositionLayoutModule
		})
	end)
	local HeaderRow = Metrics.headerRow
	local Computed20 = SignalsModule.createComputed(function(p9)
		-- upvalues: p2 (copy), Display (copy), Metrics (copy), HeaderRow (copy)
		local AppAreaFunction = p2.appArea
		local Width = if AppAreaFunction then AppAreaFunction(p9).width else Display.getViewportSize(p9).X
		local HeaderBarHeightResult = Metrics.headerBarHeight(Width, p9)
		local LeadingRowFieldResult = HeaderRow.leadingRowField(Width, p9)
		local FieldHeightResult = HeaderRow.fieldHeight(p9)
		
		return {
			isInline = false,
			room = 0,
			left = LeadingRowFieldResult.left,
			top = (HeaderBarHeightResult - FieldHeightResult) / 2,
			width = LeadingRowFieldResult.width,
			height = FieldHeightResult
		}
	end, TypedTutilsModule.shallowEqual)
	local PerHeaderModuleResult7 = PerHeaderModule(ContextsFunction, function(p9)
		-- upvalues: PerHeaderModuleResult6 (copy), PerHeaderModuleResult (copy), SignalsModule (upval), HeaderRow (copy), Computed20 (copy), TypedTutilsModule (upval)
		local PerHeaderModuleResultResult = PerHeaderModuleResult6(p9)
		local PerHeaderModuleResultResult1 = PerHeaderModuleResult(p9)
		
		return SignalsModule.createComputed(function(p10)
			-- upvalues: PerHeaderModuleResultResult1 (copy), PerHeaderModuleResultResult (copy), HeaderRow (upval), Computed20 (upval)
			local Actions = {}
			
			for _, action in PerHeaderModuleResultResult1(p10).actions do
				local ActionAnchorResult = PerHeaderModuleResultResult.actionAnchor(action, p10)
				
				if ActionAnchorResult ~= nil then
					Actions[action] = {
						frame = ActionAnchorResult.frame,
						isInline = ActionAnchorResult.isInline,
						room = ActionAnchorResult.room,
						fieldHeight = if ActionAnchorResult.isInline then HeaderRow.fieldHeight(p10) else nil
					}
				end
			end
			return { actions = Actions, fullScreen = Computed20(p10) }
		end, function(p11, p12): boolean
			-- upvalues: TypedTutilsModule (upval)
			if p11.fullScreen ~= p12.fullScreen then
				return false
			end
			for i, action in p11.actions do
				local Action = p12.actions[i]
				
				if Action == nil or not TypedTutilsModule.shallowEqual(action, Action) then
					return false
				end
			end
			for action1 in p12.actions do
				if p11.actions[action1] == nil then
					return false
				end
			end
			return true
		end)
	end)
	local ChromeLayout = p2.chromeLayout
	local ChromeLayoutOfFunction = p2.chromeLayoutOf
	local Effect1 = SignalsModule.createEffect(function(p13)
		-- upvalues: ContextsFunction (copy), liveEntryKeys (upval), ChromeLayoutOfFunction (copy), PerHeaderModuleResult7 (copy), HeaderKeyOfModule (upval)
		local ContextsResult = ContextsFunction(p13)
		
		for _, value in liveEntryKeys(ContextsResult) do
			ChromeLayoutOfFunction(value).setSpotlightFieldSource(PerHeaderModuleResult7(HeaderKeyOfModule(ContextsResult, value)))
		end
	end)
	local Key = nil
	local Effect2 = SignalsModule.createEffect(function(p14)
		-- upvalues: ContextsFunction (copy), Computed11 (copy), Computed17 (copy), Computed3 (copy), GetIsContentUnderInsetsEnabledFunction (copy), Frozen (copy), Computed5 (copy), Key (ref), Shell (copy), liveEntryKeys (upval), HeaderKeyOfModule (upval), PerHeaderModuleResult4 (copy), ChromeLayoutOfFunction (copy), SignalsExperimentalModule (upval), ChromeLayout (copy)
		local ContextsResult = ContextsFunction(p14)
		local ComputedResult = Computed11(p14)
		local ComputedResult1 = Computed17(p14)
		local ComputedResult2 = Computed3(p14)
		local List = {}
		local IsContentUnderInsetsEnabled = GetIsContentUnderInsetsEnabledFunction(p14)
		local Frozen1 = nil
		
		if IsContentUnderInsetsEnabled then
			if ComputedResult.panel > 0 or not GetIsContentUnderInsetsEnabledFunction(p14) then
				Frozen1 = Frozen
			else
				local ComputedResult3 = Computed5(p14)
				Frozen1 = {
					top = ComputedResult3.top,
					bottom = ComputedResult3.bottom
				}
			end
		else
			Frozen1 = Frozen
		end
		local DefaultSupportResult = if IsContentUnderInsetsEnabled or Key ~= nil then Shell.defaultSupport(p14) else nil
		local Key1 = if IsContentUnderInsetsEnabled and DefaultSupportResult ~= nil then DefaultSupportResult.key else nil
		for _, value in liveEntryKeys(ContextsResult) do
			local HeaderKeyOfModuleResult = HeaderKeyOfModule(ContextsResult, value)
			table.insert(List, {
				store = ChromeLayoutOfFunction(value),
				insets = PerHeaderModuleResult4(HeaderKeyOfModuleResult)(p14),
				bleed = if IsContentUnderInsetsEnabled and not Shell.state.isWindowEntry(HeaderKeyOfModuleResult) then Frozen1 else Frozen
			})
		end
		SignalsExperimentalModule.batch(function()
			-- upvalues: ChromeLayout (upval), ComputedResult2 (copy), Frozen1 (copy), ComputedResult (copy), ComputedResult1 (copy), Key (upval), Key1 (copy), ChromeLayoutOfFunction (upval), List (copy)
			ChromeLayout.setInsetsSourcePlacement(ComputedResult2)
			ChromeLayout.setContentBleed(Frozen1)
			ChromeLayout.setBottomInset(ComputedResult.bottom + Frozen1.bottom)
			ChromeLayout.setLeftInset(ComputedResult.left)
			ChromeLayout.setPanelInset(ComputedResult.panel)
			ChromeLayout.setScreenBottomReservedHeight(ComputedResult.screenBottom + Frozen1.bottom)
			ChromeLayout.setScrollAway(ComputedResult1)
			
			if Key ~= nil and Key ~= Key1 then
				ChromeLayoutOfFunction(Key).setHeight(0)
			end
			if Key1 ~= nil then
				ChromeLayoutOfFunction(Key1).setHeight(Frozen1.top)
			end
			Key = Key1
			
			for _, value in List do
				local Insets = value.insets
				value.store.setHeight(Insets.top + value.bleed.top)
				value.store.setScrollAwayHeight(if Insets.screenTop > 0 or value.bleed.top > 0 then Insets.top - Insets.screenTop else nil)
			end
		end)
	end)
	local HasBeyondAppArea: boolean = p2.appArea ~= nil and (p2.paneRectOf ~= nil and p2.beyondAppArea ~= nil)
	local HeaderArtModule, HeaderArtModule2, HeaderArtModule3 = CreateHeaderArtModule({
		contexts = ContextsFunction,
		isWindowEntry = Shell.state.isWindowEntry,
		headerBarOf = PerHeaderModuleResult,
		headerFrameOf = PerHeaderModuleResult5,
		appArea = p2.appArea or noAppArea,
		paneRectOf = if HasBeyondAppArea then p2.paneRectOf else nil,
		beyondAppArea = if HasBeyondAppArea then p2.beyondAppArea else nil,
		themeArt = Definition.themeArt,
		isThemeBackgroundPage = Computed16,
		composition = CompositionFunction
	})
	local NewAppChromeAnalytics = AppChromeAnalyticsModule.create(p2.deviceTier)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Visible = nil
	local Effect3 = SignalsModule.createEffect(function(p15)
		-- upvalues: Computed4 (copy), Visible (ref), NewAppChromeAnalytics (copy), Signal2 (copy)
		local ComputedResult = Computed4(p15)
		
		if Visible ~= nil and ComputedResult ~= Visible then
			NewAppChromeAnalytics.visibilityStart(ComputedResult)
			Signal2({ visible = ComputedResult })
		end
		Visible = ComputedResult
	end)
	local NavItemsModule = CreateNavItemsModule(p2.visibleTabs, Shell.active, Definition.getBadge)
	local LayoutFeatures = {
		splitPane = Shell.layoutFeatures.splitPane,
		floatingBar = { name = "floatingBar", isOn = Computed9 },
		railExpanded = { name = "railExpanded", isOn = Computed8 },
		contained = { name = "contained", isOn = Computed7 },
		scrollAway = { name = "scrollAway", isOn = isScrollAwayOn },
		longNavNames = { name = "longNavNames", isOn = IsLongNavNamesOnModule }
	}
	local StoreModule = GetStoreModule()
	
	return {
		activeHeaderKey = Computed2,
		headerBarOf = PerHeaderModuleResult,
		declaredActionsOf = PerHeaderModuleResult1,
		headerFitOf = PerHeaderModuleResult6,
		headerFrameOf = PerHeaderModuleResult5,
		spotlightFieldOf = PerHeaderModuleResult7,
		activateLeading = activateLeading,
		isReturnAffordanceShown = PerHeaderModuleResult2,
		isReturnAffordanceClose = PerHeaderModuleResult3,
		activateReturn = activateReturn,
		insetsOf = PerHeaderModuleResult4,
		navItems = NavItemsModule,
		navPlacement = Computed3,
		isRailExpanded = Computed8,
		isFloatingBar = Computed9,
		isContained = Computed7,
		isContentUnderInsets = isContentUnderInsets,
		layoutFeatures = LayoutFeatures,
		isNavBarVisible = Computed4,
		sharedInsets = Computed11,
		scrollAway = Computed17,
		scrollAwayRules = Computed18,
		deviceInsets = Computed5,
		systemBarInsets = SystemBarInsetsModule,
		isRevealingSceneBehind = Computed15,
		insetBackground = Computed14,
		containedPanelBox = Computed12,
		backgroundFills = SignalsModule.createComputed(function(p15)
			-- upvalues: StoreModule (copy)
			local Tokens = StoreModule.getTokens(p15)
			local Color = Tokens.Color
			
			return {
				surface = Color.Surface.Surface_0,
				navigationBar = Color.Common.NavigationBar,
				windowRadius = Tokens.Radius.Medium,
				panel = Color.Surface.Surface_100,
				headerClear = {
					Transparency = 1,
					Color3 = Color.Surface.Surface_0.Color3
				}
			}
		end),
		themeArt = HeaderArtModule,
		headerArtOf = HeaderArtModule2,
		themeBackground = HeaderArtModule3,
		navigationContributions = Computed10,
		ui = Computed13,
		screenBottomShown = Computed,
		screenBottomHeight = Computed1,
		navTelemetry = NewAppChromeAnalytics,
		navVisibilityChange = Signal,
		destroy = function()
			-- upvalues: Effect3 (copy), Effect (copy), Effect1 (copy), Effect2 (copy), SystemBarInsetsModule2 (copy), v73 (ref)
			Effect3()
			Effect()
			Effect1()
			Effect2()
			SystemBarInsetsModule2()
			v73()
		end
	}
end