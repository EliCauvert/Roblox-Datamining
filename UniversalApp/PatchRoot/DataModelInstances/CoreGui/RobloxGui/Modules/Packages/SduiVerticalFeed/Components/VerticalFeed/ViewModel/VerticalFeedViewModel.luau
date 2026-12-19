local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local BuildFeedItemsModule = require(Parent.SduiVerticalFeed.buildFeedItems)
local FeedLayoutModule = require(Parent.SduiVerticalFeed.feedLayout)
local ViewModelParentModule = require(Parent.PageRuntime.viewModelParent)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local PageScrollModule = require(Parent.PageRuntime.pageScroll)
local SignalsModule = require(Parent.Signals)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local CreateFeedRowsModule = require(Components.Parent.createFeedRows)
local CreateFeedWorkModule = require(Components.Parent.createFeedWork)
local CreateFeedScrollChildrenModule = require(Components.Parent.createFeedScrollChildren)
local FeedRealContentEndModule = require(Components.Parent.feedRealContentEnd)
local RegisterFeedWithPageModule = require(Components.Parent.registerFeedWithPage)
local ProgressiveItemCapOnScrollModule = require(script.Parent.progressiveItemCapOnScroll)
local ProgressiveRowCapModule = require(script.Parent.progressiveRowCap)
local ScrolledToEndThresholdModule = require(script.Parent.scrolledToEndThreshold)
local CreateVerticalFeedStoreModule = require(Components.Parent.createVerticalFeedStore)

local function createProgressiveMounting(p1, p2)
	-- upvalues: ProgressiveRowCapModule (copy), HostFlagsModule (copy), CreateFeedWorkModule (copy), ProgressiveItemCapOnScrollModule (copy), SignalsModule (copy)
	local GetFeedItemsFunction = p2.getFeedItems
	local GetMounted = p2.getMounted
	local GetProgressiveFillOnScrollFunction = p2.getProgressiveFillOnScroll
	local ProgressiveRowCapModuleResult = ProgressiveRowCapModule({
		whileAttached = p1.whileAttached,
		getMounted = GetMounted,
		getTotal = function(p3): number
			-- upvalues: GetFeedItemsFunction (copy)
			local FeedItems = GetFeedItemsFunction(p3)
			
			return if FeedItems then #FeedItems else 0
		end,
		getInitialRowCount = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).initialNumToRender
		end,
		getProgressiveFillRate = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).progressiveFillRate
		end,
		getProgressiveFillIntervalMs = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).progressiveFillIntervalMs
		end
	})
	local HostFlagsModuleResult = HostFlagsModule()
	local FeedScrollRowCap = CreateFeedWorkModule(p1, "FeedScrollRowCap", GetProgressiveFillOnScrollFunction, function(p3)
		-- upvalues: ProgressiveItemCapOnScrollModule (upval), GetMounted (copy), GetProgressiveFillOnScrollFunction (copy), p2 (copy), GetFeedItemsFunction (copy), HostFlagsModuleResult (copy)
		return ProgressiveItemCapOnScrollModule({
			whileAttached = p3.whileAttached,
			getMounted = GetMounted,
			getEnabled = GetProgressiveFillOnScrollFunction,
			getItemRowCounts = p2.feedStore.getItemRowCounts(GetFeedItemsFunction, GetProgressiveFillOnScrollFunction),
			initialRowCount = HostFlagsModuleResult.FIntSduiVerticalFeedScrollInitialNumRows,
			loadRowCount = HostFlagsModuleResult.FIntSduiVerticalFeedScrollLoadNumRows,
			getScrollingFrameRef = p2.getScrollingFrameRef,
			getListLayout = p2.getListLayout,
			preloadDistance = HostFlagsModuleResult.FIntSduiVerticalFeedScrollPreloadDistancePx,
			underfillDebounceMs = HostFlagsModuleResult.FIntSduiVerticalFeedScrollUnderfillDebounceMs
		})
	end)
	
	return {
		getVisibleRowCount = SignalsModule.createComputed(function(p3): number
			-- upvalues: ProgressiveRowCapModuleResult (copy), GetProgressiveFillOnScrollFunction (copy), FeedScrollRowCap (copy)
			local VisibleCount: number = ProgressiveRowCapModuleResult.getVisibleCount(p3)
			
			if GetProgressiveFillOnScrollFunction(p3) then
				local FeedScrollRowCapResult = FeedScrollRowCap(p3)
				
				if FeedScrollRowCapResult ~= nil then
					return (math.min(VisibleCount, FeedScrollRowCapResult.getVisibleCount(p3)))
				end
			end
			return VisibleCount
		end),
		getIsProgressivelyLoading = function(p3)
			-- upvalues: ProgressiveRowCapModuleResult (copy), GetProgressiveFillOnScrollFunction (copy), FeedScrollRowCap (copy)
			local IsFilling = ProgressiveRowCapModuleResult.getIsFilling(p3)
			
			if GetProgressiveFillOnScrollFunction(p3) then
				local FeedScrollRowCapResult = FeedScrollRowCap(p3)
				
				if FeedScrollRowCapResult ~= nil then
					return IsFilling or FeedScrollRowCapResult.getIsFilling(p3)
				end
			end
			return IsFilling
		end
	}
end

return function(p1)
	-- upvalues: CreateVerticalFeedStoreModule (copy), PageScrollModule (copy), SignalsModule (copy), ViewModelParentModule (copy), createProgressiveMounting (copy), FeedRealContentEndModule (copy), RegisterFeedWithPageModule (copy), CreateFeedWorkModule (copy), ScrolledToEndThresholdModule (copy), CreateFeedScrollChildrenModule (copy), BuildFeedItemsModule (copy), FeedLayoutModule (copy), CreateFeedRowsModule (copy), DeclaresFocusModule (copy)
	local VerticalFeedStoreModule = CreateVerticalFeedStoreModule()
	
	local function getSduiContext(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).debugName or "VerticalFeed"
	end
	
	local function getFeedItems(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).feedItems
	end
	
	local ScrollStore = if p1.page then p1.page.scrollStore else nil
	local FrameRefResult = PageScrollModule.frameRef(ScrollStore)
	local ChangedResult = PageScrollModule.changed(ScrollStore)
	
	local function getTrackedScrollingFrameRef(p2)
		-- upvalues: ScrollStore (copy), FrameRefResult (copy)
		if ScrollStore then
			ScrollStore.getScrollingFrame(p2)
		end
		return FrameRefResult
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).enableBackToTop
	end
	
	local function getProgressiveFillOnScroll(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).progressiveFillOnScroll == true
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).impressionsTag
	end
	
	local ConstantSourceResult = ViewModelParentModule.constantSource(0)
	
	local _ = function(p2)
		-- upvalues: p1 (copy), VerticalFeedStoreModule (copy), ConstantSourceResult (copy)
		local RefreshSignal = p1.inputs(p2).refreshSignal
		
		if not RefreshSignal then
			if p1.inputs(p2).onRefresh ~= nil then
				return VerticalFeedStoreModule.getRefreshCount
			end
			RefreshSignal = ConstantSourceResult
		end
		return RefreshSignal
	end
	
	local function getFeedExtraLocalProps(p2)
		-- upvalues: ChangedResult (copy), FrameRefResult (copy), p1 (copy), VerticalFeedStoreModule (copy), ConstantSourceResult (copy)
		return {
			scrollViewPositionChangedSignal = ChangedResult,
			verticalScrollingFrameRef = FrameRefResult,
			refreshSignal = p1.inputs(p2).refreshSignal or (if p1.inputs(p2).onRefresh == nil then ConstantSourceResult else VerticalFeedStoreModule.getRefreshCount)
		}
	end
	
	local ProgressiveMounting = createProgressiveMounting(p1, {
		getFeedItems = getFeedItems,
		feedStore = VerticalFeedStoreModule,
		getMounted = Signal,
		getProgressiveFillOnScroll = getProgressiveFillOnScroll,
		getScrollingFrameRef = getTrackedScrollingFrameRef,
		getListLayout = Signal1
	})
	local GetVisibleRowCountFunction = ProgressiveMounting.getVisibleRowCount
	local GetIsProgressivelyLoadingFunction = ProgressiveMounting.getIsProgressivelyLoading
	local RealItemCount = VerticalFeedStoreModule.getRealItemCount(getFeedItems)
	local FeedRealContentEndModuleResult = FeedRealContentEndModule(p1, function(p2)
		-- upvalues: ScrollStore (copy), FrameRefResult (copy)
		if ScrollStore then
			ScrollStore.getScrollingFrame(p2)
		end
		return FrameRefResult.current
	end, function(p2): boolean
		-- upvalues: p1 (copy), RealItemCount (copy)
		local FeedItems = p1.inputs(p2).feedItems
		
		return FeedItems ~= nil and RealItemCount(p2) < #FeedItems
	end)
	local GetRealContentEndFunction = FeedRealContentEndModuleResult.getRealContentEnd
	local OnTrailingPlaceholderFrame = FeedRealContentEndModuleResult.onTrailingPlaceholderFrame
	
	local function getEndReachedReady(p2): boolean
		-- upvalues: GetIsProgressivelyLoadingFunction (copy), p1 (copy), RealItemCount (copy), GetRealContentEndFunction (copy)
		if GetIsProgressivelyLoadingFunction(p2) then
			return false
		else
			local FeedItems = p1.inputs(p2).feedItems
			
			return FeedItems == nil or #FeedItems <= RealItemCount(p2) or GetRealContentEndFunction(p2) ~= nil
		end
	end
	
	local Callback = nil
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local RegisterFeedWithPageModuleResult = RegisterFeedWithPageModule(p1, p1.page, p1.inputs, {
		getExtraLocalProps = getFeedExtraLocalProps,
		getMounted = Signal,
		getEndReachedEnabled = getEndReachedReady,
		getRealContentEnd = GetRealContentEndFunction,
		getItemsBuilt = function(p2): boolean
			-- upvalues: Signal3 (copy), Callback (ref)
			return if Signal3(p2) then Callback(p2) ~= nil else false
		end,
		beforeRefresh = function()
			-- upvalues: p1 (copy), VerticalFeedStoreModule (copy)
			if p1.peekInputs().refreshSignal == nil then
				VerticalFeedStoreModule.setRefreshCount(VerticalFeedStoreModule.getRefreshCount(false) + 1)
			end
		end
	})
	local GetSelectionBehaviorLeftFunction = RegisterFeedWithPageModuleResult.getSelectionBehaviorLeft
	local GetSelectionBehaviorRightFunction = RegisterFeedWithPageModuleResult.getSelectionBehaviorRight
	
	local function forwardOnScrollToEnd()
		-- upvalues: p1 (copy)
		local OnScrollToEndFunction: () -> () = p1.peekInputs().onScrollToEnd
		
		if OnScrollToEndFunction then
			OnScrollToEndFunction()
		end
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), forwardOnScrollToEnd (copy)
		return if p1.inputs(p2).onScrollToEnd == nil then nil else forwardOnScrollToEnd
	end
	
	CreateFeedWorkModule(p1, "FeedScrollEndThreshold", function(p2): boolean
		-- upvalues: RegisterFeedWithPageModuleResult (copy), p1 (copy), forwardOnScrollToEnd (copy)
		return not RegisterFeedWithPageModuleResult.getRegistersEndReached(p2) and (if p1.inputs(p2).onScrollToEnd == nil then nil else forwardOnScrollToEnd) ~= nil
	end, function(p2)
		-- upvalues: ScrolledToEndThresholdModule (upval), Signal (copy), getTrackedScrollingFrameRef (copy), RegisterFeedWithPageModuleResult (copy), GetRealContentEndFunction (copy), GetIsProgressivelyLoadingFunction (copy), p1 (copy), forwardOnScrollToEnd (copy)
		ScrolledToEndThresholdModule({
			whileAttached = p2.whileAttached,
			getMounted = Signal,
			getScrollingFrameRef = getTrackedScrollingFrameRef,
			getThresholdFromEnd = RegisterFeedWithPageModuleResult.getThresholdFromEnd,
			getRealContentEnd = GetRealContentEndFunction,
			getOnReachedThreshold = function(p3)
				-- upvalues: RegisterFeedWithPageModuleResult (upval), GetIsProgressivelyLoadingFunction (upval), p1 (upval), forwardOnScrollToEnd (upval)
				return if RegisterFeedWithPageModuleResult.getRegistersEndReached(p3) or GetIsProgressivelyLoadingFunction(p3) then nil elseif p1.inputs(p3).onScrollToEnd == nil then nil else forwardOnScrollToEnd
			end
		})
		
		return {}
	end)
	local FeedScrollChildrenModule = CreateFeedScrollChildrenModule(p1, p1.inputs, {
		scrollingFrameRef = FrameRefResult,
		scrollChanged = ChangedResult,
		getTrackedScrollingFrame = function(p2)
			-- upvalues: ScrollStore (copy), FrameRefResult (copy)
			if ScrollStore then
				ScrollStore.getScrollingFrame(p2)
			end
			return FrameRefResult.current
		end,
		getMounted = Signal
	})
	local GetIsScrollableFunction = FeedScrollChildrenModule.getIsScrollable
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).defaultFocusRef
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).feedTopMargin
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).pageBottomPadding or 80
	end
	
	local function getPageBottomPadding(p2)
		-- upvalues: p1 (copy)
		local PageBottomPadding = p1.inputs(p2).pageBottomPadding or 80
		
		return if p1.inputs(p2).isRootFeed then math.max(0, PageBottomPadding - p1.chromeLayout.getBottomInset(p2)) else PageBottomPadding
	end
	
	Callback = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), RegisterFeedWithPageModuleResult (copy), GetIsScrollableFunction (copy), BuildFeedItemsModule (upval), GetSelectionBehaviorLeftFunction (copy), GetSelectionBehaviorRightFunction (copy), ChangedResult (copy), FrameRefResult (copy), VerticalFeedStoreModule (copy), ConstantSourceResult (copy), FeedLayoutModule (upval), GetVisibleRowCountFunction (copy), RealItemCount (copy), OnTrailingPlaceholderFrame (copy)
		local FeedItems = p1.inputs(p2).feedItems
		
		if FeedItems == nil then
			return nil
		else
			local Spacing = RegisterFeedWithPageModuleResult.getSpacing(p2)
			RegisterFeedWithPageModuleResult.getHasStickyItems(p2)
			RegisterFeedWithPageModuleResult.getGapAfterStickyItems(p2)
			local _ = p1.inputs(p2).feedTopMargin
			local _ = p1.inputs(p2).pageBottomPadding or 80
			local _ = p1.inputs(p2).enableBackToTop
			GetIsScrollableFunction(p2)
			
			return BuildFeedItemsModule({
				componentType = "VerticalFeed",
				configs = FeedItems,
				sduiContext = p1.inputs(p2).sduiContext,
				debugName = p1.inputs(p2).debugName or "VerticalFeed",
				impressionsTag = p1.inputs(p2).impressionsTag,
				selectionBehaviorLeft = GetSelectionBehaviorLeftFunction(p2),
				selectionBehaviorRight = GetSelectionBehaviorRightFunction(p2),
				extraLocalProps = {
					scrollViewPositionChangedSignal = ChangedResult,
					verticalScrollingFrameRef = FrameRefResult,
					refreshSignal = p1.inputs(p2).refreshSignal or (if p1.inputs(p2).onRefresh == nil then ConstantSourceResult else VerticalFeedStoreModule.getRefreshCount)
				},
				selectionOrderBase = FeedLayoutModule.selectionOrderBase,
				defaultFocusRef = p1.inputs(p2).defaultFocusRef,
				maxConfigs = GetVisibleRowCountFunction(p2),
				gapBetweenFeedItems = Spacing.gapBetweenFeedItems,
				gapAfterFirstFeedItem = Spacing.gapAfterFirstFeedItem,
				samePoolFeedItemGap = Spacing.samePoolFeedItemGap,
				realItemCount = RealItemCount(p2),
				onTrailingPlaceholderFrame = OnTrailingPlaceholderFrame
			})
		end
	end)
	local config = {
		impressionsParentScrollingFrameRef = nil,
		impressionsRequest = ChangedResult,
		verticalScrollingFrameRef = FrameRefResult
	}
	
	local function getInherited()
		-- upvalues: config (copy)
		return config
	end
	
	local Callback1 = Callback
	Signal2_2(true)
	local FeedRowsModule, FeedRowsModule2 = CreateFeedRowsModule(p1, Callback1, getSduiContext, getInherited, nil, FeedScrollChildrenModule.impressionStamp)
	p1.defaultFocus({ from = FeedRowsModule2, eligible = DeclaresFocusModule })
	
	return {
		contentTag = function(p2): string
			-- upvalues: p1 (copy)
			local ContentTag = p1.inputs(p2).contentTag or p1.inputs(p2).defaultContentTag
			local IsNotContentTagMatch: boolean = ContentTag ~= nil and ContentTag ~= ""
			
			return if IsNotContentTagMatch then `size-full-0 auto-y {ContentTag}` else "size-full-0 auto-y"
		end,
		layoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		backgroundStyle = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).backgroundStyle
		end,
		rows = FeedRowsModule,
		isReady = function(p2): boolean
			-- upvalues: Callback1 (copy)
			return Callback1(p2) ~= nil
		end,
		stickyGap = function(p2)
			-- upvalues: RegisterFeedWithPageModuleResult (copy)
			return if RegisterFeedWithPageModuleResult.getRegistersTopInset(p2) then nil else RegisterFeedWithPageModuleResult.getStickyGap(p2)
		end,
		topMargin = function(p2)
			-- upvalues: RegisterFeedWithPageModuleResult (copy)
			return if RegisterFeedWithPageModuleResult.getRegistersTopInset(p2) then nil else RegisterFeedWithPageModuleResult.getTopMargin(p2)
		end,
		pageBottomPadding = getPageBottomPadding,
		backToTop = FeedScrollChildrenModule.backToTop,
		impressions = FeedScrollChildrenModule.impressions,
		onContentRef = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2 ~= nil)
		end,
		onListLayoutRef = function(p2)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p2)
		end
	}
end