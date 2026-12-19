local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

local function _(p1, p2, IsScrollingEnabled, ItemsPerRow)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p3): number
		-- upvalues: p1 (copy), p2 (copy), IsScrollingEnabled (copy), ItemsPerRow (copy)
		local v1: number = p1(p3)
		local Smallest = math.min(p2(p3) or v1, v1)
		
		if not IsScrollingEnabled(p3) then
			Smallest = math.min(ItemsPerRow(p3), Smallest)
		end
		return Smallest
	end)
end

local function createCanvasRestore(p1)
	-- upvalues: Parent (copy)
	local X = 0
	local v1 = require(Parent.PageRuntime.createScrollRestore)({
		getOffset = function()
			-- upvalues: X (ref)
			return X
		end,
		onScroll = function(ScrollFrame)
			-- upvalues: X (ref), p1 (copy)
			X = ScrollFrame.CanvasPosition.X
			local OnChangeCanvasPositionFunction: () -> () = p1.peekInputs().onChangeCanvasPosition
			
			if OnChangeCanvasPositionFunction then
				OnChangeCanvasPositionFunction()
			end
		end
	})
	p1.scope.onDispose(v1.dispose)
	
	return v1
end

local function createWindowState(Callback4, Callback1, Callback2, Callback3, Callback)
	-- upvalues: Parent1 (copy), SignalsModule (copy), TypedTutilsModule (copy)
	local CarouselWindowModule = require(Parent1.carouselWindow)
	
	local function windowed(p1)
		-- upvalues: CarouselWindowModule (copy), Callback1 (copy), Callback2 (copy), Callback3 (copy), Callback (copy)
		return CarouselWindowModule.isWindowed(Callback1(p1), Callback2(p1), Callback3(p1), Callback(p1))
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(1)
	
	local function renderCount(p1)
		-- upvalues: CarouselWindowModule (copy), Callback1 (copy), Callback2 (copy), Callback3 (copy), Callback (copy), Callback4 (copy)
		return if CarouselWindowModule.isWindowed(Callback1(p1), Callback2(p1), Callback3(p1), Callback(p1)) then CarouselWindowModule.getRenderCount(Callback3(p1), Callback(p1), Callback1(p1)) else math.min(Callback3(p1), Callback4(p1))
	end
	
	return {
		windowed = windowed,
		setWindowStart = Signal2,
		window = SignalsModule.createComputed(function(p1)
			-- upvalues: Signal (copy), Callback4 (copy), Callback3 (copy), renderCount (copy)
			local Smallest = math.min(Signal(p1), Callback4(p1))
			
			return {
				startingIndex = Smallest,
				endingIndex = math.max(0, (math.min(Callback3(p1), Smallest + renderCount(p1) - 1)))
			}
		end, TypedTutilsModule.shallowEqual),
		renderCount = renderCount,
		sizingItemCount = function(p1): number
			-- upvalues: Callback (copy), Callback3 (copy)
			return (math.max(Callback(p1), Callback3(p1)))
		end
	}
end

return function(p1)
	-- upvalues: Parent1 (copy), GetInputStoreModule (copy), SignalsModule (copy), GetCompositionLayoutModule (copy), CalculateItemWidthModule (copy), TypedTutilsModule (copy), createWindowState (copy), createCanvasRestore (copy)
	local CarouselPagingModule = require(Parent1.carouselPaging)
	local CarouselWindowModule = require(Parent1.carouselWindow)
	local CreateCollectionWidthModule = require(Parent1.createCollectionWidth)
	local CreateItemSourcesModule = require(Parent1.createItemSources)
	local HeaderChildModule = require(Parent1.headerChild)
	local HeaderMenuChildModule = require(Parent1.headerMenuChild)
	local ResolveCarouselPeekModule = require(Parent1.resolveCarouselPeek)
	local EndThresholdModule = require(Parent1.endThreshold)
	local ScrollButtonsModule = require(Parent1.scrollButtons)
	local InputStoreModule = GetInputStoreModule()
	
	local function items(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).items
	end
	
	local function subtitle(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).subtitle
	end
	
	local function hideSubtitleChevron(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hideSubtitleChevron
	end
	
	local function itemIdentity(p2, p3)
		-- upvalues: p1 (copy)
		return p1.peekInputs().itemIdentity(p2, p3)
	end
	
	local function getItemHeight(p2)
		-- upvalues: p1 (copy)
		return p1.peekInputs().getItemHeight(p2)
	end
	
	local function forwardViewableItemsChanged(p2, p3)
		-- upvalues: p1 (copy)
		local OnViewableItemsChangedFunction: (any, any) -> () = p1.peekInputs().onViewableItemsChanged
		
		if OnViewableItemsChangedFunction then
			OnViewableItemsChangedFunction(p2, p3)
		end
	end
	
	local function forwardReachedThresholdFromEnd()
		-- upvalues: p1 (copy)
		local OnReachedThresholdFromEndFunction: () -> () = p1.peekInputs().onReachedThresholdFromEnd
		
		if OnReachedThresholdFromEndFunction then
			OnReachedThresholdFromEndFunction()
		end
	end
	
	local function forwardActivateHeader(_)
		-- upvalues: p1 (copy)
		local OnActivateHeaderFunction: () -> () = p1.peekInputs().onActivateHeader
		
		if OnActivateHeaderFunction then
			OnActivateHeaderFunction()
		end
	end
	
	local function forwardActivateSubtitle(_)
		-- upvalues: p1 (copy)
		local OnActivateSubtitleFunction: () -> () = p1.peekInputs().onActivateSubtitle
		
		if OnActivateSubtitleFunction then
			OnActivateSubtitleFunction()
		end
	end
	
	local function forwardActivateInfoIcon(p2)
		-- upvalues: p1 (copy)
		local OnActivateInfoIconFunction: (any) -> () = p1.peekInputs().onActivateInfoIcon
		
		if OnActivateInfoIconFunction then
			OnActivateInfoIconFunction(p2)
		end
	end
	
	local function collectionItemSize(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).collectionItemSize
	end
	
	local CollectionWidthModule = CreateCollectionWidthModule(p1, {
		layoutStore = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutStore
		end,
		columnCount = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).columnCount
		end,
		collectionItemSize = collectionItemSize
	})
	local ContainerWidthFunction = CollectionWidthModule.containerWidth
	local ItemsPerRowFunction = CollectionWidthModule.itemsPerRow
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).scrollingEnabledOverride
	end
	
	local function offScreenItemCount(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).offScreenItemCount
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), forwardViewableItemsChanged (copy)
		return if p1.inputs(p2).onViewableItemsChanged == nil then nil else forwardViewableItemsChanged
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), forwardReachedThresholdFromEnd (copy)
		return if p1.inputs(p2).onReachedThresholdFromEnd == nil then nil else forwardReachedThresholdFromEnd
	end
	
	local function onActivateHeader(p2)
		-- upvalues: p1 (copy), forwardActivateHeader (copy)
		return if p1.inputs(p2).onActivateHeader == nil then nil else forwardActivateHeader
	end
	
	local function onActivateSubtitle(p2)
		-- upvalues: p1 (copy), forwardActivateSubtitle (copy)
		return if p1.inputs(p2).onActivateSubtitle == nil then nil else forwardActivateSubtitle
	end
	
	local function maxItemsToShow(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).maxItemsToShow
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hideHeaderButton
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).shouldShowScrollButtonsOverride
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).enableHoverOverflow
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).uniformItemHeight
	end
	
	local function isScrollingEnabled(p2)
		-- upvalues: p1 (copy)
		local ScrollingEnabledOverride = p1.inputs(p2).scrollingEnabledOverride
		
		return ScrollingEnabledOverride == nil or ScrollingEnabledOverride
	end
	
	local function itemCount(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).items.count
	end
	
	local Computed = SignalsModule.createComputed(function(p2): number
		-- upvalues: itemCount (copy), maxItemsToShow (copy), isScrollingEnabled (copy), ItemsPerRowFunction (copy)
		local v1: number = itemCount(p2)
		local Smallest = math.min(maxItemsToShow(p2) or v1, v1)
		
		if not isScrollingEnabled(p2) then
			Smallest = math.min(ItemsPerRowFunction(p2), Smallest)
		end
		return Smallest
	end)
	
	local function hideHeaderButton(p2): boolean
		-- upvalues: p1 (copy), InputStoreModule (copy)
		return p1.inputs(p2).items.count < 1 or (p1.inputs(p2).hideHeaderButton == true or InputStoreModule.getPreferredInput(p2) == "Directional")
	end
	
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: ScrollButtonsModule (copy), InputStoreModule (copy), p1 (copy)
		local ScrollingEnabledOverride = p1.inputs(p2).scrollingEnabledOverride
		
		return ScrollButtonsModule.shouldShow(InputStoreModule.getShowsHoverControls(p2), ScrollingEnabledOverride == nil or ScrollingEnabledOverride, p1.inputs(p2).shouldShowScrollButtonsOverride)
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local config = { current = nil }
	local GetLayoutFunction = GetCompositionLayoutModule().getLayout
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: GetLayoutFunction (copy), ResolveCarouselPeekModule (copy), CollectionWidthModule (copy), CalculateItemWidthModule (upval), ItemsPerRowFunction (copy), ContainerWidthFunction (copy), p1 (copy)
		local Layout = GetLayoutFunction(p2)
		local ResolveCarouselPeekModuleResult = ResolveCarouselPeekModule(CollectionWidthModule.itemsWidth(p2), p2)
		local ItemWidthModule = CalculateItemWidthModule(ItemsPerRowFunction(p2), Layout.gutter, 0, ContainerWidthFunction(p2), { carouselPeek = ResolveCarouselPeekModuleResult })
		
		return {
			gutter = Layout.gutter,
			carouselPeek = ResolveCarouselPeekModuleResult,
			itemSize = Vector2.new(ItemWidthModule, p1.inputs(p2).getItemHeight(ItemWidthModule))
		}
	end, TypedTutilsModule.shallowEqual)
	
	local function gutter(p2)
		-- upvalues: Computed2 (copy)
		return Computed2(p2).gutter
	end
	
	local function itemSize(p2)
		-- upvalues: Computed2 (copy)
		return Computed2(p2).itemSize
	end
	
	local _ = function()
		-- upvalues: Computed2 (copy)
		local ComputedResult = Computed2(false)
		
		return ComputedResult.itemSize.X + ComputedResult.gutter
	end
	
	local config1 = {
		frame = nil,
		itemCount = 0,
		columnCount = 0,
		canShowScrollButtons = false,
		spacePerItem = 0,
		scrollDurationSec = nil
	}
	local CarouselPagingModuleResult = CarouselPagingModule(function()
		-- upvalues: config1 (copy), Signal (copy), Computed (copy), ItemsPerRowFunction (copy), Computed1 (copy), Computed2 (copy)
		config1.frame = Signal(false)
		config1.itemCount = Computed(false)
		config1.columnCount = ItemsPerRowFunction(false)
		config1.canShowScrollButtons = Computed1(false)
		local ComputedResult = Computed2(false)
		config1.spacePerItem = ComputedResult.itemSize.X + ComputedResult.gutter
		
		return config1
	end)
	local WindowState = createWindowState(itemCount, offScreenItemCount, isScrollingEnabled, Computed, ItemsPerRowFunction)
	local WindowedFunction = WindowState.windowed
	local SetWindowStartFunction = WindowState.setWindowStart
	local WindowFunction = WindowState.window
	local RenderCountFunction = WindowState.renderCount
	local SizingItemCount = WindowState.sizingItemCount
	local CanvasRestore = createCanvasRestore(p1)
	local EndThresholdModuleResult = EndThresholdModule()
	p1.whileAttached(function(p2)
		-- upvalues: Computed (copy), ItemsPerRowFunction (copy), Computed1 (copy), Signal (copy), Computed2 (copy), CarouselPagingModuleResult (copy), WindowedFunction (copy), SetWindowStartFunction (copy), CarouselWindowModule (copy), p1 (copy), forwardReachedThresholdFromEnd (copy), EndThresholdModuleResult (copy), WindowFunction (copy), forwardViewableItemsChanged (copy)
		local Tbl = {}
		
		local function _(Key, p3)
			-- upvalues: Tbl (copy)
			local Entry: () -> () = Tbl[Key]
			
			if Entry then
				Entry()
			end
			Tbl[Key] = p3
		end
		
		p2.onDispose(function()
			-- upvalues: Tbl (copy)
			for i in table.clone(Tbl) do
				local Entry: () -> () = Tbl[i]
				
				if Entry then
					Entry()
				end
				Tbl[i] = nil
			end
		end)
		p2.effect(function(p3)
			-- upvalues: Computed (upval), ItemsPerRowFunction (upval), Computed1 (upval), Signal (upval), Computed2 (upval), CarouselPagingModuleResult (upval)
			Computed(p3)
			ItemsPerRowFunction(p3)
			Computed1(p3)
			Signal(p3)
			local _ = Computed2(p3).gutter
			CarouselPagingModuleResult.sync()
		end)
		p2.effect(function(p3)
			-- upvalues: Signal (upval), CarouselPagingModuleResult (upval), Tbl (copy)
			local SignalResult = Signal(p3)
			local AttachResult = if SignalResult == nil then nil else CarouselPagingModuleResult.attach(SignalResult)
			local PagingFunction: () -> () = Tbl.paging
			
			if PagingFunction then
				PagingFunction()
			end
			Tbl.paging = AttachResult
		end)
		p2.effect(function(p3)
			-- upvalues: Signal (upval), WindowedFunction (upval), ItemsPerRowFunction (upval), Computed (upval), SetWindowStartFunction (upval), CarouselWindowModule (upval), Computed2 (upval), Tbl (copy)
			local SignalResult = Signal(p3)
			local WindowedResult = WindowedFunction(p3)
			ItemsPerRowFunction(p3)
			Computed(p3)
			
			local function updateWindow()
				-- upvalues: WindowedResult (copy), SetWindowStartFunction (upval), SignalResult (copy), CarouselWindowModule (upval), Computed2 (upval)
				if not WindowedResult then
					SetWindowStartFunction(1)
					
					return
				end
				if SignalResult ~= nil then
					local GetWindowStartFunction = CarouselWindowModule.getWindowStart
					local X = SignalResult.CanvasPosition.X
					local ComputedResult = Computed2(false)
					SetWindowStartFunction(GetWindowStartFunction(X, ComputedResult.itemSize.X + ComputedResult.gutter, 0))
				end
			end
			
			if WindowedResult then
				if SignalResult ~= nil then
					local GetWindowStartFunction = CarouselWindowModule.getWindowStart
					local X = SignalResult.CanvasPosition.X
					local ComputedResult = Computed2(false)
					SetWindowStartFunction(GetWindowStartFunction(X, ComputedResult.itemSize.X + ComputedResult.gutter, 0))
				end
			else
				SetWindowStartFunction(1)
			end
			if WindowedResult and SignalResult ~= nil then
				local Connection = SignalResult:GetPropertyChangedSignal("CanvasPosition"):Connect(updateWindow)
				local Connection1 = SignalResult:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateWindow)
				
				local function Window()
					-- upvalues: Connection (copy), Connection1 (copy)
					Connection:Disconnect()
					Connection1:Disconnect()
				end
				
				local WindowFunction: () -> () = Tbl.window
				
				if WindowFunction then
					WindowFunction()
				end
				Tbl.window = Window
				
				return
			else
				local WindowFunction1: () -> () = Tbl.window
				
				if WindowFunction1 then
					WindowFunction1()
				end
				Tbl.window = nil
			end
		end)
		p2.effectOnChange(function(p3)
			-- upvalues: Signal (upval), p1 (upval), forwardReachedThresholdFromEnd (upval)
			local ScrollingEnabledOverride = p1.inputs(p3).scrollingEnabledOverride
			
			return Signal(p3), ScrollingEnabledOverride == nil or ScrollingEnabledOverride, p1.inputs(p3).thresholdFromEnd, if p1.inputs(p3).onReachedThresholdFromEnd == nil then nil else forwardReachedThresholdFromEnd, p1.inputs(p3).realItemCount
		end, function(p3, p4, p5, p6, p7)
			-- upvalues: Computed2 (upval), EndThresholdModuleResult (upval), Tbl (copy)
			if p4 and p3 ~= nil and p5 ~= nil and p6 ~= nil then
				local WatchResult = EndThresholdModuleResult.watch(p3, p5, p6, if p7 == nil then nil else function()
					-- upvalues: p7 (copy), Computed2 (upval)
					local ComputedResult = Computed2(false)
					
					return p7 * (ComputedResult.itemSize.X + ComputedResult.gutter)
				end)
				local ThresholdFunction: () -> () = Tbl.threshold
				
				if ThresholdFunction then
					ThresholdFunction()
				end
				Tbl.threshold = WatchResult
			else
				local ThresholdFunction1: () -> () = Tbl.threshold
				
				if ThresholdFunction1 then
					ThresholdFunction1()
				end
				Tbl.threshold = nil
			end
			return nil
		end)
		p2.effect(function(p3)
			-- upvalues: WindowFunction (upval), p1 (upval), forwardViewableItemsChanged (upval), Signal (upval)
			local WindowResult = WindowFunction(p3)
			local StartingIndex = WindowResult.startingIndex
			local EndingIndex = WindowResult.endingIndex
			local ForwardViewableItemsChanged: (any, any) -> () = if p1.inputs(p3).onViewableItemsChanged == nil then nil else forwardViewableItemsChanged
			
			if Signal(p3) ~= nil and ForwardViewableItemsChanged ~= nil then
				ForwardViewableItemsChanged(StartingIndex, EndingIndex)
			end
		end)
	end)
	local ItemInputs = p1.peekInputs().itemInputs
	local ItemSourcesModule = CreateItemSourcesModule(p1, {
		items = items,
		identity = itemIdentity,
		definition = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).itemDefinition
		end,
		inputs = if ItemInputs == nil then nil else function(p3, p4)
			-- upvalues: p1 (copy), ItemInputs (copy)
			return (p1.peekInputs().itemInputs or ItemInputs)(p3, p4)
		end,
		window = {
			first = function(p3)
				-- upvalues: WindowFunction (copy)
				return WindowFunction(p3).startingIndex
			end,
			last = function(p3)
				-- upvalues: WindowFunction (copy)
				return WindowFunction(p3).endingIndex
			end
		}
	})
	local Computed3 = SignalsModule.createComputed(function(p3)
		-- upvalues: WindowFunction (copy), RenderCountFunction (copy), ItemSourcesModule (copy)
		local WindowResult = WindowFunction(p3)
		
		return {
			startingIndex = WindowResult.startingIndex,
			endingIndex = WindowResult.endingIndex,
			renderCount = RenderCountFunction(p3),
			itemViewModels = ItemSourcesModule.itemViewModels(p3),
			itemRecords = ItemSourcesModule.itemRecords(p3)
		}
	end, TypedTutilsModule.shallowEqual)
	
	local function tooltipInfoText(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).tooltipInfoText
	end
	
	local HeaderChildModuleResult = HeaderChildModule(p1, {
		title = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).title
		end,
		hideHeaderButton = hideHeaderButton,
		subtitle = subtitle,
		infoText = tooltipInfoText,
		onActivateInfoIcon = function(p3)
			-- upvalues: p1 (copy), forwardActivateInfoIcon (copy)
			return if p1.inputs(p3).onActivateInfoIcon == nil then nil else forwardActivateInfoIcon
		end,
		onActivateSubtitle = onActivateSubtitle,
		onActivateHeader = onActivateHeader,
		hideSubtitleChevron = hideSubtitleChevron
	})
	
	return {
		testId = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).testId
		end,
		Position = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).position
		end,
		LayoutOrder = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).layoutOrder
		end,
		AutomaticSize = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).automaticSize
		end,
		containerRef = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).containerRef
		end,
		collectionItemSize = collectionItemSize,
		mountedItems = function()
			-- upvalues: Computed3 (copy)
			return Computed3
		end,
		window = function()
			-- upvalues: WindowFunction (copy)
			return WindowFunction
		end,
		getItemHeight = function()
			-- upvalues: getItemHeight (copy)
			return getItemHeight
		end,
		subtitle = subtitle,
		tooltipInfoText = tooltipInfoText,
		header = HeaderChildModuleResult,
		headerMenu = HeaderMenuChildModule(p1, p1.inputs, subtitle, HeaderChildModuleResult),
		hideSubtitleChevron = hideSubtitleChevron,
		enableHoverOverflow = function(p3): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p3).enableHoverOverflow == true
		end,
		uniformItemHeight = function(p3): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p3).uniformItemHeight == true
		end,
		hasHeaderAction = function(p3): boolean
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			return (if p1.inputs(p3).onActivateHeader == nil then nil else forwardActivateHeader) ~= nil
		end,
		hasSubtitleAction = function(p3): boolean
			-- upvalues: p1 (copy), forwardActivateSubtitle (copy)
			return (if p1.inputs(p3).onActivateSubtitle == nil then nil else forwardActivateSubtitle) ~= nil
		end,
		hideHeaderButton = hideHeaderButton,
		itemsPerRow = ItemsPerRowFunction,
		isScrollingEnabled = isScrollingEnabled,
		totalItemsOnCanvas = Computed,
		sizingItemCount = SizingItemCount,
		scrollerRef = function()
			-- upvalues: config (copy)
			return config
		end,
		scrollButtonsEnabled = Computed1,
		isLeftEnabled = CarouselPagingModuleResult.isLeftEnabled,
		isRightEnabled = CarouselPagingModuleResult.isRightEnabled,
		containerWidth = function()
			-- upvalues: ContainerWidthFunction (copy)
			return ContainerWidthFunction
		end,
		layout = function()
			-- upvalues: Computed2 (copy)
			return Computed2
		end,
		gutter = function()
			-- upvalues: gutter (copy)
			return gutter
		end,
		itemSize = function()
			-- upvalues: itemSize (copy)
			return itemSize
		end,
		onScrollingFrameChanged = function(Current)
			-- upvalues: CanvasRestore (copy), config (copy), Signal2 (copy), p1 (copy)
			CanvasRestore.attach(Current)
			config.current = Current
			Signal2(Current)
			local OnScrollingFrameRefCallbackFunction: (any) -> () = p1.peekInputs().onScrollingFrameRefCallback
			
			if OnScrollingFrameRefCallbackFunction then
				OnScrollingFrameRefCallbackFunction(Current)
			end
			local ScrollingFrameRef = p1.peekInputs().scrollingFrameRef
			
			if ScrollingFrameRef then
				ScrollingFrameRef.current = Current
			end
		end,
		onCanvasPositionChanged = CanvasRestore.onCanvasPositionChanged,
		onContainerSizeChanged = function(p3)
			-- upvalues: p1 (copy)
			local OnContainerSizeChangedFunction: (any) -> () = p1.peekInputs().onContainerSizeChanged
			
			if OnContainerSizeChangedFunction and p3.X > 0 then
				OnContainerSizeChangedFunction(p3)
			end
		end,
		onActivateHeader = function()
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			local ForwardActivateHeader: () -> () = if p1.inputs(false).onActivateHeader == nil then nil else forwardActivateHeader
			
			if ForwardActivateHeader then
				ForwardActivateHeader()
			end
		end,
		onActivateSubtitle = function()
			-- upvalues: p1 (copy), forwardActivateSubtitle (copy)
			local ForwardActivateSubtitle: () -> () = if p1.inputs(false).onActivateSubtitle == nil then nil else forwardActivateSubtitle
			
			if ForwardActivateSubtitle then
				ForwardActivateSubtitle()
			end
		end,
		onActivateInfoIcon = forwardActivateInfoIcon,
		onScrollButtonEnter = function()
			-- upvalues: p1 (copy)
			local OnScrollButtonEnterFunction: () -> () = p1.peekInputs().onScrollButtonEnter
			
			if OnScrollButtonEnterFunction then
				OnScrollButtonEnterFunction()
			end
		end,
		onScrollButtonLeave = function()
			-- upvalues: p1 (copy)
			local OnScrollButtonLeaveFunction: () -> () = p1.peekInputs().onScrollButtonLeave
			
			if OnScrollButtonLeaveFunction then
				OnScrollButtonLeaveFunction()
			end
		end,
		onScrollLeft = CarouselPagingModuleResult.scrollLeft,
		onScrollRight = CarouselPagingModuleResult.scrollRight
	}
end