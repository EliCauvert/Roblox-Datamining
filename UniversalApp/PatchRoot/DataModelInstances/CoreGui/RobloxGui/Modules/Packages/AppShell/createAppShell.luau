local Parent = script:FindFirstAncestor("AppShell").Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local AppShellErrorsModule = require(script.Parent.Generated.AppShellErrors)
local CreateLayoutModeModule = require(script.Parent.createLayoutMode)
local CreateNavigationStateModule = require(script.Parent.createNavigationState)
local CreateNavigationStructureModule = require(script.Parent.createNavigationStructure)
local CreateSplitPaneTelemetryModule = require(script.Parent.createSplitPaneTelemetry)
local IsEntryActiveModule = require(script.Parent.isEntryActive)
local CreateStartupFlowModule = require(script.Parent.createStartupFlow)
local CreateTetheredModule = require(script.Parent.createTethered)
local CreateTransientRequestsModule = require(script.Parent.createTransientRequests)
local ReportShellErrorModule = require(script.Parent.reportShellError)
local DeclaredChainOfModule = require(script.Parent.declaredChainOf)
local ShownSubtabsOfModule = require(script.Parent.shownSubtabsOf)
local SplitPanePolicyModule = require(script.Parent.SplitPanePolicy)
local GetRegionModule = require(script.Parent.getRegion)
local NavigationStructureOfModule = require(script.Parent.navigationStructureOf)
local RegistryIndexOfModule = require(script.Parent.registryIndexOf)
local ResolveNavigationModule = require(script.Parent.resolveNavigation)
local ResolvePanesModule = require(script.Parent.resolvePanes)
local TransientRequestsOfModule = require(script.Parent.transientRequestsOf)
local TransientRoutesModule = require(script.Parent.transientRoutes)
local ValidateNavigationStructureModule = require(script.Parent.Generated.validateNavigationStructure)

local function samePanes(Regions, Regions1)
	-- upvalues: TypedTutilsModule (copy)
	return TypedTutilsModule.shallowEqual(Regions, Regions1, {
		content = true,
		support = true,
		onScreen = true,
		overSplit = true
	}) and (TypedTutilsModule.shallowEqual(Regions.content, Regions1.content) and (TypedTutilsModule.shallowEqual(Regions.support, Regions1.support) and (TypedTutilsModule.shallowEqual(Regions.onScreen, Regions1.onScreen) and TypedTutilsModule.shallowEqual(Regions.overSplit, Regions1.overSplit))))
end

local function sameActive(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return TypedTutilsModule.shallowEqual(p1, p2, { regions = true }) and TypedTutilsModule.shallowEqual(p1.regions, p2.regions)
end

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), TransientRequestsOfModule (copy), CreateTransientRequestsModule (copy), SignalsModule (copy), AppShellErrorsModule (copy), CreatePersistedValueModule (copy), ValidateNavigationStructureModule (copy), CreateNavigationStructureModule (copy), RegistryIndexOfModule (copy), NavigationStructureOfModule (copy), CreateStartupFlowModule (copy), CreateNavigationStateModule (copy), SplitPanePolicyModule (copy), CreateLayoutModeModule (copy), GetInputStoreModule (copy), ResolvePanesModule (copy), samePanes (copy), CreateSplitPaneTelemetryModule (copy), sameActive (copy), TypedTutilsModule (copy), CreateTetheredModule (copy), GetRegionModule (copy), HostFlagsModule (copy), ResolveNavigationModule (copy), ReportShellErrorModule (copy), TransientRoutesModule (copy), DeclaredChainOfModule (copy), ShownSubtabsOfModule (copy), CreateSignalMapModule (copy), IsEntryActiveModule (copy)
	local Registry = p1.registry
	local IsSubtabVisible = p1.isSubtabVisible or function(_): boolean
		return true
	end
	local AnalyticsNameOf = p1.analyticsNameOf or function(p2, _)
		return p2
	end
	local RuntimeHost = GetRuntimeHostFunction()
	local GetResult = TransientRequestsOfModule.get(RuntimeHost) or CreateTransientRequestsModule(RuntimeHost)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: GetResult (copy)
		for _, value in GetResult.appLayer(p2) do
			if value.element == "dialog" and not value.isDismissible then
				return true
			end
		end
		return false
	end)
	
	local function reportStructure(p3)
		-- upvalues: AppShellErrorsModule (upval)
		AppShellErrorsModule.report("navigationStructure", p3, { source = "AppShell.navigationStructure" })
	end
	
	local Cache = nil
	local config = { writes = 0, reads = 0 }
	Cache = CreatePersistedValueModule(RuntimeHost, {
		key = "NavigationStructureOverride",
		backend = "appStorage",
		scope = "device",
		identity = "clear",
		version = ValidateNavigationStructureModule.VERSION,
		onError = function(p3, p4)
			-- upvalues: config (copy), AppShellErrorsModule (upval), Cache (ref)
			if p3 == "write" then
				config.writes += 1
				AppShellErrorsModule.report("storage", p4, { source = "AppShell.navigationStructure" })
				
				return
			end
			config.reads += 1
			AppShellErrorsModule.report("navigationStructure", `cached override: {p4}`, { source = "AppShell.navigationStructure" })
			local Success, Result = pcall(Cache.clear)
			
			if not Success then
				AppShellErrorsModule.report("navigationStructure", `cached override clear: {tostring(Result)}`, { source = "AppShell.navigationStructure" })
			end
		end
	})
	local NavigationStructureModule = CreateNavigationStructureModule({
		defaults = p1.navigationStructure,
		index = RegistryIndexOfModule(Registry, p1.navigationStructure),
		cache = Cache,
		cacheFaults = function()
			-- upvalues: config (copy)
			return config
		end,
		identity = RuntimeHost.identity,
		report = reportStructure,
		isSubtabVisible = p1.isSubtabVisible,
		tabsEnabled = p1.tabsEnabled
	})
	NavigationStructureOfModule.register(RuntimeHost, NavigationStructureModule)
	
	local function _()
		-- upvalues: NavigationStructureModule (copy)
		return NavigationStructureModule.structure(false)
	end
	
	local StartupFlowModule = if p1.startup then CreateStartupFlowModule({
		signInState = RuntimeHost.identity.signInState,
		userId = RuntimeHost.identity.userId,
		startupRoute = p1.startup.startupRoute,
		landingRoute = p1.startup.landingRoute,
		initialRoute = function()
			-- upvalues: NavigationStructureModule (copy)
			return NavigationStructureModule.structure(false).initial
		end,
		beforeSignedInReset = NavigationStructureModule.applyAtSignIn,
		onUserLeft = NavigationStructureModule.atUserLeft,
		ready = p1.startup.ready
	}) else nil
	local NavigationStateModule, NavigationStateModule2 = CreateNavigationStateModule(Registry, NavigationStructureModule, {
		initial = if StartupFlowModule then StartupFlowModule.startRoute else nil,
		appGate = Computed,
		clock = RuntimeHost.clock,
		shouldOpenPagesInWindows = p1.shouldOpenPagesInWindows,
		isSubtabVisible = IsSubtabVisible,
		beforeApply = function(p3, p4, p5)
			-- upvalues: AnalyticsNameOf (copy), RuntimeHost (copy)
			if p4 then
				local NavigationTtiModule = require(script.Parent.navigationTti)
				local AnalyticsNameOfResult = AnalyticsNameOf(p3, p5)
				NavigationTtiModule.start(RuntimeHost, AnalyticsNameOfResult)
				NavigationTtiModule.committed(RuntimeHost, AnalyticsNameOfResult)
			end
		end,
		beforeNavigation = GetResult.closeDrawer
	})
	local BindShellResult = GetResult.bindShell({
		registry = Registry,
		navigationStructure = NavigationStructureModule,
		presentInContext = NavigationStateModule2.presentRequest,
		presentCompanion = NavigationStateModule2.presentCompanion,
		closeWindow = function()
			-- upvalues: NavigationStateModule2 (copy)
			NavigationStateModule2.closeWindow()
		end
	})
	local Policy = p1.policy
	local GetSplitPanePolicy = if Policy then Policy.getSplitPanePolicy else nil
	local SplitPanePolicy = if GetSplitPanePolicy then GetSplitPanePolicy() else SplitPanePolicyModule.DEFAULT_OPEN
	local GetTitleKey = if Policy then Policy.getTitleKey else nil
	local PersistedValueModule = CreatePersistedValueModule(GetRuntimeHostFunction(), {
		key = "SplitPaneCollapsedPreference",
		backend = "appStorage",
		format = "text",
		identity = "keep",
		onError = function(p3, p4)
			-- upvalues: AppShellErrorsModule (upval)
			if p3 == "write" then
				AppShellErrorsModule.report("storage", p4, { source = "AppShell.collapsedPreference" })
			end
		end
	})
	local LayoutModeModule = CreateLayoutModeModule({
		display = p1.display,
		splitPanePolicy = SplitPanePolicy,
		collapsedPreference = PersistedValueModule
	})
	local GetLastInputModeFunction = GetInputStoreModule().getLastInputMode
	local GetIsDirectionalFunction = GetInputStoreModule().getIsDirectional
	local GetIsTvRemoteFunction = GetInputStoreModule().getIsTvRemote
	
	local function panesOf(Entries, SplitAvailable, DidHaveSplitAvailableResult, RequestedSupportPaneModeResult, p3)
		-- upvalues: ResolvePanesModule (upval), Registry (copy), NavigationStructureModule (copy), SplitPanePolicy (copy)
		return ResolvePanesModule({
			entries = Entries,
			registry = Registry,
			roles = NavigationStructureModule.structure(p3).routes,
			splitAvailable = SplitAvailable,
			hasDefaultSupport = NavigationStructureModule.structure(p3).defaultSupport ~= nil,
			isSupportSlotEligible = SplitPanePolicy.isSupportSlotEligible,
			isSupportPaneAlwaysExpanded = SplitPanePolicy.isSupportPaneAlwaysExpanded,
			isSupportPaneBypassed = not SplitPanePolicy.isDefaultOpen and (not SplitPanePolicy.shouldAutoExpandOnSupportOpen and RequestedSupportPaneModeResult == "collapsed"),
			didHaveSplitAvailable = DidHaveSplitAvailableResult,
			supportExpanded = RequestedSupportPaneModeResult == "expanded"
		})
	end
	
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: panesOf (copy), NavigationStateModule (copy), LayoutModeModule (copy)
		return panesOf(NavigationStateModule.baseRouteStack(p3), LayoutModeModule.splitAvailable(p3), LayoutModeModule.didHaveSplitAvailable(p3), LayoutModeModule.requestedSupportPaneMode(p3), p3)
	end, samePanes)
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: NavigationStateModule (copy), panesOf (copy), LayoutModeModule (copy), Computed1 (copy)
		return if NavigationStateModule.activeContext(p3).isWindow then panesOf(NavigationStateModule.routeStack(p3), false, false, LayoutModeModule.requestedSupportPaneMode(p3), p3) else Computed1(p3)
	end, samePanes)
	
	local function isSplitPaneOn(p3): boolean
		-- upvalues: Computed1 (copy)
		return Computed1(p3).mode == "split"
	end
	
	local _ = function(p3, p4)
		-- upvalues: LayoutModeModule (copy)
		return if p3.mode == "split" then LayoutModeModule.requestedSupportPaneMode(p4) else "collapsed"
	end
	
	local function supportPaneModeInForce(p3)
		-- upvalues: Computed1 (copy), LayoutModeModule (copy)
		return if Computed1(p3).mode == "split" then LayoutModeModule.requestedSupportPaneMode(p3) else "collapsed"
	end
	
	local function supportPaneModeFor(Entries, p3)
		-- upvalues: panesOf (copy), LayoutModeModule (copy)
		return if panesOf(Entries, LayoutModeModule.splitAvailable(p3), LayoutModeModule.didHaveSplitAvailable(p3), LayoutModeModule.requestedSupportPaneMode(p3), p3).mode == "split" then LayoutModeModule.requestedSupportPaneMode(p3) else "collapsed"
	end
	
	local _ = function(p3, p4)
		return if p3.mode == "split" then p4 elseif p3.isSupportBypassed then "collapsed" else "inactive"
	end
	
	local SplitPaneTelemetryModule = CreateSplitPaneTelemetryModule({
		display = p1.display,
		state = function(p3)
			-- upvalues: Computed1 (copy), LayoutModeModule (copy)
			local ComputedResult = Computed1(p3)
			local RequestedSupportPaneModeResult = LayoutModeModule.requestedSupportPaneMode(p3)
			
			return if ComputedResult.mode == "split" then RequestedSupportPaneModeResult elseif ComputedResult.isSupportBypassed then "collapsed" else "inactive"
		end,
		stateWith = function(p3, SplitAvailable)
			-- upvalues: panesOf (copy), NavigationStateModule (copy), LayoutModeModule (copy)
			local PanesOfResult = panesOf(NavigationStateModule.baseRouteStack(false), SplitAvailable, LayoutModeModule.didHaveSplitAvailable(false), p3, false)
			
			return if PanesOfResult.mode == "split" then p3 elseif PanesOfResult.isSupportBypassed then "collapsed" else "inactive"
		end
	})
	LayoutModeModule.setChangeListener(SplitPaneTelemetryModule.logChange)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Computed3 = SignalsModule.createComputed(function(p3)
		-- upvalues: NavigationStateModule (copy), Computed2 (copy), Signal (copy)
		local ActiveContextResult = NavigationStateModule.activeContext(p3)
		local ComputedResult = Computed2(p3)
		local RouteStackResult = NavigationStateModule.routeStack(p3)
		
		local function _(Key)
			-- upvalues: RouteStackResult (copy)
			for _, value in RouteStackResult do
				if value.key == Key then
					return value
				end
			end
			return nil
		end
		
		local RouteStackResultEntry = RouteStackResult[#RouteStackResult]
		local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
		local config = {
			context = ActiveContextResult,
			screen = if ActiveContextResult.entryType == "global" then ActiveContextResult.pageStack[1] else nil,
			subtab = if SubtabState then SubtabState.selected else nil,
			activePage = RouteStackResultEntry
		}
		local Regions = {}
		local ContentEntry = ComputedResult.content[#ComputedResult.content]
		local v1 = nil
		
		for i, value in RouteStackResult do
			if value.key == ContentEntry then
				v1 = value
				break
			end
		end
		Regions.content = v1 or RouteStackResultEntry
		local Support = nil
		
		if ComputedResult.mode == "split" and #ComputedResult.overSplit == 0 then
			if #ComputedResult.support > 0 then
				local SupportEntry = ComputedResult.support[#ComputedResult.support]
				Support = nil
				
				for _, i in RouteStackResult do
					if i.key == SupportEntry then
						Support = i
						break
					end
				end
			else
				Support = Signal(p3)
			end
		else
			Support = nil
		end
		Regions.support = Support
		config.regions = Regions
		config.transient = ActiveContextResult.transients[#ActiveContextResult.transients]
		
		return config
	end, sameActive)
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	local Effect = SignalsModule.createEffect(function(p4)
		-- upvalues: GetResult (copy), Signal1 (copy), NavigationStateModule2 (copy), TypedTutilsModule (upval), Signal2_1 (copy)
		local AppLayerResult = GetResult.appLayer(p4)
		local SignalResult = Signal1(false)
		local t = {}
		
		for _, value in SignalResult do
			if table.find(AppLayerResult, value.request) then
				t[value.request] = value
			end
		end
		local List = {}
		
		for _, Request in AppLayerResult do
			table.insert(List, t[Request] or {
				request = Request,
				entry = NavigationStateModule2.openApp(Request.route, Request.routeParameters, Request.attach)
			})
		end
		if TypedTutilsModule.shallowEqual(List, SignalResult) then return end
		Signal2_1(List)
		
		for _, value1 in SignalResult do
			if t[value1.request] == nil then
				NavigationStateModule2.closeApp(value1.entry)
			end
		end
	end)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Effect1 = SignalsModule.createEffect(function(p5)
		-- upvalues: GetResult (copy), Signal3 (copy), Signal2_2 (copy), NavigationStateModule2 (copy)
		local AppCompanionResult = GetResult.appCompanion(p5)
		local SignalResult = Signal3(false)
		
		if SignalResult ~= nil and SignalResult.request == AppCompanionResult then return end
		Signal2_2(if AppCompanionResult then {
			request = AppCompanionResult,
			entry = NavigationStateModule2.openApp(AppCompanionResult.route, AppCompanionResult.routeParameters)
		} else nil)
		
		if SignalResult ~= nil then
			NavigationStateModule2.closeApp(SignalResult.entry)
		end
	end)
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	local Effect2 = SignalsModule.createEffect(function(p5)
		-- upvalues: GetResult (copy), Signal4 (copy), Signal2_3 (copy), NavigationStateModule2 (copy)
		local DrawerResult = GetResult.drawer(p5)
		local SignalResult = Signal4(false)
		
		if SignalResult ~= nil and SignalResult.request == DrawerResult then return end
		Signal2_3(if DrawerResult then {
			request = DrawerResult,
			entry = NavigationStateModule2.openApp(DrawerResult.route, DrawerResult.routeParameters)
		} else nil)
		
		if SignalResult ~= nil then
			NavigationStateModule2.closeApp(SignalResult.entry)
		end
	end)
	local Computed4 = SignalsModule.createComputed(function(p5)
		-- upvalues: NavigationStructureModule (copy), Computed1 (copy), LayoutModeModule (copy)
		local DefaultSupport = NavigationStructureModule.structure(p5).defaultSupport
		local ComputedResult = Computed1(p5)
		
		return if DefaultSupport == nil or ComputedResult.mode ~= "split" or #ComputedResult.support > 0 or LayoutModeModule.requestedSupportPaneMode(p5) == "collapsed" then nil else DefaultSupport
	end)
	local Effect3 = SignalsModule.createEffect(function(p5)
		-- upvalues: Computed4 (copy), Signal (copy), Registry (copy), Signal2 (copy), NavigationStateModule2 (copy)
		local ComputedResult = Computed4(p5)
		local SignalResult = Signal(false)
		
		if SignalResult ~= nil and SignalResult.name == ComputedResult then return end
		local GetResult = if ComputedResult == nil then nil else Registry.get(ComputedResult)
		Signal2(if GetResult == nil then nil else NavigationStateModule2.openDefaultSupport(GetResult))
		
		if SignalResult ~= nil then
			NavigationStateModule2.closeApp(SignalResult)
		end
	end)
	local Effect4 = SignalsModule.createEffect(function(p5)
		-- upvalues: Computed (copy), NavigationStateModule2 (copy)
		if not Computed(p5) then
			NavigationStateModule2.presentQueued()
		end
	end)
	local TetheredModule, TetheredModule2 = CreateTetheredModule({
		topKey = SignalsModule.createComputed(function(p5)
			-- upvalues: Signal1 (copy), Signal4 (copy), Computed3 (copy), Signal3 (copy)
			local SignalResult = Signal1(p5)
			local SignalResultEntry = SignalResult[#SignalResult]
			
			if SignalResultEntry then
				return SignalResultEntry.entry.key
			end
			local SignalResult1 = Signal4(p5)
			
			if SignalResult1 then
				return SignalResult1.entry.key
			end
			local ComputedResult = Computed3(p5)
			
			if ComputedResult.transient then
				return ComputedResult.transient.key
			end
			local SignalResult2 = Signal3(p5)
			
			if SignalResult2 then
				return SignalResult2.entry.key
			else
				local Companion = ComputedResult.context.companion
				
				return if Companion then Companion.key else ComputedResult.activePage.key
			end
		end)
	})
	
	local function supportKeys()
		-- upvalues: NavigationStructureModule (copy), NavigationStateModule (copy), GetRegionModule (upval), Registry (copy), SplitPanePolicy (copy)
		local Keys = {}
		local Routes = NavigationStructureModule.structure(false).routes
		local PageStackResult = NavigationStateModule.pageStack(false)
		
		for i, value in NavigationStateModule.routeStack(false) do
			local Route = Routes[value.name]
			
			if GetRegionModule(Registry.get(value.name), if Route then Route.region else nil, SplitPanePolicy.isSupportSlotEligible, SplitPanePolicy.isSupportPaneAlwaysExpanded) == "support" then
				table.insert(Keys, PageStackResult[i].key)
			end
		end
		return Keys
	end
	
	local Eligibles = {}
	local Effect5 = SignalsModule.createEffect(function(p5)
		-- upvalues: Computed2 (copy), NavigationStateModule (copy), Eligibles (copy), NavigationStateModule2 (copy), supportKeys (copy)
		local Eligible = Computed2(p5).eligible
		local Key = NavigationStateModule.activeContext(p5).key
		
		if Eligibles[Key] and not Eligible then
			NavigationStateModule2.remove(supportKeys(), NavigationStateModule.lastMotion())
		end
		Eligibles[Key] = Eligible
		local t = {}
		
		for i, value in NavigationStateModule.contexts(false) do
			t[value.key] = true
		end
		for i in Eligibles do
			if not t[i] then
				Eligibles[i] = nil
			end
		end
	end)
	
	local _ = function(p6): number
		return if p6.mode == "split" then #p6.support else 0
	end
	
	local v2 = 0
	local Effect6 = SignalsModule.createEffect(function(p6)
		-- upvalues: Computed1 (copy), GetLastInputModeFunction (copy), LayoutModeModule (copy), v2 (ref), SplitPanePolicy (copy)
		local ComputedResult = Computed1(p6)
		local CountSupport: number = if ComputedResult.mode == "split" then #ComputedResult.support else 0
		local IsFocus = GetLastInputModeFunction(p6) == "Focus"
		
		if CountSupport > 0 then
			LayoutModeModule.requestedSupportPaneMode(p6)
		end
		local v3: number = v2
		v2 = CountSupport
		
		if CountSupport == 0 then
			LayoutModeModule.setTemporarySupportPaneMode(nil)
			
			return
		end
		if IsFocus or SplitPanePolicy.isSupportPaneAlwaysExpanded then
			LayoutModeModule.setTemporarySupportPaneMode("expanded")
			
			return
		end
		if v3 == 0 then
			LayoutModeModule.setTemporarySupportPaneMode(if SplitPanePolicy.shouldAutoExpandOnSupportOpen then "normal" else LayoutModeModule.requestedSupportPaneMode(false))
		end
	end)
	local Computed5 = SignalsModule.createComputed(function(p6)
		-- upvalues: Computed2 (copy), LayoutModeModule (copy), GetIsDirectionalFunction (copy), HostFlagsModule (upval), GetIsTvRemoteFunction (copy), Signal (copy), GetLastInputModeFunction (copy), SplitPanePolicy (copy)
		local ComputedResult = Computed2(p6)
		local CountSupport: number = if ComputedResult.mode == "split" then #ComputedResult.support else 0
		local IsExpanded = LayoutModeModule.requestedSupportPaneMode(p6) == "expanded"
		local IsSplit = Computed2(p6).mode == "split"
		local Inverted = not GetIsDirectionalFunction(p6) or (if HostFlagsModule().FFlagSplitPaneMicroGamepadPointerControls then GetIsTvRemoteFunction(p6) else false)
		local Inverted1 = IsSplit and (Signal(p6) ~= nil and (#Computed2(p6).overSplit == 0 and Inverted))
		
		return if IsSplit and GetLastInputModeFunction(p6) ~= "Focus" then {
			canBack = CountSupport > 1 and not IsExpanded,
			canExpand = if CountSupport > 0 then not SplitPanePolicy.isSupportPaneAlwaysExpanded else IsExpanded and not SplitPanePolicy.isSupportPaneAlwaysExpanded,
			isExpanded = IsExpanded,
			canClose = CountSupport > 0 and not IsExpanded,
			canCollapse = Inverted1
		} else {
			canBack = false,
			canExpand = false,
			canClose = false,
			isExpanded = IsExpanded,
			canCollapse = Inverted1
		}
	end, function(p6, p7): boolean
		return p6.canBack == p7.canBack and (p6.canExpand == p7.canExpand and (p6.isExpanded == p7.isExpanded and p6.canClose == p7.canClose)) and p6.canCollapse == p7.canCollapse
	end)
	
	local _ = function(): boolean
		-- upvalues: supportKeys (copy), LayoutModeModule (copy), NavigationStateModule2 (copy)
		local SupportKeysResult = supportKeys()
		
		if #SupportKeysResult == 0 then
			return false
		else
			LayoutModeModule.setTemporarySupportPaneMode(nil)
			NavigationStateModule2.remove(SupportKeysResult)
			
			return true
		end
	end
	
	local function goBackInSupportRegion(): boolean
		-- upvalues: Computed2 (copy), NavigationStateModule (copy), NavigationStateModule2 (copy)
		local ComputedResult = Computed2(false)
		local SupportEntry = ComputedResult.support[#ComputedResult.support]
		
		if ComputedResult.mode ~= "split" or SupportEntry == nil then
			return false
		end
		local Keys = {}
		local v3 = false
		local PageStackResult = NavigationStateModule.pageStack(false)
		
		for i, value in NavigationStateModule.routeStack(false) do
			v3 = v3 or value.key == SupportEntry
			
			if v3 then
				table.insert(Keys, PageStackResult[i].key)
			end
		end
		NavigationStateModule2.remove(Keys)
		
		return true
	end
	
	local function retap(PageStackEntry)
		-- upvalues: NavigationStateModule (copy)
		local RetapTarget = NavigationStateModule.getRetapTarget(PageStackEntry.key)
		
		if RetapTarget == nil then return end
		if RetapTarget.scrollToTop and RetapTarget.scrollToTop() then return end
		if RetapTarget.refresh then
			RetapTarget.refresh({ cause = "tab-retap" })
		end
	end
	
	local function backHandled(ActivePage): boolean
		-- upvalues: NavigationStateModule (copy), ReportShellErrorModule (upval)
		local BackHandler = NavigationStateModule.getBackHandler(ActivePage.key)
		
		if BackHandler == nil then
			return false
		end
		local Success, Result = pcall(BackHandler)
		
		if Success then
			return Result == true
		else
			ReportShellErrorModule(Result, {
				source = "AppShell",
				handler = "back",
				route = ActivePage.name
			})
			
			return false
		end
	end
	
	local _ = function(p6): boolean
		-- upvalues: ReportShellErrorModule (upval)
		local Success, Result = pcall(p6.routeParameters.onDismiss)
		
		if not Success then
			ReportShellErrorModule(Result, { source = "AppShell", handler = "back", route = p6.name })
		end
		return true
	end
	
	local function transientBackConsumed(Transient): boolean
		-- upvalues: backHandled (copy), Registry (copy), TransientRoutesModule (upval), ReportShellErrorModule (upval)
		if backHandled(Transient) then
			return true
		end
		local Transient1 = Registry.getTransient(Transient.name, Transient.element)
		
		if Transient1 and not TransientRoutesModule.isDismissible(Transient1, Transient.routeParameters) then
			return true
		end
		if Transient.name ~= TransientRoutesModule.DATA_DIALOG then
			return false
		end
		local Success, Result = pcall(Transient.routeParameters.onDismiss)
		
		if not Success then
			ReportShellErrorModule(Result, {
				source = "AppShell",
				handler = "back",
				route = Transient.name
			})
		end
		return true
	end
	
	local function runDismissHandler(Transient)
		-- upvalues: NavigationStateModule (copy), ReportShellErrorModule (upval)
		local DismissHandler = NavigationStateModule.getDismissHandler(Transient.key)
		
		if DismissHandler == nil then return end
		local Success, Result = pcall(DismissHandler)
		
		if not Success then
			ReportShellErrorModule(Result, {
				source = "AppShell",
				handler = "dismiss",
				route = Transient.name
			})
		end
	end
	
	local _ = function(): boolean
		-- upvalues: Signal1 (copy), transientBackConsumed (copy), runDismissHandler (copy), GetResult (copy)
		local SignalResult = Signal1(false)
		local SignalResultEntry = SignalResult[#SignalResult]
		
		if SignalResultEntry == nil then
			return false
		end
		if not transientBackConsumed(SignalResultEntry.entry) then
			runDismissHandler(SignalResultEntry.entry)
			GetResult.closeByUser(SignalResultEntry.request)
		end
		return true
	end
	
	local _ = function(): boolean
		-- upvalues: Signal4 (copy), GetResult (copy), backHandled (copy)
		local SignalResult = Signal4(false)
		
		if SignalResult == nil then
			return false
		end
		if GetResult.drawerClosing(false) then
			return false
		end
		if not backHandled(SignalResult.entry) then
			GetResult.closeDrawerByUser("focus-navigation-back")
		end
		return true
	end
	
	local _ = function(Key): boolean
		-- upvalues: Signal4 (copy), GetResult (copy)
		local SignalResult = Signal4(false)
		
		if SignalResult == nil or not GetResult.drawerOpen(false) or Key ~= nil and Key ~= SignalResult.entry.key then
			return false
		else
			GetResult.closeDrawer()
			
			return true
		end
	end
	
	local function closeAppEntry(Key): boolean
		-- upvalues: Signal1 (copy), TransientRoutesModule (upval)
		local SignalResult = Signal1(false)
		local SignalResultEntry = nil
		
		for i = #SignalResult, 1, -1 do
			SignalResultEntry = SignalResult[i]
			
			if Key == SignalResultEntry.entry.key or Key == nil and SignalResultEntry.entry.name ~= TransientRoutesModule.DATA_DIALOG then
				SignalResultEntry.request.close()
				
				return true
			end
		end
		return false
	end
	
	local Callback = nil
	local Count = 0
	local v4 = false
	
	local function runShellChain(Callback)
		-- upvalues: Count (ref), TetheredModule2 (copy), Signal1 (copy), transientBackConsumed (copy), runDismissHandler (copy), GetResult (copy), Signal4 (copy), backHandled (copy), NavigationStateModule (copy), NavigationStateModule2 (copy), Computed3 (copy), p1 (copy)
		Count += 1
		
		if TetheredModule2.closeOnBack() then
			return true
		end
		local SignalResult = Signal1(false)
		local SignalResultEntry = SignalResult[#SignalResult]
		local Flag = nil
		
		if SignalResultEntry == nil then
			Flag = false
		else
			if not transientBackConsumed(SignalResultEntry.entry) then
				runDismissHandler(SignalResultEntry.entry)
				GetResult.closeByUser(SignalResultEntry.request)
			end
			Flag = true
		end
		if Flag then
			return true
		end
		local SignalResult1 = Signal4(false)
		local Flag1 = nil
		
		if SignalResult1 == nil then
			Flag1 = false
		elseif GetResult.drawerClosing(false) then
			Flag1 = false
		else
			if not backHandled(SignalResult1.entry) then
				GetResult.closeDrawerByUser("focus-navigation-back")
			end
			Flag1 = true
		end
		if Flag1 then
			return true
		end
		local ActiveContextResult = NavigationStateModule.activeContext(false)
		local Transient = ActiveContextResult.transients[#ActiveContextResult.transients]
		
		if Transient then
			if transientBackConsumed(Transient) then
				return true
			else
				runDismissHandler(Transient)
				
				return NavigationStateModule2.dismiss(Transient.key, "user")
			end
		elseif backHandled(Computed3(false).activePage) then
			return true
		elseif NavigationStateModule2.goBack("back") then
			return true
		elseif Callback == nil or not Callback() then
			local OnBackUnconsumedFunction = p1.onBackUnconsumed
			
			return OnBackUnconsumedFunction ~= nil and OnBackUnconsumedFunction()
		else
			return true
		end
	end
	
	local function runShellBack(p6)
		-- upvalues: v4 (ref), runShellChain (copy)
		v4 = runShellChain(p6)
		
		return v4
	end
	
	local function dismissCommand(Key)
		-- upvalues: closeAppEntry (copy), Signal4 (copy), GetResult (copy), Signal3 (copy), NavigationStateModule2 (copy)
		repeat
			if closeAppEntry(Key) then break end
			if Key ~= nil then
				local SignalResult = Signal4(false)
				local Flag = nil
				
				if SignalResult == nil or not GetResult.drawerOpen(false) or Key ~= nil and Key ~= SignalResult.entry.key then
					Flag = false
				else
					GetResult.closeDrawer()
					Flag = true
				end
				if Flag then continue end
			end
			local SignalResult = Signal3(false)
			
			if SignalResult == nil or Key == nil or SignalResult.entry.key ~= Key then
				return Key ~= nil and NavigationStateModule2.closeCompanion(Key) or NavigationStateModule2.dismiss(Key)
			else
				SignalResult.request.close()
				
				return true
			end
		until true
		return true
	end
	
	local function linkStackOf(p6, p7)
		-- upvalues: NavigationStructureModule (copy), Registry (copy), ResolveNavigationModule (upval), DeclaredChainOfModule (upval), ShownSubtabsOfModule (upval), IsSubtabVisible (copy)
		local RouteParameters = p6.routeParameters
		local Route = p6.route
		local StructureResult = NavigationStructureModule.structure(false)
		
		if Route == nil then
			return { { name = StructureResult.initial } }, false, false
		end
		local GetResult = Registry.get(Route)
		local ResolveNavigationModuleResult = ResolveNavigationModule(StructureResult, NavigationStructureModule.lookup(false), NavigationStructureModule.index, Route)
		local Kind = ResolveNavigationModuleResult.kind
		local Container = if ResolveNavigationModuleResult.kind == "switchView" and ResolveNavigationModuleResult.isPushed then ResolveNavigationModuleResult.container else nil
		local DeclaredChainOfModuleResult = DeclaredChainOfModule(Registry, NavigationStructureModule.lookup(false), Route, RouteParameters)
		local IsSwitchScreen: boolean = Kind == "switchScreen" or Kind == "switchView" and Container == nil
		local MoveResult = {}
		
		if not IsSwitchScreen then
			local LookupResult = NavigationStructureModule.lookup(false)
			
			for _, value in DeclaredChainOfModuleResult do
				local ViewContainer = LookupResult.viewContainers[value]
				
				if LookupResult.bar[value] ~= nil or ViewContainer ~= nil and LookupResult.bar[ViewContainer] ~= nil then
					table.clear(MoveResult)
				end
				table.insert(MoveResult, value)
			end
		end
		local LookupResult1 = NavigationStructureModule.lookup(false)
		local ViewContainer = if MoveResult[1] then LookupResult1.viewContainers[MoveResult[1]] else nil
		local v5: boolean = not IsSwitchScreen and (#MoveResult == 0 or (if ViewContainer == nil then ViewContainer == nil and LookupResult1.bar[MoveResult[1]] == nil else LookupResult1.bar[ViewContainer] == nil or ViewContainer == nil and LookupResult1.bar[MoveResult[1]] == nil))
		
		if GetResult ~= nil and v5 and p7 then
			local Container1 = StructureResult.containers[StructureResult.initial]
			local list = { StructureResult.initial }
			
			if Container1 then
				local ShownSubtabsOfModuleResult = ShownSubtabsOfModule(Container1, nil, IsSubtabVisible)
				local v6 = false
				
				for _, value1 in ShownSubtabsOfModuleResult do
					v6 = v6 or value1.route == Container1.initial
				end
				list = {
					if v6 or ShownSubtabsOfModuleResult[1] == nil then Container1.initial else ShownSubtabsOfModuleResult[1].route
				}
			end
			MoveResult = table.move(MoveResult, 1, #MoveResult, 2, list)
		end
		local List = {}
		
		for _, Name in MoveResult do
			table.insert(List, { name = Name })
		end
		if GetResult == nil or Kind ~= "enterContextual" then
			table.insert(List, { name = Route, routeParameters = RouteParameters })
			
			return List, false, v5
		else
			return List, true, v5
		end
	end
	
	local function resetToTreeLink(p8)
		-- upvalues: GetResult (copy), linkStackOf (copy), NavigationStateModule2 (copy)
		GetResult.closeAppNonGates()
		local LinkStackOfResult, LinkStackOfResult2 = linkStackOf(p8, true)
		
		return if LinkStackOfResult2 then NavigationStateModule2.resetStack(LinkStackOfResult, "reset") and NavigationStateModule2.navigate(p8.route, p8.routeParameters, "reset") else NavigationStateModule2.resetStack(LinkStackOfResult, "reset")
	end
	
	local function openTreeLink(p8)
		-- upvalues: GetResult (copy), linkStackOf (copy), Registry (copy), NavigationStateModule (copy), NavigationStateModule2 (copy)
		GetResult.closeAppNonGates()
		local LinkStackOfResult, LinkStackOfResult2, LinkStackOfResult3 = linkStackOf(p8, false)
		local Route = p8.route
		
		if LinkStackOfResult3 and Route ~= nil and Registry.get(Route) ~= nil then
			local Config = if LinkStackOfResult2 then { name = Route, routeParameters = p8.routeParameters } else nil
			local ActiveContextResult = NavigationStateModule.activeContext(false)
			
			if Config and ActiveContextResult.entryType == "contextual" and ActiveContextResult.pageStack[1].name == Route then
				return NavigationStateModule2.navigate(Route, p8.routeParameters, "navigate") or NavigationStateModule2.isChainShown({ Config })
			end
			if #LinkStackOfResult > 0 and not NavigationStateModule2.canOpenPages(LinkStackOfResult) then
				return false
			end
			if Config and not NavigationStateModule2.canOpenPages({ Config }) then
				return false
			end
			NavigationStateModule2.dropPageTransients("navigate")
			
			if NavigationStateModule2.isChainShown(if Config then { Config } else LinkStackOfResult) then
				return true
			end
			if Config then
				table.insert(LinkStackOfResult, Config)
			end
			for _, value in LinkStackOfResult do
				if not NavigationStateModule2.navigate(value.name, value.routeParameters, "navigate") and not NavigationStateModule2.isChainShown({ value }) then
					return false
				end
			end
			return true
		elseif not LinkStackOfResult2 then
			return NavigationStateModule2.navigateToStack(LinkStackOfResult, "navigate")
		else
			local ActiveContextResult = NavigationStateModule.activeContext(false)
			
			if ActiveContextResult.entryType == "contextual" and ActiveContextResult.pageStack[1].name == Route or NavigationStateModule2.navigateToStack(LinkStackOfResult, "navigate") then
				return NavigationStateModule2.navigate(Route, p8.routeParameters, "navigate") or NavigationStateModule2.isChainShown({ { name = Route, routeParameters = p8.routeParameters } })
			else
				return false
			end
		end
	end
	
	local Commands = {
		navigate = function(p9, p10, p11)
			-- upvalues: NavigationStateModule2 (copy)
			return NavigationStateModule2.navigate(p9, p10, "navigate", p11)
		end,
		replace = function(p9, p10)
			-- upvalues: NavigationStateModule2 (copy)
			return NavigationStateModule2.replace(p9, p10, "navigate")
		end,
		goBack = function(p9)
			-- upvalues: goBackInSupportRegion (copy), closeAppEntry (copy), Signal4 (copy), GetResult (copy), NavigationStateModule2 (copy)
			if p9 and p9.region == "support" then
				return (goBackInSupportRegion())
			end
			if not closeAppEntry(nil) then
				local Flag = nil
				if Signal4(false) == nil or not GetResult.drawerOpen(false) then
					Flag = false
				else
					GetResult.closeDrawer()
					Flag = true
				end
				if not Flag then
					return NavigationStateModule2.goBack("back")
				end
			end
			return true
		end,
		close = function(p9)
			-- upvalues: supportKeys (copy), LayoutModeModule (copy), NavigationStateModule2 (copy)
			if not p9 or p9.region ~= "support" then
				return NavigationStateModule2.close("back")
			end
			local SupportKeysResult = supportKeys()
			
			if #SupportKeysResult == 0 then
				return false
			else
				LayoutModeModule.setTemporarySupportPaneMode(nil)
				NavigationStateModule2.remove(SupportKeysResult)
				
				return true
			end
		end,
		dismiss = dismissCommand,
		dismissByUser = function(Key)
			-- upvalues: Signal1 (copy), GetResult (copy), NavigationStateModule (copy), NavigationStateModule2 (copy), dismissCommand (copy)
			local SignalResult = Signal1(false)
			local SignalResultEntry = nil
			
			for i = #SignalResult, 1, -1 do
				SignalResultEntry = SignalResult[i]
				
				if SignalResultEntry.entry.key ~= Key then
					continue
				elseif SignalResultEntry.request.isDismissible then
					GetResult.closeByUser(SignalResultEntry.request)
				else
					SignalResultEntry.request.close()
				end
				return true
			end
			for _, transient in NavigationStateModule.activeContext(false).transients do
				if transient.key == Key then
					return NavigationStateModule2.dismiss(Key, "user")
				end
			end
			return dismissCommand(Key)
		end,
		resetTo = NavigationStateModule2.resetTo,
		openDeepLink = function(p9)
			-- upvalues: StartupFlowModule (copy), openTreeLink (copy)
			return if StartupFlowModule then StartupFlowModule.openDeepLink(p9) else openTreeLink(p9)
		end,
		pressTab = function(Name)
			-- upvalues: NavigationStructureModule (copy), NavigationStateModule (copy), retap (copy), NavigationStateModule2 (copy)
			local StructureResult = NavigationStructureModule.structure(false)
			local ActiveContextResult = NavigationStateModule.activeContext(false)
			local IsNameMatch: boolean = ActiveContextResult.entryType == "global" and ActiveContextResult.pageStack[1].name == Name
			for _, value in StructureResult.bar do
				if value.route == Name and value.retap == "none" and IsNameMatch then return end
			end
			local v7: boolean = IsNameMatch and (#ActiveContextResult.pageStack == 1 and #ActiveContextResult.transients == 0)
			local Container = StructureResult.containers[Name]
			
			if Container then
				local SubtabState = ActiveContextResult.subtabStates[ActiveContextResult.pageStack[1].key]
				local Selected = if SubtabState then SubtabState.selected else nil
				
				if v7 and Selected and Selected.name == Container.initial then
					retap(Selected)
					
					return
				end
				if IsNameMatch then
					NavigationStateModule2.navigate(Container.initial, nil, "tab-press")
					
					return
				else
					NavigationStateModule2.navigate(Name, nil, "tab-press")
					
					return
				end
			elseif v7 then
				retap(ActiveContextResult.pageStack[1])
				
				return
			else
				NavigationStateModule2.navigate(Name, nil, "tab-press")
			end
		end,
		pressSubtab = function(Name, Key)
			-- upvalues: NavigationStateModule (copy), ResolveNavigationModule (upval), NavigationStructureModule (copy), ReportShellErrorModule (upval), retap (copy), NavigationStateModule2 (copy)
			local ActiveContextResult = NavigationStateModule.activeContext(false)
			local ResolveNavigationModuleResult = ResolveNavigationModule(NavigationStructureModule.structure(false), NavigationStructureModule.lookup(false), NavigationStructureModule.index, Name)
			local PageStackEntry = nil
			
			if ResolveNavigationModuleResult.kind == "switchView" and ResolveNavigationModuleResult.isPushed then
				local PageStackEntry1 = nil
				for i = #ActiveContextResult.pageStack, 1, -1 do
					PageStackEntry1 = ActiveContextResult.pageStack[i]
					
					if PageStackEntry1.name ~= ResolveNavigationModuleResult.container or ActiveContextResult.subtabStates[PageStackEntry1.key] == nil or Key ~= nil and PageStackEntry1.key ~= Key then
						continue
					end
					PageStackEntry = PageStackEntry1
					break
				end
			elseif ResolveNavigationModuleResult.kind == "switchView" and ActiveContextResult.pageStack[1].name == ResolveNavigationModuleResult.container then
				PageStackEntry = ActiveContextResult.pageStack[1]
			end
			if PageStackEntry == nil or ResolveNavigationModuleResult.kind ~= "switchView" then
				ReportShellErrorModule(`pressSubtab: {Name} is not a subtab of a container entry of the active context`, { source = "AppShell", route = Name })
				
				return
			end
			local SubtabState = ActiveContextResult.subtabStates[PageStackEntry.key]
			local Selected = if SubtabState then SubtabState.selected else nil
			
			if ResolveNavigationModuleResult.isPushed then
				if not Selected or Selected.name ~= Name then
					NavigationStateModule2.switchSubtab(PageStackEntry.key, Name, "tab-press")
					
					return
				end
				if #ActiveContextResult.transients == 0 then
					retap(Selected)
				end
				return
			elseif not Selected or Selected.name ~= Name then
				NavigationStateModule2.navigateWithoutPreload(Name, nil, "tab-press")
				
				return
			else
				if #ActiveContextResult.pageStack == 1 and #ActiveContextResult.transients == 0 then
					retap(Selected)
					
					return
				else
					NavigationStateModule2.navigateWithoutPreload(Name, nil, "tab-press")
				end
			end
		end,
		handleBackButton = function()
			-- upvalues: Callback (ref), v4 (ref), runShellChain (copy), Count (ref)
			if Callback == nil then
				v4 = runShellChain(nil)
				
				return v4
			end
			local Count1 = Count
			
			if Callback() then
				return true
			elseif Count == Count1 then
				v4 = runShellChain(nil)
				
				return v4
			else
				return v4
			end
		end
	}
	local AnalyticsRouteNamesResult = if p1.analyticsRouteNames then p1.analyticsRouteNames(NavigationStateModule) else SignalsModule.createComputed(function(p9)
		-- upvalues: NavigationStateModule (copy)
		local List = {}
		
		for _, value in NavigationStateModule.routeStack(p9) do
			table.insert(List, value.name)
		end
		return List
	end)
	local Computed6 = SignalsModule.createComputed(function(p10)
		-- upvalues: Computed3 (copy)
		return Computed3(p10).activePage.name
	end)
	
	if StartupFlowModule then
		StartupFlowModule.start(function(p10)
			-- upvalues: NavigationStateModule2 (copy)
			return NavigationStateModule2.resetTo(p10)
		end, resetToTreeLink, openTreeLink)
	end
	local SignalMapModule = CreateSignalMapModule({})
	local Signal5, Signal2_4 = SignalsModule.createSignal(false)
	local Effect7 = SignalsModule.createEffect(function(p10)
		-- upvalues: Signal5 (copy), p1 (copy), Computed3 (copy), RuntimeHost (copy), SignalMapModule (copy), Signal2_4 (copy)
		if Signal5(false) then return end
		local Startup = p1.startup
		local ActivePage = Computed3(p10).activePage
		
		if Startup and (ActivePage.name == Startup.startupRoute or ActivePage.name == Startup.landingRoute) then return end
		if Startup and RuntimeHost.identity.signInState(p10) ~= "signedIn" then return end
		if SignalMapModule.get(p10)[ActivePage.key] then
			SignalMapModule.clear()
			RuntimeHost.lifecycle.markInteractive()
			Signal2_4(true)
		end
	end)
	local Flag = false
	local t = {}
	local Computed7 = SignalsModule.createComputed(function(p10)
		-- upvalues: Signal3 (copy), Signal4 (copy), GetResult (copy), Computed2 (copy), Signal (copy), Signal1 (copy), NavigationStateModule (copy)
		local List = {}
		local SignalResult = Signal3(p10)
		
		if SignalResult ~= nil then
			table.insert(List, SignalResult.entry)
		end
		local SignalResult1 = Signal4(p10)
		
		if SignalResult1 ~= nil and GetResult.drawerOpen(p10) then
			table.insert(List, SignalResult1.entry)
		end
		local ComputedResult = Computed2(p10)
		local SignalResult11 = if ComputedResult.mode == "split" then Signal(p10) else nil
		
		if SignalResult11 ~= nil then
			table.insert(List, SignalResult11)
		end
		for _, value in Signal1(p10) do
			table.insert(List, value.entry)
		end
		local ActiveContextResult = NavigationStateModule.activeContext(p10)
		
		if ActiveContextResult.companion ~= nil then
			table.insert(List, ActiveContextResult.companion)
		end
		for _, transient in ActiveContextResult.transients do
			table.insert(List, transient)
		end
		local RouteStackResult = NavigationStateModule.routeStack(p10)
		
		for _, value1 in ComputedResult.onScreen do
			for _, value2 in RouteStackResult do
				if value2.key == value1 then
					table.insert(List, value2)
				end
			end
		end
		return List
	end)
	
	return {
		registry = Registry,
		navigationStructure = NavigationStructureModule,
		analyticsNameOf = AnalyticsNameOf,
		state = NavigationStateModule,
		layoutMode = LayoutModeModule,
		layoutFeatures = {
			splitPane = {
				name = "splitPane",
				isOn = isSplitPaneOn,
				supportPaneMode = supportPaneModeInForce
			}
		},
		splitPaneTelemetry = SplitPaneTelemetryModule,
		supportPaneModeFor = supportPaneModeFor,
		panes = Computed2,
		basePanes = Computed1,
		defaultSupport = Signal,
		hasSupportContent = function(List, p11): boolean
			-- upvalues: NavigationStructureModule (copy), GetRegionModule (upval), Registry (copy), SplitPanePolicy (copy)
			local StructureResult = NavigationStructureModule.structure(p11)
			
			if StructureResult.defaultSupport ~= nil then
				return true
			end
			for _, value in List do
				local Route = StructureResult.routes[value.name]
				
				if Route ~= nil and GetRegionModule(Registry.get(value.name), Route.region, SplitPanePolicy.isSupportSlotEligible, SplitPanePolicy.isSupportPaneAlwaysExpanded) == "support" then
					return true
				end
			end
			return false
		end,
		isInSupportRegion = function(p12, p13): boolean
			-- upvalues: NavigationStructureModule (copy), GetRegionModule (upval), Registry (copy), SplitPanePolicy (copy)
			local Route = NavigationStructureModule.structure(p13).routes[p12]
			
			return Route ~= nil and GetRegionModule(Registry.get(p12), Route.region, SplitPanePolicy.isSupportSlotEligible, SplitPanePolicy.isSupportPaneAlwaysExpanded) == "support"
		end,
		isSplitEligible = function(Entries)
			-- upvalues: ResolvePanesModule (upval), Registry (copy), NavigationStructureModule (copy), SplitPanePolicy (copy)
			return ResolvePanesModule({
				splitAvailable = false,
				hasDefaultSupport = false,
				entries = Entries,
				registry = Registry,
				roles = NavigationStructureModule.structure(false).routes,
				isSupportSlotEligible = SplitPanePolicy.isSupportSlotEligible,
				isSupportPaneAlwaysExpanded = SplitPanePolicy.isSupportPaneAlwaysExpanded
			}).eligible
		end,
		titleKeyOf = function(p12, p13)
			-- upvalues: GetTitleKey (copy)
			return if p12 == nil then nil elseif GetTitleKey then GetTitleKey(p12, p13) else p12.titleKey
		end,
		active = Computed3,
		supportPaneControls = Computed5,
		tethered = TetheredModule,
		appLayer = Signal1,
		appCompanion = Signal3,
		drawer = Signal4,
		requests = GetResult,
		commands = Commands,
		runShellBack = runShellBack,
		setFocusBack = function(Value)
			-- upvalues: Callback (ref)
			Callback = Value
		end,
		navigation = {
			navigate = function(p12, p13)
				-- upvalues: Commands (copy)
				Commands.navigate(p12, p13)
			end,
			navigateRoute = function(p12, p13, p14)
				-- upvalues: Commands (copy)
				Commands.navigate(p12.route, p13, p12.attach(p14))
			end,
			replace = function(p12, p13)
				-- upvalues: Commands (copy)
				Commands.replace(p12, p13)
			end,
			goBack = function()
				-- upvalues: Commands (copy)
				Commands.goBack()
			end,
			dismiss = function(Key)
				-- upvalues: Commands (copy)
				return Commands.dismiss(Key)
			end,
			resetTo = function(p12, p13)
				-- upvalues: Commands (copy)
				Commands.resetTo(p12, p13)
			end,
			currentRoute = Computed6,
			analyticsRouteNames = AnalyticsRouteNamesResult,
			isOnScreen = function(Key)
				-- upvalues: t (copy), SignalsModule (upval), Computed7 (copy)
				local Entry = t[Key]
				
				if Entry then
					return Entry
				else
					local Computed = SignalsModule.createComputed(function(p12): boolean
						-- upvalues: Computed7 (upval), Key (copy)
						for _, value in Computed7(p12) do
							if value.name == Key then
								return true
							end
						end
						return false
					end)
					t[Key] = Computed
					
					return Computed
				end
			end
		},
		bindViewModels = NavigationStateModule2.bindViewModels,
		isEntryOnScreen = function(p12)
			-- upvalues: SignalsModule (upval), Computed7 (copy)
			return SignalsModule.createComputed(function(p13): boolean
				-- upvalues: Computed7 (upval), p12 (copy)
				for _, value in Computed7(p13) do
					if value.key == p12 then
						return true
					end
				end
				return false
			end)
		end,
		isEntryActive = function(Key)
			-- upvalues: SignalsModule (upval), Computed7 (copy), NavigationStateModule (copy), IsEntryActiveModule (upval), Computed3 (copy), Signal1 (copy), GetResult (copy), Signal4 (copy), Signal3 (copy)
			local Computed = SignalsModule.createComputed(function(p13): boolean
				-- upvalues: Computed7 (upval), Key (copy)
				for _, value in Computed7(p13) do
					if value.key == Key then
						return true
					end
				end
				return false
			end)
			local IsContainerEntry = NavigationStateModule.isContainerEntry(Key)
			
			local function isShown(p14): boolean
				-- upvalues: Computed (copy), IsContainerEntry (copy), NavigationStateModule (upval), Key (copy), Computed7 (upval)
				if Computed(p14) then
					return true
				end
				if not IsContainerEntry then
					return false
				end
				local SubtabState = NavigationStateModule.activeContext(p14).subtabStates[Key]
				
				if SubtabState == nil then
					return false
				end
				for _, value in Computed7(p14) do
					if value.key == SubtabState.selected.key then
						return true
					end
				end
				return false
			end
			
			return SignalsModule.createComputed(function(p15)
				-- upvalues: isShown (copy), IsEntryActiveModule (upval), Computed3 (upval), Signal1 (upval), GetResult (upval), Signal4 (upval), Signal3 (upval), Key (copy)
				return isShown(p15) and IsEntryActiveModule({
					active = Computed3(p15),
					appLayer = Signal1(p15),
					openDrawer = if GetResult.drawerOpen(p15) then Signal4(p15) else nil,
					appCompanion = Signal3(p15)
				}, Key)
			end)
		end,
		visibleSubtabs = function(p14)
			-- upvalues: NavigationStructureModule (copy), ShownSubtabsOfModule (upval), IsSubtabVisible (copy)
			local Container = NavigationStructureModule.structure(false).containers[p14]
			
			return if Container then ShownSubtabsOfModule(Container, nil, IsSubtabVisible) else {}
		end,
		reportSettled = function(p14)
			-- upvalues: Signal5 (copy), SignalMapModule (copy)
			if not Signal5(false) then
				SignalMapModule.set(p14, true)
			end
		end,
		isInteractive = Signal5,
		reportReadyToRender = function()
			-- upvalues: Flag (ref), RuntimeHost (copy)
			if not Flag then
				Flag = true
				RuntimeHost.lifecycle.markReadyToRender()
			end
		end,
		destroy = function()
			-- upvalues: Effect7 (copy), StartupFlowModule (copy), Effect5 (copy), Effect6 (copy), Effect (copy), Effect1 (copy), Effect2 (copy), Effect3 (copy), Effect4 (copy), BindShellResult (copy), Signal1 (copy), NavigationStateModule2 (copy), Signal3 (copy), Signal4 (copy), Signal (copy), TetheredModule2 (copy), SplitPaneTelemetryModule (copy), LayoutModeModule (copy), PersistedValueModule (copy), NavigationStructureModule (copy)
			Effect7()
			
			if StartupFlowModule then
				StartupFlowModule.destroy()
			end
			Effect5()
			Effect6()
			Effect()
			Effect1()
			Effect2()
			Effect3()
			Effect4()
			BindShellResult()
			
			for _, value in Signal1(false) do
				NavigationStateModule2.closeApp(value.entry)
			end
			local SignalResult = Signal3(false)
			
			if SignalResult ~= nil then
				NavigationStateModule2.closeApp(SignalResult.entry)
			end
			local SignalResult1 = Signal4(false)
			
			if SignalResult1 ~= nil then
				NavigationStateModule2.closeApp(SignalResult1.entry)
			end
			local SignalResult2 = Signal(false)
			
			if SignalResult2 ~= nil then
				NavigationStateModule2.closeApp(SignalResult2)
			end
			TetheredModule2.destroy()
			SplitPaneTelemetryModule.destroy()
			LayoutModeModule.destroy()
			PersistedValueModule.dispose()
			NavigationStateModule2.destroy()
			NavigationStructureModule.dispose()
		end
	}
end