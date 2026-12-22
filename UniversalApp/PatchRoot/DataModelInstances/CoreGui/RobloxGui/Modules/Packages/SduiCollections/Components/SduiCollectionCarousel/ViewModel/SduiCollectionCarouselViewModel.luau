local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local HoverCoordinatorModule = require(Parent.AppFocus.HoverCoordinator)
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(Parent.SduiBuilder.addSduiErrorContextFields)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local RealItemCountFunction = require(Parent.SduiBuilder.SduiPlaceholderConfig).realItemCount
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local SignalsModule = require(Parent.Signals)
local CreateCarouselImpressionsModule = require(script.Parent.createCarouselImpressions)
local CreateCarouselItemHeightModule = require(script.Parent.createCarouselItemHeight)
local CreateCarouselNodeInputsModule = require(script.Parent.createCarouselNodeInputs)
local CreateCarouselRowShapeModule = require(script.Parent.createCarouselRowShape)
local CreateCollectionAnalyticsModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionAnalytics)
local CreateItemRecordsModule = require(Parent1.createItemRecords)
local CreateScrollReporterModule = require(Parent.ScrollTelemetry.createScrollReporter)
local t = {}

local function componentTypeOf(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), t (copy)
	return if p1 then FindAnalyticsFieldModule("componentType", p1.analyticsData or t) or p1.componentType else nil
end

local function reportInvalidItem(p1, Name, p2, p3)
	-- upvalues: SduiErrorsModule (copy), FindAnalyticsFieldModule (copy), t (copy), AddSduiErrorContextFieldsModule (copy)
	if not p2 then
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilItem, {
			componentType = "CollectionCarousel",
			name = Name,
			message = `Nil item in CollectionCarousel.renderItem at index {p3}`
		}, p1.appPage)
		
		return
	end
	if (if p2 then FindAnalyticsFieldModule("componentType", p2.analyticsData or t) or p2.componentType else nil) == nil then
		local config = {
			componentType = "CollectionCarousel",
			name = Name,
			message = `Nil componentType in CollectionCarousel.renderItem at index {p3}`
		}
		AddSduiErrorContextFieldsModule(config, p2.errorContext)
		p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, config, p1.appPage)
	end
end

local function itemIdentity(_, p1): string
	return (tostring(p1))
end

local function _(p1, p2, p3)
	-- upvalues: SignalsModule (copy)
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local v4 = nil
	
	return SignalsModule.createComputed(function(p4)
		-- upvalues: p1 (copy), p2 (copy), p3 (copy), v4 (ref), v1 (ref), v2 (ref), v3 (ref)
		local v5 = p1(p4)
		local v6: number = p2(p4)
		local v7 = p3(p4)
		
		if not v5 then
			return {}
		end
		if not v6 or v6 >= #v5 then
			return v5
		end
		if v4 ~= nil and v1 == v5 and v2 == v6 and v3 == v7 then
			return v4
		end
		local List = {}
		
		for i, value in v5 do
			if i ~= v6 + 1 then
				table.insert(List, value)
				continue
			end
			if not v7 then break end
			table.insert(List, v7)
			break
		end
		v1 = v5
		v2 = v6
		v3 = v7
		v4 = List
		
		return List
	end)
end

local _ = function(p4)
	-- upvalues: SignalsModule (copy)
	local v5 = nil
	local v6 = nil
	local v7 = nil
	local v8 = nil
	local v9 = nil
	local v10 = nil
	
	return SignalsModule.createComputed(function(p5)
		-- upvalues: p4 (copy), v5 (ref), v6 (ref), v7 (ref), v8 (ref), v9 (ref), v10 (ref)
		local ItemConfigsResult = p4.itemConfigs(p5)
		local SduiContextResult = p4.sduiContext(p5)
		local DisableSelectionOrderResult = p4.disableSelectionOrder(p5)
		local SelectionOrderBaseResult = p4.selectionOrderBase(p5)
		local InheritedResult = p4.inherited(p5)
		local v11 = v5
		
		if v11 == nil or v6 ~= ItemConfigsResult or v7 ~= SduiContextResult or v8 ~= DisableSelectionOrderResult or v9 ~= SelectionOrderBaseResult or v10 ~= InheritedResult then
			local ItemConfigsResult1 = if v11 == nil or v6 ~= ItemConfigsResult then ItemConfigsResult else table.clone(ItemConfigsResult)
			v5 = ItemConfigsResult1
			v6 = ItemConfigsResult
			v7 = SduiContextResult
			v8 = DisableSelectionOrderResult
			v9 = SelectionOrderBaseResult
			v10 = InheritedResult
			
			return ItemConfigsResult1
		else
			return v11
		end
	end)
end

return function(p4)
	-- upvalues: Parent (copy), SignalsModule (copy), CreateCollectionAnalyticsModule (copy), CreateCollectionImpressionRequestsModule (copy), CreateCarouselItemHeightModule (copy), CreateCarouselNodeInputsModule (copy), componentTypeOf (copy), DeclaresFocusModule (copy), CreateCarouselRowShapeModule (copy), CreateItemRecordsModule (copy), reportInvalidItem (copy), HoverCoordinatorModule (copy), CreateScrollReporterModule (copy), SduiErrorsModule (copy), RealItemCountFunction (copy), itemIdentity (copy), CreateCarouselImpressionsModule (copy)
	local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
	local ChildNodesFunction = require(Parent.SduiRenderer.createSduiNode).childNodes
	local Computed = SignalsModule.createComputed(function(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).sduiContext
	end)
	
	local function analyticsContext(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).analyticsContext
	end
	
	local function index(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).index
	end
	
	local function startRow(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).startRow
	end
	
	local function maxItemsToShow(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).maxItemsToShow
	end
	
	local function overflowItem(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).overflowItem
	end
	
	local function items(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).items
	end
	
	local function disableSelectionOrder(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).disableSelectionOrder
	end
	
	local function selectionOrderBase(p5)
		-- upvalues: p4 (copy)
		return p4.inputs(p5).selectionOrderBase
	end
	
	local t = {}
	local Computed1 = SignalsModule.createComputed(function(p5)
		-- upvalues: p4 (copy), t (copy)
		return p4.inputs(p5).inherited or t
	end)
	local v5 = nil
	local v6 = nil
	local v7 = nil
	local v8 = nil
	local Computed2 = SignalsModule.createComputed(function(p5)
		-- upvalues: items (copy), maxItemsToShow (copy), overflowItem (copy), v8 (ref), v5 (ref), v6 (ref), v7 (ref)
		local v9 = items(p5)
		local v10: number = maxItemsToShow(p5)
		local v11 = overflowItem(p5)
		
		if not v9 then
			return {}
		end
		if not v10 or v10 >= #v9 then
			return v9
		end
		if v8 ~= nil and v5 == v9 and v6 == v10 and v7 == v11 then
			return v8
		end
		local List = {}
		
		for i, value in v9 do
			if i ~= v10 + 1 then
				table.insert(List, value)
				continue
			end
			if not v11 then break end
			table.insert(List, v11)
			break
		end
		v5 = v9
		v6 = v10
		v7 = v11
		v8 = List
		
		return List
	end)
	local Computed3 = SignalsModule.createComputed(function(p6): number
		-- upvalues: Computed2 (copy)
		return #Computed2(p6)
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local ImpressionsParentScrollingFrameRef = { current = nil }
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local CollectionAnalyticsModule = CreateCollectionAnalyticsModule({
		whileAttached = p4.whileAttached,
		sduiContext = Computed,
		analyticsContext = analyticsContext,
		componentConfig = function(p6)
			-- upvalues: p4 (copy)
			return p4.inputs(p6).componentConfig
		end,
		index = index,
		debugName = function(p6)
			-- upvalues: p4 (copy)
			return p4.inputs(p6).debugName
		end,
		startRow = startRow,
		itemsPerRow = Computed3,
		totalNumberOfItems = Computed3,
		renders = function(p6)
			-- upvalues: p4 (copy), Signal (copy)
			p4.inputs(p6)
			Signal(p6)
		end
	})
	local ImpressionsTagFunction = CollectionAnalyticsModule.impressionsTag
	local CollectionAnalyticsDataRef = CollectionAnalyticsModule.collectionAnalyticsDataRef
	local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(p4.whileAttached, function(p6)
		-- upvalues: Computed1 (copy)
		return Computed1(p6).impressionsRequest
	end)
	
	local function onViewableItemsChanged(_, _)
		-- upvalues: CollectionImpressionRequestsModule (copy)
		CollectionImpressionRequestsModule.request()
	end
	
	local Computed4 = SignalsModule.createComputed(function(p6)
		-- upvalues: CollectionImpressionRequestsModule (copy), Computed1 (copy), ImpressionsParentScrollingFrameRef (copy)
		return {
			impressionsRequest = CollectionImpressionRequestsModule.pulse,
			verticalScrollingFrameRef = Computed1(p6).verticalScrollingFrameRef,
			impressionsParentScrollingFrameRef = ImpressionsParentScrollingFrameRef
		}
	end)
	local CarouselItemHeightModule = CreateCarouselItemHeightModule(p4, { itemConfigs = Computed2 })
	local IsUniformFunction = CarouselItemHeightModule.isUniform
	local IsAutoHeightFunction = CarouselItemHeightModule.isAutoHeight
	local GetItemHeightFunction = CarouselItemHeightModule.getItemHeight
	local CarouselNodeInputsModule = CreateCarouselNodeInputsModule(Computed, disableSelectionOrder, selectionOrderBase, Computed4, CollectionAnalyticsModule, componentTypeOf)
	local config = {
		sduiContext = Computed,
		disableSelectionOrder = disableSelectionOrder,
		selectionOrderBase = selectionOrderBase,
		inherited = Computed1,
		itemConfigs = Computed2
	}
	local v12 = nil
	local v13 = nil
	local v14 = nil
	local v15 = nil
	local v16 = nil
	local v17 = nil
	local Computed5 = SignalsModule.createComputed(function(p6)
		-- upvalues: config (copy), v12 (ref), v13 (ref), v14 (ref), v15 (ref), v16 (ref), v17 (ref)
		local ItemConfigsResult = config.itemConfigs(p6)
		local SduiContextResult = config.sduiContext(p6)
		local DisableSelectionOrderResult = config.disableSelectionOrder(p6)
		local SelectionOrderBaseResult = config.selectionOrderBase(p6)
		local InheritedResult = config.inherited(p6)
		local v18 = v12
		
		if v18 == nil or v13 ~= ItemConfigsResult or v14 ~= SduiContextResult or v15 ~= DisableSelectionOrderResult or v16 ~= SelectionOrderBaseResult or v17 ~= InheritedResult then
			local ItemConfigsResult1 = if v18 == nil or v13 ~= ItemConfigsResult then ItemConfigsResult else table.clone(ItemConfigsResult)
			v12 = ItemConfigsResult1
			v13 = ItemConfigsResult
			v14 = SduiContextResult
			v15 = DisableSelectionOrderResult
			v16 = SelectionOrderBaseResult
			v17 = InheritedResult
			
			return ItemConfigsResult1
		else
			return v18
		end
	end)
	local Signal3, Signal2_2 = SignalsModule.createSignal({ read = nil })
	
	local function _(p6, p7): boolean
		-- upvalues: Signal3 (copy)
		local ReadFunction = Signal3(p7).read
		
		if ReadFunction == nil then
			return false
		else
			local v18 = ReadFunction(p7).window(p7)(p7)
			
			return v18.startingIndex <= p6 and p6 <= v18.endingIndex
		end
	end
	
	local ChildNodesResult = ChildNodesFunction(p4, Computed5, {
		identity = "index",
		lazy = "onAttach",
		inputs = function(p6, p7)
			-- upvalues: CarouselNodeInputsModule (copy)
			return CarouselNodeInputsModule(false)(p6, p7)
		end,
		attachedAt = function(p6, p7): boolean
			-- upvalues: Signal3 (copy)
			local ReadFunction = Signal3(p7).read
			
			if ReadFunction == nil then
				return false
			else
				local v18 = ReadFunction(p7).window(p7)(p7)
				
				return v18.startingIndex <= p6 and p6 <= v18.endingIndex
			end
		end
	})
	p4.defaultFocus({ from = ChildNodesResult, eligible = DeclaresFocusModule })
	local Computed6 = SignalsModule.createComputed(function(p6)
		-- upvalues: ChildNodesResult (copy)
		local ViewModels = {}
		
		for _, value in ChildNodesResult(p6) do
			ViewModels[value.identity] = value.viewModel
		end
		return ViewModels
	end)
	local CarouselRowShapeModule = CreateCarouselRowShapeModule(p4, {
		isUniform = IsUniformFunction,
		isAutoHeight = IsAutoHeightFunction
	})
	local ItemRecordsModule = CreateItemRecordsModule({
		items = Computed2,
		nodeByIdentity = Computed6,
		automaticSize = function(p7)
			-- upvalues: CarouselRowShapeModule (copy)
			return CarouselRowShapeModule.automaticSize(p7)
		end
	})
	p4.whileAttached(function(p7)
		-- upvalues: Computed (copy), ImpressionsTagFunction (copy), Computed2 (copy), Signal3 (copy), reportInvalidItem (upval)
		p7.effect(function(p8)
			-- upvalues: Computed (upval), ImpressionsTagFunction (upval), Computed2 (upval), Signal3 (upval), reportInvalidItem (upval)
			local ComputedResult = Computed(p8)
			local ImpressionsTagResult = ImpressionsTagFunction(p8)
			
			for i, value in Computed2(p8) do
				local ReadFunction = Signal3(p8).read
				local IsEndingIndexAbove = nil
				
				if ReadFunction == nil then
					IsEndingIndexAbove = false
				else
					local v18 = ReadFunction(p8).window(p8)(p8)
					IsEndingIndexAbove = v18.startingIndex <= i and i <= v18.endingIndex
				end
				if IsEndingIndexAbove then
					reportInvalidItem(ComputedResult, ImpressionsTagResult, value, i)
				end
			end
		end)
	end)
	
	local function onScrollButtonEnter()
		-- upvalues: HoverCoordinatorModule (upval)
		HoverCoordinatorModule.get():reset()
	end
	
	local v18 = nil
	local v19 = nil
	
	local function sendScrollEvent(p8)
		-- upvalues: Computed (copy), v18 (ref), v19 (ref), CreateScrollReporterModule (upval), ImpressionsParentScrollingFrameRef (copy), CollectionAnalyticsDataRef (copy), SduiErrorsModule (upval)
		local ComputedResult = Computed(p8)
		
		if v18 == nil or v19 ~= ComputedResult then
			v19 = ComputedResult
			v18 = CreateScrollReporterModule({
				getScrollingFrame = function()
					-- upvalues: ImpressionsParentScrollingFrameRef (upval)
					return ImpressionsParentScrollingFrameRef.current
				end,
				eventContext = ComputedResult.appPage,
				getCollection = function()
					-- upvalues: CollectionAnalyticsDataRef (upval)
					return CollectionAnalyticsDataRef.current
				end,
				onInvalidDirection = function(p9, Message)
					-- upvalues: ComputedResult (copy), SduiErrorsModule (upval)
					ComputedResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidScrollDirection, { name = `{p9}`, message = Message }, ComputedResult.appPage)
				end
			})
			
			return v18
		else
			return v18
		end
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).collectionItemSize
	end
	
	local function forwardOnScrollToEnd()
		-- upvalues: p4 (copy)
		local OnScrollToEndFunction: () -> () = p4.peekInputs().onScrollToEnd
		
		if OnScrollToEndFunction then
			OnScrollToEndFunction()
		end
	end
	
	local Computed7 = SignalsModule.createComputed(function(p8)
		-- upvalues: p4 (copy), forwardOnScrollToEnd (copy)
		return if p4.inputs(p8).onScrollToEnd == nil then nil else forwardOnScrollToEnd
	end)
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).scrollThresholdFromEnd
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).numColumnsOverride
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).layoutOrder
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).scrollingEnabledOverride
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).numItemsToRenderOffScreen
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).enableHoverOverflow
	end
	
	local _ = function(p8)
		-- upvalues: p4 (copy)
		return p4.inputs(p8).testId
	end
	
	local Computed8 = SignalsModule.createComputed(function(p8)
		-- upvalues: Computed2 (copy), RealItemCountFunction (upval)
		local ComputedResult = Computed2(p8)
		local RealItemCountResult = RealItemCountFunction(ComputedResult)
		
		return if RealItemCountResult < #ComputedResult then RealItemCountResult else nil
	end)
	local Computed9 = SignalsModule.createComputed(function(p8)
		-- upvalues: IsAutoHeightFunction (copy), IsUniformFunction (copy), p4 (copy), Computed7 (copy), Computed8 (copy), Signal2 (copy), ImpressionsParentScrollingFrameRef (copy), Signal2_1 (copy), GetItemHeightFunction (copy), ItemRecordsModule (copy), itemIdentity (upval), onViewableItemsChanged (copy), CollectionImpressionRequestsModule (copy), onScrollButtonEnter (copy)
		local IsAutoHeight = IsAutoHeightFunction(p8)
		local IsUniform = IsUniformFunction(p8)
		
		return {
			collectionItemSize = p4.inputs(p8).collectionItemSize,
			onReachedThresholdFromEnd = Computed7(p8),
			realItemCount = Computed8(p8),
			thresholdFromEnd = p4.inputs(p8).scrollThresholdFromEnd,
			containerRef = Signal2,
			scrollingFrameRef = ImpressionsParentScrollingFrameRef,
			onScrollingFrameRefCallback = Signal2_1,
			getItemHeight = GetItemHeightFunction(p8),
			items = ItemRecordsModule.itemRecords(p8),
			itemIdentity = itemIdentity,
			columnCount = p4.inputs(p8).numColumnsOverride,
			onViewableItemsChanged = onViewableItemsChanged,
			onChangeCanvasPosition = CollectionImpressionRequestsModule.request,
			layoutOrder = p4.inputs(p8).layoutOrder,
			scrollingEnabledOverride = p4.inputs(p8).scrollingEnabledOverride,
			automaticSize = if IsAutoHeight or IsUniform then Enum.AutomaticSize.Y else nil,
			uniformItemHeight = IsUniform,
			onScrollButtonEnter = onScrollButtonEnter,
			offScreenItemCount = p4.inputs(p8).numItemsToRenderOffScreen,
			enableHoverOverflow = p4.inputs(p8).enableHoverOverflow,
			testId = p4.inputs(p8).testId or "--sdui-collection-carousel"
		}
	end)
	local CarouselImpressionsModule = CreateCarouselImpressionsModule(p4, {
		itemConfigs = Computed2,
		analytics = CollectionAnalyticsModule,
		requests = CollectionImpressionRequestsModule,
		scroller = Signal1
	})
	local Child = p4.createChild(CollectionCarouselModule.definition(), Computed9)
	Signal2_2({ read = Child })
	
	return {
		estimatedListHeight = CarouselRowShapeModule.createEstimate(Child),
		nodes = ItemRecordsModule.nodeByIdentity,
		impressionStamp = CarouselImpressionsModule.stamp,
		carousel = Child,
		children = function(p8)
			-- upvalues: p4 (copy)
			return p4.inputs(p8).children
		end,
		header = function(p8)
			-- upvalues: p4 (copy)
			return p4.inputs(p8).headerComponent
		end,
		focusNavActions = function(p8)
			-- upvalues: p4 (copy)
			return p4.inputs(p8).focusNavActionsComponent
		end,
		containerFrame = Signal,
		scrollingFrameRef = function()
			-- upvalues: ImpressionsParentScrollingFrameRef (copy)
			return ImpressionsParentScrollingFrameRef
		end,
		sendScrollEvent = sendScrollEvent,
		onScrollStart = function()
			-- upvalues: Computed (copy)
			local VideoPlaybackContext = Computed(false).videoPlaybackContext
			local ViewportVideoAutoplayController = if VideoPlaybackContext then VideoPlaybackContext.viewportVideoAutoplayController else nil
			
			if ViewportVideoAutoplayController then
				ViewportVideoAutoplayController:onScrollStart()
			end
		end,
		onScrollSettled = function(p8)
			-- upvalues: Computed (copy), ImpressionsParentScrollingFrameRef (copy)
			local VideoPlaybackContext = Computed(false).videoPlaybackContext
			local ViewportVideoAutoplayController = if VideoPlaybackContext then VideoPlaybackContext.viewportVideoAutoplayController else nil
			
			if ViewportVideoAutoplayController then
				ViewportVideoAutoplayController:onScrollSettled("X", p8, { current = ImpressionsParentScrollingFrameRef.current })
			end
		end
	}
end