local Parent = script:FindFirstAncestor("PageRuntime").Parent
local UseContentRegionGeometryModule = require(Parent.AppComposition.View.React.useContentRegionGeometry)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local PageRuntimeErrorsModule = require(Parent.PageRuntime.Generated.PageRuntimeErrors)
local UseInputStoreModule = require(Parent.Adaptivity.View.React.useInputStore)
local CreateChromeClearanceFunction = require(Parent.PageRuntime.createChromeClearance).createChromeClearance
local PageOfModule = require(Parent.PageRuntime.pageOf)
local ResolveCompositionTagsModule = require(Parent.PageRuntime.resolveCompositionTags)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local PageScrollerModule = require(script.Parent.PageScroller)
local PageStatusModule = require(script.Parent.PageStatus)
local SignalsModule = require(Parent.Signals)
local ScrollToTopModule = require(script.Parent.scrollToTop)
local UsePageFunction = require(script.Parent.usePage).usePage
local UseScrollStoreBindingFunction = require(script.Parent.useScrollStoreBinding).useScrollStoreBinding
local CreateLoggerModule = require(Parent.Host.createLogger)
local ConstantSourceResult = require(Parent.PageRuntime.viewModelParent).constantSource(false)
local PageFrame = CreateLoggerModule("PageFrame")
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens

local function resolveSpacingToken(p1, Text: string)
	-- upvalues: PageFrame (copy), PageRuntimeErrorsModule (copy)
	local v1 = p1
	
	for i in string.gmatch(Text, "[^.]+") do
		if type(v1) == "table" then
			v1 = v1[i]
		else
			v1 = nil
		end
	end
	if type(v1) == "number" then
		return v1
	else
		local Message: string = `layout.itemSpacing "{Text}" is not a Foundation spacing token`
		PageFrame.warning(Message)
		PageRuntimeErrorsModule.report("layout", Message, nil)
		
		return 0
	end
end

local function _()
	return require(script.Parent.PageStickyHeader)
end

local _ = function()
	return require(script.Parent.PageListContent)
end

local _ = function()
	return require(script.Parent.PullToRefresh)
end

local function statusContent(p2, UiStatus, p3, HasBodyReplacement)
	-- upvalues: TypedReactModule (copy), PageStatusModule (copy), FoundationModule (copy)
	local BodyReplacement = if HasBodyReplacement then p2.bodyReplacement else nil
	local BodyReplacement1 = BodyReplacement or p2.body
	
	return if BodyReplacement == nil and UiStatus == "Resolved" and p3 and p2.emptySlot then TypedReactModule.createElement(p2.emptySlot, { resource = p2.resource }) elseif BodyReplacement == nil and UiStatus == "Loading" then TypedReactModule.createElement(p2.loadingSlot or PageStatusModule.LoadingSlot, { resource = p2.resource }) elseif BodyReplacement == nil and UiStatus == "Error" then TypedReactModule.createElement(p2.errorSlot or PageStatusModule.ErrorSlot, { resource = p2.resource }) elseif BodyReplacement1 then TypedReactModule.createElement(FoundationModule.View, {
		tag = "col size-full-0 auto-y",
		testId = "PageBody",
		LayoutOrder = 2
	}, {
		Body = TypedReactModule.createElement(BodyReplacement1, { viewModel = p2.viewModel, resource = p2.resource })
	}) else nil
end

local function CenteredStatus(Frame)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local IsOverlay = Frame.overlay == true
	
	return TypedReactModule.createElement("Frame", {
		Size = if IsOverlay then UDim2.fromScale(1, 1) else UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = Frame.LayoutOrder,
		ZIndex = Frame.ZIndex,
		[TypedReactModule.Tag] = if IsOverlay then "data-testid=PageStatusOverlay" else nil
	}, {
		FlexItem = if IsOverlay then nil else TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
		Column = TypedReactModule.createElement(FoundationModule.View, {
			tag = "size-full col",
			testId = "PageStatusColumn",
			AnchorPoint = Frame.geometry.AnchorPoint,
			Position = Frame.geometry.Position,
			padding = Frame.geometry.padding,
			sizeConstraint = Frame.geometry.sizeConstraint
		}, {
			Rest = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				LayoutOrder = 1,
				Size = UDim2.fromScale(1, 0)
			}, {
				FlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
				Status = Frame.status
			})
		})
	})
end

local function spacer(YOffset: number, LayoutOrder)
	-- upvalues: TypedReactModule (copy)
	return if YOffset <= 0 then nil else TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, YOffset),
		LayoutOrder = LayoutOrder
	})
end

local function renderPageFrame(Frame, UseSignalStateResult, ReplacesBody)
	-- upvalues: UsePageFunction (copy), TypedReactModule (copy), SignalsModule (copy), PageOfModule (copy), UseInputStoreModule (copy), ScrollToTopModule (copy), SignalsReactModule (copy), UseScrollStoreBindingFunction (copy), CreateChromeClearanceFunction (copy), UseTokensFunction (copy), ResolveCompositionTagsModule (copy), UseContentRegionGeometryModule (copy), resolveSpacingToken (copy), statusContent (copy), spacer (copy), FoundationModule (copy), ReactRobloxModule (copy), CenteredStatus (copy), PageScrollerModule (copy)
	local Resource = Frame.resource
	local Layout = Resource.layout
	local ViewModel = Frame.viewModel
	local Entry = Frame.entry
	local UsePageResult = UsePageFunction(Resource, Entry.key)
	local IsNotLoading = UsePageResult.uiStatus ~= "Loading"
	TypedReactModule.useEffect(function()
		-- upvalues: IsNotLoading (copy), Entry (copy)
		if IsNotLoading then
			Entry.reportSettled()
		end
	end, { Entry, IsNotLoading })
	TypedReactModule.useEffect(function()
		-- upvalues: UsePageResult (copy), Resource (copy), Entry (copy)
		if UsePageResult.uiStatus == "Resolved" then
			Resource.markPageLoaded(Entry.key)
		end
	end, { Resource, Entry.key, UsePageResult.uiStatus })
	TypedReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), Resource (copy), Entry (copy)
		local Flag = true
		
		return SignalsModule.createEffect(function(p2)
			-- upvalues: Resource (upval), Entry (upval), Flag (ref)
			Resource.pageTimerOf(Entry.key)(p2)
			
			if Flag then
				Flag = false
				
				return
			end
			Resource.markMounted(Entry.key)
			
			if Resource.uiStatus(false) == "Resolved" then
				Resource.markPageLoaded(Entry.key)
			end
		end)
	end, { Resource, Entry.key })
	local PageOfModuleResult = PageOfModule(ViewModel)
	assert(PageOfModuleResult ~= nil, "PageFrame: the viewModel is not a route entry's (render the page in a route entry)")
	local ScrollStore = PageOfModuleResult.scrollStore
	local UseInputStoreModuleResult = UseInputStoreModule()
	local PullToRefresh = PageOfModuleResult.pullToRefresh
	local Registrations = PageOfModuleResult.registrations
	
	local function _(p2)
		-- upvalues: Layout (copy)
		return Layout.pullToRefresh or p2
	end
	
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: ScrollStore (copy), ScrollToTopModule (upval), UseInputStoreModuleResult (copy), Registrations (copy), Layout (copy), PullToRefresh (copy)
		return {
			scrollToTop = function(): boolean
				-- upvalues: ScrollStore (upval), ScrollToTopModule (upval), UseInputStoreModuleResult (upval)
				local ScrollingFrame = ScrollStore.getScrollingFrame(false)
				
				if ScrollingFrame == nil or ScrollingFrame.CanvasPosition.Y == 0 then
					return false
				else
					ScrollToTopModule(ScrollingFrame, UseInputStoreModuleResult)
					
					return true
				end
			end,
			refresh = function(p2)
				-- upvalues: Registrations (upval), Layout (upval), PullToRefresh (upval)
				local HasRefresh = Registrations.getRefresh(false) ~= nil
				
				if Layout.pullToRefresh or HasRefresh then
					PullToRefresh.dispatch(p2.cause)
				end
			end
		}
	end, {
		ScrollStore,
		UseInputStoreModuleResult,
		PullToRefresh,
		Registrations,
		Layout
	})
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Registrations.getSticky)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(Registrations.getRefresh)
	local Handler = if UseSignalStateResult2 then UseSignalStateResult2.handler else nil
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(Registrations.getTopInset)
	TypedReactModule.useEffect(function()
		-- upvalues: ScrollStore (copy), Layout (copy)
		ScrollStore.setEndReachedThreshold(Layout.endReachedThreshold)
	end, { ScrollStore, Layout })
	TypedReactModule.useEffect(function()
		-- upvalues: Frame (copy), ScrollStore (copy), ViewModel (copy)
		return Frame.fieldReaders.connectEndReached(ScrollStore, ViewModel)
	end, { ScrollStore, ViewModel, Frame.fieldReaders })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: ScrollStore (copy), PageOfModuleResult (copy), Frame (copy)
		return {
			getCanvasPosition = ScrollStore.getCanvasPosition,
			getViewportHeight = ScrollStore.getViewportHeight,
			getContentHeight = ScrollStore.getContentHeight,
			getLoadStatus = function(p2)
				-- upvalues: PageOfModuleResult (upval), Frame (upval)
				local ReplacesBodyFunction = PageOfModuleResult.replacesBody
				
				return if ReplacesBodyFunction == nil or not ReplacesBodyFunction(p2) then Frame.resource.uiStatus(p2) else "Resolved"
			end,
			getReplacesBody = function(p2)
				-- upvalues: PageOfModuleResult (upval)
				local ReplacesBodyFunction = PageOfModuleResult.replacesBody
				
				return ReplacesBodyFunction ~= nil and ReplacesBodyFunction(p2)
			end
		}
	end, { ScrollStore, Frame.resource, PageOfModuleResult })
	TypedReactModule.useEffect(function()
		-- upvalues: Entry (copy), UseMemoResult1 (copy)
		return Entry.setScrollSource(UseMemoResult1)
	end, { Entry, UseMemoResult1 })
	TypedReactModule.useEffect(function()
		-- upvalues: Entry (copy), UseMemoResult (copy)
		return Entry.setRetapTarget(UseMemoResult)
	end, { Entry, UseMemoResult })
	TypedReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), ScrollStore (copy), Registrations (copy)
		local ScrollingFrame = nil
		local Start = nil
		local CanvasPosition = 0
		local v2 = nil
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: ScrollStore (upval), Registrations (upval), CanvasPosition (ref), ScrollingFrame (ref), Start (ref), v2 (ref)
			local ScrollingFrame1 = ScrollStore.getScrollingFrame(p2)
			local ScrollTracker = Registrations.getScrollTracker(p2)
			local Start1 = if ScrollTracker then ScrollTracker.start else nil
			local CanvasPosition1 = if ScrollingFrame1 == nil or Start1 == nil then CanvasPosition else ScrollStore.getCanvasPosition(p2)
			
			if ScrollingFrame1 ~= ScrollingFrame or Start1 ~= Start then
				if v2 then
					v2.cleanup()
				end
				ScrollingFrame = ScrollingFrame1
				Start = Start1
				CanvasPosition = CanvasPosition1
				v2 = if ScrollingFrame1 and Start1 then Start1(ScrollingFrame1) else nil
				
				return
			elseif CanvasPosition1 ~= CanvasPosition then
				CanvasPosition = CanvasPosition1
				
				if v2 then
					v2.onScrollTick()
				end
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), v2 (ref)
			Effect()
			
			if v2 then
				v2.cleanup()
			end
		end
	end, { ScrollStore, Registrations })
	local Sheet = Entry.sheet
	UseScrollStoreBindingFunction(ScrollStore, if Entry.sheet then Entry.scrollingFrame else nil)
	local ChromeLayout = Entry.chromeLayout
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: CreateChromeClearanceFunction (upval), ChromeLayout (copy)
		return CreateChromeClearanceFunction(ChromeLayout)
	end, { ChromeLayout })
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(UseMemoResult2.getHeight)
	local UseSignalBindingResult1 = SignalsReactModule.useSignalBinding(UseMemoResult2.getTravel)
	local UseSignalBindingResult2 = SignalsReactModule.useSignalBinding(UseMemoResult2.getDisplacement)
	local UseSignalBindingResult3 = if SignalsReactModule.useSignalState(UseMemoResult2.getIsLive) then UseSignalBindingResult2 else nil
	local UseMemoResult3 = TypedReactModule.useMemo(function()
		-- upvalues: UseSignalBindingResult3 (copy), TypedReactModule (upval), UseSignalBindingResult (copy)
		return if UseSignalBindingResult3 == nil then table.freeze({
			top = UseSignalBindingResult:map(function(Offset): UDim
				return UDim.new(0, Offset)
			end)
		}) else table.freeze({
			top = TypedReactModule.joinBindings({ UseSignalBindingResult, UseSignalBindingResult3 }):map(function(Entry): UDim
				return UDim.new(0, Entry[1] - Entry[2])
			end)
		})
	end, { UseSignalBindingResult, UseSignalBindingResult3 })
	local ContentBleedTop = Entry.contentBleedTop
	local HasStickyHeader: boolean = Layout.sticky and Frame.stickyHeader ~= nil or UseSignalStateResult1 ~= nil
	local UseMemoResult4 = TypedReactModule.useMemo(function()
		-- upvalues: ContentBleedTop (copy), Sheet (copy), HasStickyHeader (copy), UseMemoResult3 (copy)
		return if ContentBleedTop <= 0 or Sheet or HasStickyHeader then nil else UseMemoResult3.top:map(function(p2)
			return p2.Offset
		end)
	end, { ContentBleedTop, Sheet, HasStickyHeader, UseMemoResult3 })
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(UseMemoResult2.getBottomInset)
	local UseTokensResult = UseTokensFunction()
	local Standard = UseTokensResult.Stroke.Standard
	local UseMemoResult5 = TypedReactModule.useMemo(function()
		-- upvalues: Layout (copy), Standard (copy)
		return {
			top = Layout.padding.top * Standard,
			bottom = Layout.padding.bottom * Standard,
			stickyTop = Layout.padding.stickyTop * Standard
		}
	end, { Layout.padding, Standard })
	local NewBottom = UseMemoResult5.bottom + UseSignalStateResult4
	TypedReactModule.useEffect(function()
		-- upvalues: ScrollStore (copy), UseMemoResult2 (copy)
		ScrollStore.scrollToSelection.setBottomInset(function()
			-- upvalues: UseMemoResult2 (upval)
			return UseMemoResult2.getBottomInset(false)
		end)
		
		return function()
			-- upvalues: ScrollStore (upval)
			ScrollStore.scrollToSelection.setBottomInset(nil)
		end
	end, { ScrollStore, UseMemoResult2 })
	local ResolveCompositionTagsModuleResult = ResolveCompositionTagsModule(Layout.composition)
	local UseContentRegionGeometryModuleResult = UseContentRegionGeometryModule(if Sheet then "none" else Layout.composition)
	local StickyHeader = Frame.stickyHeader
	local Body = Frame.body
	local UiStatus = UsePageResult.uiStatus
	local EmptySlot = Frame.emptySlot
	local UseSignalStateResult5 = SignalsReactModule.useSignalState(Entry.presentation)
	local UseSignalBindingResult4 = SignalsReactModule.useSignalBinding(PageOfModuleResult.canvasMargin)
	local UseSignalStateResult6 = SignalsReactModule.useSignalState((TypedReactModule.useMemo(function()
		-- upvalues: PageOfModuleResult (copy)
		return function(p2): boolean
			-- upvalues: PageOfModuleResult (upval)
			return PageOfModuleResult.canvasMargin(p2) > 0
		end
	end, { PageOfModuleResult })))
	local IsNotNone = Layout.composition ~= "none" or UseSignalStateResult6
	local UseMemoResult6 = TypedReactModule.useMemo(function()
		-- upvalues: Sheet (copy), IsNotNone (copy), UseContentRegionGeometryModuleResult (copy), UseSignalBindingResult4 (copy)
		if Sheet or not IsNotNone then
			return UseContentRegionGeometryModuleResult
		else
			local MapResult = UseSignalBindingResult4:map(function(Offset): UDim
				return UDim.new(0, Offset)
			end)
			
			return {
				AnchorPoint = UseContentRegionGeometryModuleResult.AnchorPoint,
				Position = UseContentRegionGeometryModuleResult.Position,
				padding = { left = MapResult, right = MapResult },
				sizeConstraint = UseContentRegionGeometryModuleResult.sizeConstraint
			}
		end
	end, {
		UseContentRegionGeometryModuleResult,
		UseSignalBindingResult4,
		Sheet,
		IsNotNone
	})
	local IsNotDialog: boolean = SignalsReactModule.useSignalState((TypedReactModule.useMemo(function()
		-- upvalues: Frame (copy), ViewModel (copy), Layout (copy)
		return Frame.fieldReaders.content(ViewModel, Layout)
	end, { ViewModel, Layout, Frame.fieldReaders }))) == "list" and UseSignalStateResult5 ~= "dialog"
	local HasBodyReplacement: boolean = ReplacesBody and Frame.bodyReplacement ~= nil
	local NoHasBodyReplacement: boolean = UiStatus == "Resolved" and (UseSignalStateResult and (EmptySlot ~= nil and not HasBodyReplacement))
	local NoSheet: boolean = IsNotDialog and (not Sheet or UseSignalStateResult5 == "companion")
	local ScrollingFrame = if IsNotDialog and not NoSheet then Entry.scrollingFrame else nil
	TypedReactModule.useEffect(function()
		-- upvalues: UseMemoResult4 (copy), IsNotDialog (copy), ScrollStore (copy)
		if UseMemoResult4 == nil or IsNotDialog then
			return nil
		else
			ScrollStore.scrollToSelection.setTopInset(function()
				-- upvalues: UseMemoResult4 (copy)
				return UseMemoResult4:getValue()
			end)
			
			return function()
				-- upvalues: ScrollStore (upval)
				ScrollStore.scrollToSelection.setTopInset(nil)
			end
		end
	end, { ScrollStore, UseMemoResult4, IsNotDialog })
	TypedReactModule.useEffect(function()
		-- upvalues: IsNotDialog (copy), NoHasBodyReplacement (copy), ScrollStore (copy)
		if not IsNotDialog or NoHasBodyReplacement then
			ScrollStore.setIsContentSettled(true)
		end
	end, { ScrollStore, IsNotDialog, NoHasBodyReplacement })
	local ResolveSpacingTokenResult = if IsNotDialog and Layout.itemSpacing then resolveSpacingToken(UseTokensResult, Layout.itemSpacing) else nil
	local UseMemoResult7 = TypedReactModule.useMemo(function()
		-- upvalues: IsNotDialog (copy), Frame (copy), ViewModel (copy)
		return if IsNotDialog then Frame.fieldReaders.listItems(ViewModel) else nil
	end, { ViewModel, IsNotDialog, Frame.fieldReaders })
	local UseMemoResult8 = TypedReactModule.useMemo(function()
		-- upvalues: IsNotDialog (copy), Frame (copy), ViewModel (copy)
		return if IsNotDialog then Frame.fieldReaders.listMounts(ViewModel) else nil
	end, { ViewModel, IsNotDialog, Frame.fieldReaders })
	local UseMemoResult9 = TypedReactModule.useMemo(function()
		-- upvalues: IsNotDialog (copy), Frame (copy), ViewModel (copy)
		return if IsNotDialog then Frame.fieldReaders.listOverscan(ViewModel) else nil
	end, { ViewModel, IsNotDialog, Frame.fieldReaders })
	local UseMemoResult10 = TypedReactModule.useMemo(function()
		-- upvalues: statusContent (upval), Frame (copy), UiStatus (copy), UseSignalStateResult (copy), HasBodyReplacement (copy)
		return statusContent(Frame, UiStatus, UseSignalStateResult, HasBodyReplacement)
	end, {
		UiStatus, UseSignalStateResult, HasBodyReplacement, Body,
		Frame.bodyReplacement, ViewModel, Resource, Frame.loadingSlot, Frame.errorSlot,
		EmptySlot
	})
	local UseSignalStateResult7 = SignalsReactModule.useSignalState(Resource.isLoadingMore)
	local IsNotResolved: boolean = not IsNotDialog and not Sheet and (UseSignalStateResult5 ~= "spotlightContained" and (not NoHasBodyReplacement and (not HasBodyReplacement and UiStatus ~= "Resolved")))
	local UseMemoResult11 = if IsNotResolved then nil else UseMemoResult10
	local UseMemoResult12 = TypedReactModule.useMemo(function()
		-- upvalues: UiStatus (copy), HasBodyReplacement (copy), spacer (upval), UseSignalStateResult3 (copy), UseMemoResult11 (copy), TypedReactModule (upval), FoundationModule (upval), UseSignalStateResult7 (copy), ScrollStore (copy)
		return {
			TopInset = if UiStatus == "Resolved" and not HasBodyReplacement then spacer(UseSignalStateResult3, 1) else nil,
			Status = UseMemoResult11,
			LoadingMore = if UiStatus == "Resolved" then TypedReactModule.createElement(FoundationModule.View, {
				tag = "size-full-0 auto-y col align-x-center",
				LayoutOrder = 3,
				testId = if UseSignalStateResult7 then "PageLoadingMore" else nil,
				ref = ScrollStore.setTrailingSpinner,
				onAbsoluteSizeChanged = ScrollStore.setTrailingSpinner
			}, {
				Loading = if UseSignalStateResult7 then TypedReactModule.createElement(FoundationModule.Loading, {}) else nil
			}) else nil
		}
	end, {
		UiStatus, UseMemoResult11, UseSignalStateResult3, UseSignalStateResult7,
		ScrollStore, HasBodyReplacement
	})
	local NoSheet1: boolean = UiStatus == "Loading" and (IsNotDialog and not Sheet)
	local NoSheet2: boolean = NoHasBodyReplacement and not Sheet
	local GetLoadingHostFunction = Entry.getLoadingHost
	local NoHasBodyReplacement1: boolean = GetLoadingHostFunction ~= nil and (not Sheet and not HasBodyReplacement)
	local UseSignalStateResult8 = SignalsReactModule.useSignalState(PageOfModuleResult.showLoading)
	local UseSignalStateResult9 = SignalsReactModule.useSignalState(PageOfModuleResult.hasWaitedForLoading)
	local LoadingHost = if NoHasBodyReplacement1 and UseSignalStateResult8 and GetLoadingHostFunction then GetLoadingHostFunction() else nil
	local Portal = if LoadingHost then ReactRobloxModule.createPortal(TypedReactModule.createElement(CenteredStatus, {
		LayoutOrder = 3,
		ZIndex = 1,
		geometry = UseMemoResult6,
		status = UseMemoResult10
	}), LoadingHost) else nil
	local NoNoHasBodyReplacement1: boolean = not NoHasBodyReplacement1 or UseSignalStateResult9 and LoadingHost == nil
	local SizeFull0AutoY: string = if Sheet and not NoSheet then "size-full-0 auto-y" else "size-full"
	local HasHandler = Handler ~= nil
	
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, {
		LoadingIndicator = Portal,
		ChromeInset = TypedReactModule.createElement(FoundationModule.View, {
			testId = Frame.testId,
			tag = `col {SizeFull0AutoY}`,
			padding = UseMemoResult3
		}, {
			Root = TypedReactModule.createElement(FoundationModule.View, {
				tag = if ResolveCompositionTagsModuleResult.root then `col {SizeFull0AutoY} {ResolveCompositionTagsModuleResult.root}` else `col {SizeFull0AutoY}`
			}, {
				Sticky = if Layout.sticky and StickyHeader then TypedReactModule.createElement(require(script.Parent.PageStickyHeader), {
					chromeTravel = UseSignalBindingResult1,
					backgroundStyle = Frame.stickyBackgroundStyle,
					geometry = UseMemoResult6,
					topPadding = UseMemoResult5.stickyTop,
					header = StickyHeader,
					viewModel = ViewModel,
					resource = Resource
				}) elseif UseSignalStateResult1 then TypedReactModule.createElement(require(script.Parent.PageStickyHeader), {
					topPadding = 0,
					chromeTravel = UseSignalBindingResult1,
					backgroundStyle = UseSignalStateResult1.backgroundStyle or Frame.stickyBackgroundStyle,
					geometry = UseMemoResult6,
					content = TypedReactModule.createElement(UseSignalStateResult1.component.react(), { viewModel = UseSignalStateResult1.viewModel }),
					viewModel = ViewModel,
					resource = Resource
				}) else nil,
				PullToRefresh = if Layout.pullToRefresh or HasHandler then TypedReactModule.createElement(require(script.Parent.PullToRefresh).PullToRefresh, {
					layoutOrder = 2,
					scrollStore = ScrollStore,
					pullToRefresh = PullToRefresh
				}) else nil,
				Main = if NoSheet1 then if NoHasBodyReplacement1 then nil else TypedReactModule.createElement(CenteredStatus, {
					LayoutOrder = 3,
					ZIndex = 1,
					geometry = UseMemoResult6,
					status = UseMemoResult10
				}) elseif NoSheet2 then TypedReactModule.createElement(CenteredStatus, {
					LayoutOrder = 3,
					ZIndex = 1,
					geometry = UseMemoResult6,
					status = UseMemoResult10
				}) elseif Sheet and not IsNotDialog then TypedReactModule.createElement(FoundationModule.View, {
					testId = "PageCanvas",
					LayoutOrder = 3,
					ZIndex = 1,
					tag = `col size-full-0 auto-y {ResolveCompositionTagsModuleResult.body or ""}`,
					AnchorPoint = UseMemoResult6.AnchorPoint,
					Position = UseMemoResult6.Position,
					padding = UseMemoResult6.padding,
					sizeConstraint = UseMemoResult6.sizeConstraint
				}, {
					TopSpacer = spacer(if HasBodyReplacement then 0 else UseMemoResult5.top, 1),
					Content = TypedReactModule.createElement(FoundationModule.View, { tag = "col size-full-0 auto-y", LayoutOrder = 2 }, UseMemoResult12),
					BottomSpacer = spacer(if HasBodyReplacement then 0 else UseMemoResult5.bottom, 3)
				}) elseif IsNotDialog and (not NoSheet and ScrollingFrame == nil) then nil elseif IsNotDialog then TypedReactModule.createElement(if ScrollingFrame then require(script.Parent.PageListContent).AttachedPageListContent else require(script.Parent.PageListContent).PageListContent, {
					layoutOrder = 3,
					zIndex = 1,
					loading = UiStatus == "Loading",
					hostScrollingFrame = ScrollingFrame,
					contentInset = if ScrollingFrame then Entry.contentInset else nil,
					contentWidth = if ScrollingFrame then PageOfModuleResult.contentWidth else nil,
					scrollStore = ScrollStore,
					resource = Resource,
					viewModel = ViewModel,
					row = Frame.row,
					listItems = assert(UseMemoResult7, "PageFrame: a List page's rows"),
					mounts = UseMemoResult8,
					entryKey = Entry.key,
					listOverscan = assert(UseMemoResult9, "PageFrame: a List page's overscan"),
					resolved = UiStatus == "Resolved",
					status = if UiStatus == "Resolved" and not NoHasBodyReplacement then nil else UseMemoResult10,
					topPadding = UseMemoResult5.top,
					bottomPadding = NewBottom,
					itemSpacing = ResolveSpacingTokenResult,
					topInset = UseSignalStateResult3,
					chromeHeight = UseSignalBindingResult,
					chromeDisplacement = UseSignalBindingResult3,
					clipsUnderChrome = UseMemoResult4 ~= nil,
					geometry = UseMemoResult6,
					tag = ResolveCompositionTagsModuleResult.body
				}) else TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 3,
					ZIndex = 1,
					Size = UDim2.fromScale(1, 0)
				}, {
					FlexItem = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
					Scroller = TypedReactModule.createElement(PageScrollerModule, {
						fillsParent = true,
						zIndex = 1,
						scrollStore = ScrollStore,
						topPadding = if HasBodyReplacement then 0 else UseMemoResult5.top,
						bottomPadding = if HasBodyReplacement then 0 else NewBottom,
						chromeDisplacement = UseSignalBindingResult3,
						clipExtension = UseMemoResult4,
						geometry = UseMemoResult6,
						tag = ResolveCompositionTagsModuleResult.body,
						scrollBarThickness = if UseSignalStateResult5 == "spotlightContained" then 0 else nil
					}, UseMemoResult12),
					StatusOverlay = if IsNotResolved and (UiStatus ~= "Loading" or NoNoHasBodyReplacement1) then TypedReactModule.createElement(CenteredStatus, {
						LayoutOrder = 2,
						ZIndex = 2,
						overlay = true,
						geometry = UseMemoResult6,
						status = UseMemoResult10
					}) else nil
				})
			})
		})
	})
end

local function PageFrameOfPage(p2)
	-- upvalues: renderPageFrame (copy)
	return renderPageFrame(p2, false, false)
end

local function PageFrameOfEmptyAwarePage(p2)
	-- upvalues: SignalsReactModule (copy), renderPageFrame (copy)
	return renderPageFrame(p2.frame, SignalsReactModule.useSignalState(p2.isEmpty), p2.replacesBody)
end

local function PageFrameOfReplacingPage(p2)
	-- upvalues: PageOfModule (copy), SignalsReactModule (copy), ConstantSourceResult (copy), TypedReactModule (copy), PageFrameOfEmptyAwarePage (copy), renderPageFrame (copy)
	local PageOfModuleResult = PageOfModule(p2.frame.viewModel)
	assert(PageOfModuleResult ~= nil, "PageFrame: the viewModel is not a route entry's (render the page in a route entry)")
	local UseSignalStateResult = SignalsReactModule.useSignalState(PageOfModuleResult.replacesBody or ConstantSourceResult)
	local IsEmpty = p2.frame.isEmpty
	
	return if IsEmpty then TypedReactModule.createElement(PageFrameOfEmptyAwarePage, {
		frame = p2.frame,
		isEmpty = IsEmpty,
		replacesBody = UseSignalStateResult
	}) else renderPageFrame(p2.frame, false, UseSignalStateResult)
end

return (TypedReactModule.memo(function(Frame: Frame)
	-- upvalues: TypedReactModule (copy), PageFrameOfReplacingPage (copy), PageFrameOfEmptyAwarePage (copy), PageFrameOfPage (copy)
	local IsEmpty = Frame.isEmpty
	
	return if Frame.bodyReplacement then TypedReactModule.createElement(PageFrameOfReplacingPage, { frame = Frame }) elseif IsEmpty then TypedReactModule.createElement(PageFrameOfEmptyAwarePage, { replacesBody = false, frame = Frame, isEmpty = IsEmpty }) else TypedReactModule.createElement(PageFrameOfPage, Frame)
end))