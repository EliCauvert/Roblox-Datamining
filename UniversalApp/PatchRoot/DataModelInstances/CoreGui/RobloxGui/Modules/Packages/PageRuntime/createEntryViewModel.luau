local Parent = script:FindFirstAncestor("PageRuntime").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local ViewModelParentModule = require(script.Parent.viewModelParent)
local ResolveCanvasWidthsModule = require(Parent.AppComposition.resolveCanvasWidths)
local PageRuntimeErrorsModule = require(script.Parent.Generated.PageRuntimeErrors)
local PageRuntimeFlagsModule = require(script.Parent.PageRuntimeFlags)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")
local config = { navigate = true, ["tab-press"] = true }

local function canvasWidths(Composition, ShellContext)
	-- upvalues: Parent (copy), SignalsModule (copy), ResolveCanvasWidthsModule (copy)
	local WidthFunction = ShellContext.width
	local v1 = if Composition == "none" then nil else require(Parent.AppComposition.getCompositionLayout)()
	local MarginFunction = ShellContext.margin
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: WidthFunction (copy), Composition (copy), v1 (copy), ResolveCanvasWidthsModule (upval)
		local WidthResult = if WidthFunction then WidthFunction(p1) else 0
		
		return if Composition == "none" then WidthResult elseif v1 == nil then WidthResult else ResolveCanvasWidthsModule.canvas(v1, Composition, WidthResult, p1)
	end)
	local Computed1 = SignalsModule.createComputed(function(p1)
		-- upvalues: MarginFunction (copy), v1 (copy)
		return if MarginFunction then MarginFunction(p1) elseif v1 then v1.getLayout(p1).margin else 0
	end)
	local Computed2 = SignalsModule.createComputed(function(p1)
		-- upvalues: ResolveCanvasWidthsModule (upval), Computed (copy), Computed1 (copy), MarginFunction (copy)
		return ResolveCanvasWidthsModule.content(Computed(p1), Computed1(p1), MarginFunction ~= nil)
	end)
	
	return Computed, Computed2, SignalsModule.createComputed(function(p1)
		-- upvalues: Computed (copy), Computed2 (copy)
		return Computed(p1) - Computed2(p1)
	end), Computed1
end

return function(p1)
	-- upvalues: Parent (copy), canvasWidths (copy), SignalsModule (copy), GetRuntimeHostFunction (copy), PageRuntime (copy), PageRuntimeErrorsModule (copy), ViewModelParentModule (copy), PageRuntimeFlagsModule (copy), config (copy)
	local Entry = p1.entry
	local ShellContext = p1.shellContext
	local Resource = p1.resource
	local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
	local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
	local CanvasWidthsResult, CanvasWidthsResult2, CanvasWidthsResult3, CanvasWidthsResult4 = canvasWidths(Resource.layout.composition, ShellContext)
	local FieldReaders = p1.fieldReaders
	local ScrollStore = require(script.Parent.PageScrollStore)({
		isContentSettled = FieldReaders.declaredContent(Resource.layout)(false) ~= "list",
		loadMore = { isLoading = Resource.isLoadingMore, data = Resource.data }
	})
	local v1 = require(script.Parent.createPageRegistrations)()
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local DelayResult = nil
	local Clock = GetRuntimeHostFunction().clock
	local FocusFrames = ShellContext.focusFrames
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Resource (copy), DelayResult (ref), Signal (copy), Clock (copy), Signal2 (copy)
		local IsLoading = Resource.uiStatus(p2) == "Loading"
		
		if IsLoading and DelayResult == nil and not Signal(false) then
			DelayResult = Clock.delay(0.5, function()
				-- upvalues: DelayResult (upval), Signal2 (upval)
				DelayResult = nil
				Signal2(true)
			end)
			
			return
		end
		if not IsLoading and DelayResult ~= nil then
			DelayResult()
			DelayResult = nil
		end
	end)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Signal (copy), FocusFrames (copy), Entry (copy), Resource (copy)
		return if Signal(p2) then if FocusFrames == nil then Resource.uiStatus(p2) == "Loading" else not FocusFrames.shown(Entry.key, p2) else false
	end)
	local PullToRefresh = require(script.Parent.createPullToRefresh)({
		clock = GetRuntimeHostFunction().clock,
		refresh = function(Cause)
			-- upvalues: v1 (copy), Resource (copy)
			local Refresh = v1.getRefresh(false)
			
			return if Refresh then Refresh.handler(Cause) else Resource.refresh({ cause = Cause })
		end,
		reportError = function(p2)
			-- upvalues: PageRuntime (upval), PageRuntimeErrorsModule (upval)
			PageRuntime.warning(`pullToRefresh: {p2}`)
			PageRuntimeErrorsModule.report("pullToRefresh", p2, { source = "PageRuntime.pullToRefresh" })
		end
	})
	local AutoRefresh = Resource.autoRefresh
	
	if AutoRefresh ~= nil and AutoRefresh.intervalSec > 0 then
		Entry.scope.onDispose(require(script.Parent.createAutoRefresh)({
			clock = Clock,
			intervalSec = AutoRefresh.intervalSec,
			input = AutoRefresh.input,
			isActive = ShellContext.isEntryActive or function(): boolean
				return true
			end,
			track = function(p2)
				-- upvalues: Resource (copy)
				Resource.data(p2)
				Resource.uiStatus(p2)
			end,
			updatedAt = Resource.updatedAt,
			isInFlight = Resource.isInFlight,
			refresh = function(Cause, Input)
				-- upvalues: Resource (copy)
				return Resource.refresh({ cause = Cause, input = Input })
			end
		}).dispose)
	end
	local Page = {
		replacesBody = nil,
		scrollStore = ScrollStore,
		pullToRefresh = PullToRefresh,
		registrations = {
			getSticky = v1.getSticky,
			getRefresh = v1.getRefresh,
			getTopInset = v1.getTopInset,
			getScrollTracker = v1.getScrollTracker,
			registerSticky = v1.registerSticky,
			registerRefresh = v1.registerRefresh,
			registerTopInset = v1.registerTopInset,
			registerScrollTracker = v1.registerScrollTracker,
			registerEndReached = ScrollStore.registerEndReached
		},
		layoutStore = CreateScopedCollectionLayoutStoreModule(GetMainCollectionLayoutStoreModule(), CanvasWidthsResult),
		contentWidth = CanvasWidthsResult2,
		canvasPadding = CanvasWidthsResult3,
		canvasMargin = CanvasWidthsResult4,
		contentHeight = ShellContext.height or ViewModelParentModule.constantSource(0),
		showLoading = Computed,
		hasWaitedForLoading = Signal
	}
	local v2, v3, v4 = require(script.Parent.createPageViewModel)({
		resource = Resource,
		create = p1.create,
		routeParameters = ShellContext.routeParameters(false),
		entryKey = Entry.key,
		entry = Entry,
		tethered = ShellContext.tethered,
		focusFrames = ShellContext.focusFrames,
		companion = ShellContext.companion,
		setBackHandler = ShellContext.setBackHandler,
		setDismissHandler = ShellContext.setDismissHandler,
		presentation = ShellContext.presentation,
		header = ShellContext.header,
		attached = ShellContext.attached,
		page = Page,
		defaultFocusRef = ShellContext.defaultFocusRef,
		navPlacement = ShellContext.navPlacement,
		chromeLayout = ShellContext.chromeLayout,
		paneBounds = ShellContext.paneBounds,
		isEntryActive = ShellContext.isEntryActive
	})
	local ReplacesBodyFunction = FieldReaders.replacesBody
	
	if ReplacesBodyFunction then
		Page.replacesBody = ReplacesBodyFunction(v2, Resource.layout)
	end
	local ReplacesBodyFunction1 = Page.replacesBody
	local HoldRevealFunction = ShellContext.holdReveal
	local WaitsForDataFunction = ShellContext.waitsForData
	
	if HoldRevealFunction then
		local ContentResult = FieldReaders.content(v2, Resource.layout)
		Entry.scope.onDispose(HoldRevealFunction(function(p2)
			-- upvalues: WaitsForDataFunction (copy), ReplacesBodyFunction1 (copy), Resource (copy), Signal (copy), ContentResult (copy), ScrollStore (copy)
			if WaitsForDataFunction == nil or not WaitsForDataFunction(p2) or ReplacesBodyFunction1 ~= nil and ReplacesBodyFunction1(p2) or (Resource.uiStatus(p2) ~= "Loading" or Signal(p2)) then
				return ContentResult(p2) ~= "list" or ScrollStore.getIsContentSettled(p2)
			else
				return false
			end
		end))
	end
	if PageRuntimeFlagsModule.FFlagDebugDumpViewModelTree then
		local IsEntryActiveFunction = ShellContext.isEntryActive
		Entry.scope.onDispose(require(script.Parent.printViewModelTreeWhenSettled)(function(p2)
			-- upvalues: IsEntryActiveFunction (copy), Resource (copy), FocusFrames (copy), Entry (copy)
			return if IsEntryActiveFunction == nil then Resource.uiStatus(p2) ~= "Loading" and (FocusFrames == nil or FocusFrames.shown(Entry.key, p2)) else IsEntryActiveFunction(p2) and (Resource.uiStatus(p2) ~= "Loading" and (FocusFrames == nil or FocusFrames.shown(Entry.key, p2)))
		end))
	end
	local Effect1 = SignalsModule.createEffect(function(p2)
		-- upvalues: v4 (copy), ShellContext (copy)
		v4(ShellContext.routeParameters(p2))
	end)
	Entry.scope.onDispose(function()
		-- upvalues: Effect1 (copy), Effect (copy), DelayResult (ref), v3 (copy), ScrollStore (copy), PullToRefresh (copy), Parent (upval), Entry (copy)
		Effect1()
		Effect()
		
		if DelayResult ~= nil then
			DelayResult()
			DelayResult = nil
		end
		v3()
		ScrollStore.destroy()
		PullToRefresh.dispose()
		require(Parent.Impressions.getSeenLedgers).releaseSeenLedger(Entry.key)
	end)
	local OnReenteredFunction = ShellContext.onReentered
	
	if OnReenteredFunction then
		Entry.scope.onDispose(OnReenteredFunction(function(At)
			-- upvalues: Resource (copy), Entry (copy)
			Resource.preload({
				source = "navigate",
				key = Entry.key,
				at = At,
				scope = Entry.scope
			})
		end))
	end
	local OpenedAt = if config[Entry.openCause] then Entry.openedAt else nil
	
	local function open()
		-- upvalues: Entry (copy), Resource (copy), OpenedAt (copy)
		if not Entry.scope.isDisposed() then
			Resource.openEntry(Entry.key, Entry.scope, OpenedAt)
		end
	end
	
	local WhenOpenedFunction: (any) -> () = ShellContext.whenOpened
	
	if WhenOpenedFunction then
		WhenOpenedFunction(open)
	else
		task.defer(open)
	end
	return v2
end