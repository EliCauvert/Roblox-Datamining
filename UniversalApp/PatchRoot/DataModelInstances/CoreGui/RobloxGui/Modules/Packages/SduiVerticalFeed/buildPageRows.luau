local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local CreateMountedKeysModule = require(Parent.PageRuntime.createMountedKeys)
local PageScrollModule = require(Parent.PageRuntime.pageScroll)
local BuildFeedItemsModule = require(Parent.SduiVerticalFeed.buildFeedItems)
local FeedLayoutModule = require(Parent.SduiVerticalFeed.feedLayout)
local GetEstimatedListHeightModule = require(Parent.SduiRenderer.getEstimatedListHeight)
local GetSduiListRowsRegistryModule = require(Parent.SduiPage.List.getSduiListRowsRegistry)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local SignalsModule = require(Parent.Signals)
local CreateVerticalFeedStoreModule = require(script.Parent.createVerticalFeedStore)
local CreateFeedScrollChildrenModule = require(script.Parent.createFeedScrollChildren)
local RegisterFeedWithPageModule = require(script.Parent.registerFeedWithPage)
local CreateFeedRowsModule = require(script.Parent.createFeedRows)
local Frozen = table.freeze({ isRootFeed = false })

local function stackRows(List, List1)
	local v1 = false
	
	for _, value in List1 do
		v1 = v1 or #value.rows > 1
	end
	if not v1 then
		return nil
	end
	local List2 = {}
	local Largest = -1e999
	
	for i, value1 in List do
		List2[#List2 + 1] = i
		Largest = math.max(Largest, value1.zIndex or 0)
	end
	table.sort(List2, function(A, B): boolean
		-- upvalues: List (copy)
		local ZIndex = List[A].zIndex or 0
		local ZIndex1 = List[B].zIndex or 0
		
		return if ZIndex == ZIndex1 then A < B else ZIndex1 < ZIndex
	end)
	local Totals = {}
	local Total = 0
	
	for _, value2 in List2 do
		Totals[value2] = Total
		local Entry = List1[value2]
		Total += if Entry == nil then 1 else #Entry.rows
	end
	return function(p1, p2: number): number
		-- upvalues: Largest (ref), Totals (copy)
		return Largest - Totals[p1] - (p2 - 1)
	end
end

local function feedInputsOf(p1)
	local Content = p1.content
	
	return {
		isRootFeed = true,
		sduiContext = p1.sduiContext,
		debugName = p1.debugName,
		feedItems = Content.configs,
		stickyItems = Content.stickyItems,
		stickyContentTag = Content.stickyContentTag,
		stickyBackgroundStyle = Content.stickyBackgroundStyle,
		stickyPaddingTop = Content.stickyPaddingTop,
		stickyPaddingBottom = Content.stickyPaddingBottom,
		gapBetweenStickyItems = Content.gapBetweenStickyItems,
		gapAfterStickyItems = Content.gapAfterStickyItems,
		impressionsTag = p1.impressionsTag,
		onRefresh = Content.onRefresh,
		gapBetweenFeedItems = Content.gapBetweenItems,
		samePoolFeedItemGap = Content.samePoolItemGap,
		gapAfterFirstFeedItem = Content.gapAfterFirstItem,
		feedTopMargin = p1.feedTopMargin or Content.feedTopMargin,
		pageBottomPadding = p1.pageBottomPadding or Content.pageBottomPadding,
		enableBackToTop = Content.enableBackToTop,
		scrollPerformanceIntervalName = p1.scrollPerformanceIntervalName,
		thresholdFromEnd = Content.thresholdFromEnd,
		onScrollToEnd = Content.onScrollToEnd,
		selectionBehaviorLeft = Content.selectionBehaviorLeft,
		selectionBehaviorRight = Content.selectionBehaviorRight
	}
end

return function(p1, Callback)
	-- upvalues: CreateMountedKeysModule (copy), PageScrollModule (copy), CreateVerticalFeedStoreModule (copy), SignalsModule (copy), feedInputsOf (copy), Frozen (copy), RegisterFeedWithPageModule (copy), CreateFeedScrollChildrenModule (copy), BuildFeedItemsModule (copy), FeedLayoutModule (copy), TypedTutilsModule (copy), CreateFeedRowsModule (copy), GetSduiListRowsRegistryModule (copy), GetEstimatedListHeightModule (copy), stackRows (copy), SduiComponentTypeModule (copy)
	local MountedKeysModule = CreateMountedKeysModule()
	local t = {}
	local Mounts = {
		mount = function(p2)
			-- upvalues: MountedKeysModule (copy), t (ref)
			local MountResult = MountedKeysModule.mount(p2)
			local Entry = t[p2]
			local MountResult1 = if Entry == nil then nil else MountedKeysModule.mount(Entry)
			
			return function()
				-- upvalues: MountResult (copy), MountResult1 (copy)
				MountResult()
				
				if MountResult1 ~= nil then
					MountResult1()
				end
			end
		end,
		attached = MountedKeysModule.attached
	}
	local Page = p1.page
	local ScrollStore = if Page then Page.scrollStore else nil
	local FrameRefResult = PageScrollModule.frameRef(ScrollStore)
	local ChangedResult = PageScrollModule.changed(ScrollStore)
	local VerticalFeedStoreModule = CreateVerticalFeedStoreModule()
	local ExtraLocalProps = {
		verticalScrollingFrameRef = FrameRefResult,
		refreshSignal = VerticalFeedStoreModule.getRefreshCount
	}
	
	if ChangedResult ~= nil then
		ExtraLocalProps.scrollViewPositionChangedSignal = ChangedResult
	end
	table.freeze(ExtraLocalProps)
	local Frozen1 = table.freeze({
		impressionsParentScrollingFrameRef = nil,
		impressionsRequest = ChangedResult,
		verticalScrollingFrameRef = FrameRefResult
	})
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), feedInputsOf (upval), Frozen (upval)
		local CallbackResult = Callback(p2)
		
		return if CallbackResult then feedInputsOf(CallbackResult) else Frozen
	end)
	local RealItemCount = VerticalFeedStoreModule.getRealItemCount(function(p2)
		-- upvalues: Callback (copy)
		local CallbackResult = Callback(p2)
		
		return if CallbackResult then CallbackResult.content.configs else nil
	end)
	local RegisterFeedWithPageModuleResult = RegisterFeedWithPageModule(p1, Page, Computed, {
		getExtraLocalProps = SignalsModule.createComputed(function()
			-- upvalues: ExtraLocalProps (copy)
			return ExtraLocalProps
		end),
		beforeRefresh = function()
			-- upvalues: VerticalFeedStoreModule (copy)
			VerticalFeedStoreModule.setRefreshCount(VerticalFeedStoreModule.getRefreshCount(false) + 1)
		end
	})
	local FeedScrollChildrenModule = CreateFeedScrollChildrenModule(p1, Computed, {
		scrollingFrameRef = FrameRefResult,
		scrollChanged = ChangedResult,
		getTrackedScrollingFrame = function(p2)
			-- upvalues: ScrollStore (copy)
			return if ScrollStore then ScrollStore.getScrollingFrame(p2) else nil
		end
	})
	local t1 = {}
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), RegisterFeedWithPageModuleResult (copy), BuildFeedItemsModule (upval), ExtraLocalProps (copy), FeedLayoutModule (upval), RealItemCount (copy), t1 (ref), TypedTutilsModule (upval)
		local CallbackResult = Callback(p2)
		local Spacing = RegisterFeedWithPageModuleResult.getSpacing(p2)
		
		if CallbackResult == nil then
			return nil
		end
		local FeedItemsModule = BuildFeedItemsModule({
			configs = CallbackResult.content.configs,
			sduiContext = CallbackResult.sduiContext,
			debugName = CallbackResult.debugName,
			componentType = CallbackResult.componentType,
			impressionsTag = CallbackResult.impressionsTag,
			selectionBehaviorLeft = RegisterFeedWithPageModuleResult.getSelectionBehaviorLeft(p2),
			selectionBehaviorRight = RegisterFeedWithPageModuleResult.getSelectionBehaviorRight(p2),
			extraLocalProps = ExtraLocalProps,
			selectionOrderBase = FeedLayoutModule.selectionOrderBase,
			gapBetweenFeedItems = Spacing.gapBetweenFeedItems,
			gapAfterFirstFeedItem = Spacing.gapAfterFirstFeedItem,
			samePoolFeedItemGap = Spacing.samePoolFeedItemGap,
			realItemCount = RealItemCount(p2)
		})
		local t = {}
		
		for _, value in FeedItemsModule do
			local Copy = table.clone(CallbackResult.localAnalyticsData)
			
			for i, value1 in value.localAnalyticsData do
				Copy[i] = value1
			end
			value.localAnalyticsData = Copy
			local Entry = t1[value.key]
			
			if Entry ~= nil then
				if TypedTutilsModule.shallowEqual(Entry.localAnalyticsData, value.localAnalyticsData) then
					value.localAnalyticsData = Entry.localAnalyticsData
				end
				if TypedTutilsModule.shallowEqual(Entry.extraLocalProps, value.extraLocalProps) then
					value.extraLocalProps = Entry.extraLocalProps
				end
				if TypedTutilsModule.shallowEqual(Entry.extraLocalPropSignals, value.extraLocalPropSignals) then
					value.extraLocalPropSignals = Entry.extraLocalPropSignals
				end
			end
			t[value.key] = value
		end
		t1 = t
		
		return FeedItemsModule
	end)
	local FeedRowsModule, FeedRowsModule2 = CreateFeedRowsModule(p1, Computed1, function(p3)
		-- upvalues: Callback (copy)
		return Callback(p3).sduiContext
	end, SignalsModule.createComputed(function()
		-- upvalues: Frozen1 (copy)
		return Frozen1
	end), MountedKeysModule, FeedScrollChildrenModule.impressionStamp)
	local t2 = {}
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: FeedRowsModule (copy), RealItemCount (copy), Computed1 (copy), GetSduiListRowsRegistryModule (upval), Computed (copy), FeedScrollChildrenModule (copy), t2 (ref), TypedTutilsModule (upval), GetEstimatedListHeightModule (upval), stackRows (upval), p1 (copy), t (ref)
		local FeedRowsModuleResult = FeedRowsModule(p3)
		local RealItemCountResult = RealItemCount(p3)
		local Rows = {}
		local Sidecars = {}
		local Keys = {}
		local t3 = {}
		local ComputedResult = Computed1(p3) or {}
		for _, value in ComputedResult do
			t3[value.key] = value
		end
		local SduiListRowsRegistryModule = GetSduiListRowsRegistryModule()
		local ComputedResult1 = Computed(p3)
		local ImpressionStampResult = FeedScrollChildrenModule.impressionStamp(p3)
		
		local function entryRowOf(p4: number, Key)
			-- upvalues: FeedRowsModuleResult (copy), t2 (upval), TypedTutilsModule (upval), GetEstimatedListHeightModule (upval), p3 (copy), RealItemCountResult (copy)
			local FeedRowsModuleResultEntry = FeedRowsModuleResult[p4]
			local FeedRowsModuleResultEntry1 = FeedRowsModuleResult[p4 - 1]
			local Entry = t2[Key]
			
			if Entry ~= nil and Entry.view ~= FeedRowsModuleResultEntry and TypedTutilsModule.shallowEqual(Entry.view, FeedRowsModuleResultEntry) then
				FeedRowsModuleResultEntry = Entry.view
			end
			return {
				kind = "sduiFeedRow",
				key = Key,
				estimatedHeight = GetEstimatedListHeightModule(FeedRowsModuleResultEntry.node, p3) or 200,
				spacingBefore = if FeedRowsModuleResultEntry1 == nil then nil else FeedRowsModuleResultEntry1.spacingAfter or 0,
				placeholder = RealItemCountResult ~= nil and RealItemCountResult < p4,
				zIndex = FeedRowsModuleResultEntry.zIndex,
				view = FeedRowsModuleResultEntry
			}
		end
		
		local t4 = {}
		
		for i, value1 in FeedRowsModuleResult do
			local Entry = t3[value1.key]
			local NoEntry = Entry == nil
			local GetResult = nil
			
			if not NoEntry then
				GetResult = SduiListRowsRegistryModule.get(Entry.config.componentType)
				NoEntry = GetResult == nil
			end
			if not NoEntry then
				t4[i] = GetResult(Entry, i, ComputedResult1, entryRowOf(i, "entry"), p3)
			end
		end
		local StackRowsResult = stackRows(FeedRowsModuleResult, t4)
		
		for i1, View in FeedRowsModuleResult do
			local Entry = t4[i1]
			local Entry1 = t3[View.key]
			
			if Entry == nil or Entry1 == nil then
				local EntryRowOfResult = entryRowOf(i1, View.key)
				Rows[#Rows + 1] = if StackRowsResult == nil then EntryRowOfResult else {
					key = EntryRowOfResult.key,
					kind = EntryRowOfResult.kind,
					estimatedHeight = EntryRowOfResult.estimatedHeight,
					spacingBefore = EntryRowOfResult.spacingBefore,
					placeholder = EntryRowOfResult.placeholder,
					zIndex = StackRowsResult(i1, 1),
					view = EntryRowOfResult.view
				}
				continue
			end
			Sidecars[View.key] = Entry.sidecar
			
			for i2, row in Entry.rows do
				local Text: string = `{View.key}:{row.key}`
				Keys[Text] = View.key
				local View1 = {
					kind = "mapperRow",
					isListRow = true,
					row = row.view,
					componentType = Entry1.config.componentType,
					impressionStamp = if i2 == 1 and not Entry1.isPlaceholder then ImpressionStampResult else nil,
					impressionIndex = if i2 == 1 and not Entry1.isPlaceholder then Entry1.impressionIndex else nil,
					selectionBehaviorLeft = View.selectionBehaviorLeft,
					selectionBehaviorRight = View.selectionBehaviorRight
				}
				local Entry2 = t2[Text]
				
				if Entry2 ~= nil and Entry2.view ~= View1 and TypedTutilsModule.shallowEqual(Entry2.view, View1) then
					View1 = Entry2.view
				end
				Rows[#Rows + 1] = {
					key = Text,
					kind = row.kind,
					estimatedHeight = row.estimatedHeight,
					spacingBefore = if i2 == 1 and row.spacingBefore == nil then entryRowOf(i1, View.key).spacingBefore else row.spacingBefore,
					placeholder = row.placeholder,
					zIndex = if StackRowsResult == nil then row.zIndex else StackRowsResult(i1, i2),
					view = View1
				}
			end
		end
		if #Rows > 0 then
			local View2 = {
				kind = "bottomSpacer",
				height = math.max(0, (ComputedResult1.pageBottomPadding or 80) - p1.chromeLayout.getBottomInset(p3))
			}
			Rows[#Rows + 1] = {
				key = "bottomSpacer",
				kind = "sduiBottomSpacer",
				spacingBefore = 0,
				estimatedHeight = View2.height,
				view = View2
			}
		end
		local BackToTopResult = FeedScrollChildrenModule.backToTop(p3)
		
		if BackToTopResult ~= nil then
			Rows[#Rows + 1] = {
				key = "backToTop",
				kind = "sduiBackToTop",
				estimatedHeight = 70,
				spacingBefore = 0,
				view = { kind = "backToTop", backToTop = BackToTopResult }
			}
		end
		t = Keys
		local t5 = {}
		
		for i3, Entry2 in Rows do
			local Entry = t2[Entry2.key]
			
			if Entry ~= nil and TypedTutilsModule.shallowEqual(Entry, Entry2) then
				Entry2 = Entry
			end
			Rows[i3] = Entry2
			t5[Entry2.key] = Entry2
		end
		t2 = t5
		
		return { rows = Rows, sidecars = Sidecars }
	end)
	
	return {
		items = SignalsModule.createComputed(function(p4)
			-- upvalues: Computed2 (copy)
			return Computed2(p4).rows
		end),
		mounts = Mounts,
		sidecar = SignalsModule.createComputed(function(p4)
			-- upvalues: FeedScrollChildrenModule (copy), Computed2 (copy)
			local ImpressionsResult = FeedScrollChildrenModule.impressions(p4)
			local Sidecars = Computed2(p4).sidecars
			
			return if ImpressionsResult == nil and next(Sidecars) == nil then nil else { impressions = ImpressionsResult, entries = Sidecars }
		end),
		focus = FeedRowsModule2,
		overscan = function(p4): number?
			-- upvalues: Callback (copy), SduiComponentTypeModule (upval)
			local CallbackResult = Callback(p4)
			
			if CallbackResult == nil then
				return nil
			end
			for _, config in CallbackResult.content.configs do
				if config.componentType == SduiComponentTypeModule.CollectionGrid then
					return 4
				end
			end
			return nil
		end
	}
end