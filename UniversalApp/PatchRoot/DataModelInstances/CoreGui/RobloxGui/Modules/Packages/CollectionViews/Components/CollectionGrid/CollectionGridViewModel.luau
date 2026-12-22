local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local ExpandGridRowsModule = require(Parent.CollectionLayout.expandGridRows)
local GetVerticalGapModule = require(Parent.CollectionLayout.getVerticalGap)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent.DesignTokens.getStore)
local CreateGridBandsModule = require(script.Parent.createGridBands)
local IsEndReachedModule = require(Parent.PageRuntime.isEndReached)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _(p1, p2): number
	return (math.max(p1 * p2, 1))
end

local _ = function(Callback, p1)
	local CallbackResult = Callback(p1)
	
	return if CallbackResult then CallbackResult(p1) else nil
end

local function createRowCounts(Callback, Callback1, Callback2, Callback3, Callback4)
	return function(p1): number
		-- upvalues: Callback (copy), Callback1 (copy), Callback2 (copy)
		return (math.min(math.ceil(Callback(p1).count / Callback1(p1)), Callback2(p1) or 1e999))
	end, function(p1): number
		-- upvalues: Callback (copy), Callback1 (copy), Callback2 (copy), Callback3 (copy), Callback4 (copy)
		local Smallest = math.min(math.ceil(Callback(p1).count / Callback1(p1)), Callback2(p1) or 1e999)
		local CallbackResult = Callback3(p1)
		
		if CallbackResult == nil then
			return Smallest
		else
			local CallbackResult1 = Callback4(p1)
			
			return (math.min(if CallbackResult1.key == CallbackResult.resetKey then CallbackResult1.rows else CallbackResult.initialRows, Smallest))
		end
	end, function(p1): boolean
		-- upvalues: Callback3 (copy), Callback (copy), Callback1 (copy), Callback2 (copy), Callback4 (copy)
		local IsSmallestAbove = false
		
		if Callback3(p1) ~= nil then
			local Smallest = math.min(math.ceil(Callback(p1).count / Callback1(p1)), Callback2(p1) or 1e999)
			local CallbackResult = Callback3(p1)
			local Smallest1 = nil
			
			if CallbackResult == nil then
				Smallest1 = Smallest
			else
				local CallbackResult1 = Callback4(p1)
				Smallest1 = math.min(if CallbackResult1.key == CallbackResult.resetKey then CallbackResult1.rows else CallbackResult.initialRows, Smallest)
			end
			IsSmallestAbove = Smallest1 < math.min(math.ceil(Callback(p1).count / Callback1(p1)), Callback2(p1) or 1e999)
		end
		return IsSmallestAbove
	end
end

local _ = function(p1, p2, p3, ItemsPerRow, p4)
	-- upvalues: GetVerticalGapModule (copy), CalculateItemWidthModule (copy)
	local v1 = nil
	
	return function(p5)
		-- upvalues: p2 (copy), GetVerticalGapModule (upval), p3 (copy), CalculateItemWidthModule (upval), ItemsPerRow (copy), p4 (copy), p1 (copy), v1 (ref)
		local Gutter = p2.getLayout(p5).gutter
		local RowGap = GetVerticalGapModule(p3.getTokens(p5))
		local ItemWidth = CalculateItemWidthModule(ItemsPerRow(p5), Gutter, 0, p4(p5), { carouselPeek = 0 })
		local ItemHeight = p1.inputs(p5).getItemHeight(ItemWidth)
		local v2 = v1
		
		if v2 == nil or v2.itemWidth ~= ItemWidth or v2.itemHeight ~= ItemHeight or v2.gutter ~= Gutter or v2.rowGap ~= RowGap then
			local config = {
				itemWidth = ItemWidth,
				itemHeight = ItemHeight,
				gutter = Gutter,
				rowGap = RowGap
			}
			v1 = config
			
			return config
		else
			return v2
		end
	end
end

return function(p1)
	-- upvalues: Parent (copy), Parent1 (copy), GetInputStoreModule (copy), SignalsModule (copy), createRowCounts (copy), GetRuntimeHostFunction (copy), GetStoreModule (copy), GetVerticalGapModule (copy), CalculateItemWidthModule (copy), HeightFunction (copy), ExpandGridRowsModule (copy), SignalsExperimentalModule (copy), IsEndReachedModule (copy), CreateGridBandsModule (copy)
	local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
	local CreateBandMountsModule = require(Parent1.createBandMounts)
	local CreateCollectionWidthModule = require(Parent1.createCollectionWidth)
	local CreateItemSourcesModule = require(Parent1.createItemSources)
	local HeaderChildModule = require(Parent1.headerChild)
	local HeaderMenuChildModule = require(Parent1.headerMenuChild)
	local InputStoreModule = GetInputStoreModule()
	
	local function items(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).items
	end
	
	local function subtitle(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).subtitle
	end
	
	local function headerTag(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).headerTag
	end
	
	local function itemIdentity(p2, p3)
		-- upvalues: p1 (copy)
		return p1.peekInputs().itemIdentity(p2, p3)
	end
	
	local function getItemHeight(p2)
		-- upvalues: p1 (copy)
		return p1.peekInputs().getItemHeight(p2)
	end
	
	local function forwardActivateHeader(_)
		-- upvalues: p1 (copy)
		local OnActivateHeaderFunction: () -> () = p1.peekInputs().onActivateHeader
		
		if OnActivateHeaderFunction then
			OnActivateHeaderFunction()
		end
	end
	
	local function forwardActivateInfoIcon(p2)
		-- upvalues: p1 (copy)
		local OnActivateInfoIconFunction: (any) -> () = p1.peekInputs().onActivateInfoIcon
		
		if OnActivateInfoIconFunction then
			OnActivateInfoIconFunction(p2)
		end
	end
	
	local function forwardReachedThresholdFromEnd()
		-- upvalues: p1 (copy)
		local OnReachedThresholdFromEndFunction: () -> () = p1.peekInputs().onReachedThresholdFromEnd
		
		if OnReachedThresholdFromEndFunction then
			OnReachedThresholdFromEndFunction()
		end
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
		collectionItemSize = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).collectionItemSize
		end
	})
	local ContainerWidthFunction = CollectionWidthModule.containerWidth
	local ItemsPerRowFunction = CollectionWidthModule.itemsPerRow
	
	local function onActivateHeader(p2)
		-- upvalues: p1 (copy), forwardActivateHeader (copy)
		return if p1.inputs(p2).onActivateHeader == nil then nil else forwardActivateHeader
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hideHeaderButton
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).thresholdRowsFromBottom
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), forwardReachedThresholdFromEnd (copy)
		return if p1.inputs(p2).onReachedThresholdFromEnd == nil then nil else forwardReachedThresholdFromEnd
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).realItemCount
	end
	
	local function revealRows(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).revealRows
	end
	
	local Signal, Signal2 = SignalsModule.createSignal({ key = nil, rows = 0 })
	local RowCounts, RowCounts2, RowCounts3 = createRowCounts(items, ItemsPerRowFunction, function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).maxRowCount
	end, revealRows, Signal)
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).thresholdRowsFromBottom or 0
	end
	
	local function hideHeaderButton(p2): boolean
		-- upvalues: p1 (copy), InputStoreModule (copy)
		return p1.inputs(p2).items.count < 1 or (p1.inputs(p2).hideHeaderButton == true or InputStoreModule.getPreferredInput(p2) == "Directional")
	end
	
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	local v1 = require(Parent.AppComposition.getCompositionLayout)()
	local v2 = nil
	
	local function Geometry(p2)
		-- upvalues: v1 (copy), GetVerticalGapModule (upval), StoreModule (copy), CalculateItemWidthModule (upval), ItemsPerRowFunction (copy), ContainerWidthFunction (copy), p1 (copy), v2 (ref)
		local Gutter = v1.getLayout(p2).gutter
		local RowGap = GetVerticalGapModule(StoreModule.getTokens(p2))
		local ItemWidth = CalculateItemWidthModule(ItemsPerRowFunction(p2), Gutter, 0, ContainerWidthFunction(p2), { carouselPeek = 0 })
		local ItemHeight = p1.inputs(p2).getItemHeight(ItemWidth)
		local v3 = v2
		
		if v3 == nil or v3.itemWidth ~= ItemWidth or v3.itemHeight ~= ItemHeight or v3.gutter ~= Gutter or v3.rowGap ~= RowGap then
			local config = {
				itemWidth = ItemWidth,
				itemHeight = ItemHeight,
				gutter = Gutter,
				rowGap = RowGap
			}
			v2 = config
			
			return config
		else
			return v3
		end
	end
	
	local function forwardGetRowSpan(p2)
		-- upvalues: p1 (copy)
		local GetRowSpanFunction = p1.peekInputs().getRowSpan
		
		return if GetRowSpanFunction then GetRowSpanFunction(p2) else 1
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), forwardGetRowSpan (copy)
		return if p1.inputs(p2).getRowSpan == nil then nil else forwardGetRowSpan
	end
	
	local function headerRowHeight(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).headerRowHeight
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).showMoreRowHeight
	end
	
	local function v69(p2)
		-- upvalues: StoreModule (copy), HeightFunction (upval), DisplayStore (copy)
		local Tokens = StoreModule.getTokens(p2)
		
		return HeightFunction(Tokens.Typography.BodyMedium, 1, DisplayStore.getTextSizeOffset(p2)) + 2 * Tokens.Padding.Small
	end
	
	local function v70(p2)
		-- upvalues: p1 (copy), v69 (copy)
		return p1.inputs(p2).showMoreRowHeight or v69
	end
	
	local function headerRowGap(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).headerRowGap
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).showMoreRowGap
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), ItemsPerRowFunction (copy), forwardGetRowSpan (copy), RowCounts (copy), Geometry (copy), ExpandGridRowsModule (upval), RowCounts2 (copy), headerRowHeight (copy), v70 (copy), v69 (copy), headerRowGap (copy)
		local Items = p1.inputs(p2).items
		local ItemsPerRowResult = ItemsPerRowFunction(p2)
		local ForwardGetRowSpan = if p1.inputs(p2).getRowSpan == nil then nil else forwardGetRowSpan
		local Layout = {}
		
		for i = 1, RowCounts(p2) do
			local t = {}
			
			for i1 = 1, ItemsPerRowResult do
				local NewI = (i - 1) * ItemsPerRowResult + i1
				
				if NewI <= Items.count then
					t[i1] = NewI
				end
			end
			Layout[i] = t
		end
		local GeometryResult = Geometry(p2)
		local HeaderRowHeightFunction = p1.inputs(p2).headerRowHeight
		local config = {
			key = "grid",
			layout = Layout,
			getRowSpan = function(p3)
				-- upvalues: ForwardGetRowSpan (copy)
				return if ForwardGetRowSpan then ForwardGetRowSpan(p3) else 1
			end,
			displayedRowCount = RowCounts2(p2),
			rowHeight = GeometryResult.itemHeight,
			verticalGap = GeometryResult.rowGap,
			headerHeight = if HeaderRowHeightFunction then HeaderRowHeightFunction(p2) else nil
		}
		local ShowMoreRowHeightResult = nil
		
		if p1.inputs(p2).revealRows == nil then
			ShowMoreRowHeightResult = nil
		else
			local ShowMoreRowHeight = p1.inputs(p2).showMoreRowHeight or v69
			ShowMoreRowHeightResult = if ShowMoreRowHeight then ShowMoreRowHeight(p2) else nil
		end
		config.showMoreHeight = ShowMoreRowHeightResult
		local HeaderRowGapFunction = p1.inputs(p2).headerRowGap
		config.headerGap = if HeaderRowGapFunction then HeaderRowGapFunction(p2) else nil
		config.showMoreGap = p1.inputs(p2).showMoreRowGap
		
		return ExpandGridRowsModule(config)
	end)
	local BandMountsModule = CreateBandMountsModule({ listRows = Computed, itemsPerRow = ItemsPerRowFunction })
	local MountBand = BandMountsModule.mountBand
	local HasBoundBands = BandMountsModule.hasBoundBands
	local IsDrawnAsList = BandMountsModule.isDrawnAsList
	local BoundBandsChanges = BandMountsModule.boundBandsChanges
	local IsBandBound = BandMountsModule.isBandBound
	local IsItemBound = BandMountsModule.isItemBound
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	local function focusTarget(p3)
		-- upvalues: Signal1 (copy)
		local SignalResult = Signal1(p3)
		
		return if SignalResult then SignalResult.key else nil
	end
	
	local function focusTargetIndex(p3)
		-- upvalues: Signal1 (copy)
		local SignalResult = Signal1(p3)
		
		return if SignalResult then SignalResult.index else nil
	end
	
	local function clearFocusTarget()
		-- upvalues: Signal2_1 (copy)
		Signal2_1(nil)
	end
	
	local function revealMore(p3)
		-- upvalues: p1 (copy), RowCounts2 (copy), RowCounts (copy), SignalsExperimentalModule (upval), Signal2 (copy), ItemsPerRowFunction (copy), Signal2_1 (copy)
		local RevealRows = p1.inputs(false).revealRows
		
		if RevealRows == nil then
			return nil
		else
			local RowCountsResult = RowCounts2(false)
			local Smallest = math.min(RowCountsResult + RevealRows.rowsPerReveal, RowCounts(false))
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), RevealRows (copy), Smallest (copy), p3 (copy), RowCountsResult (copy), p1 (upval), ItemsPerRowFunction (upval), Signal2_1 (upval)
				Signal2({ key = RevealRows.resetKey, rows = Smallest })
				
				if p3 and RowCountsResult < Smallest then
					local Items = p1.inputs(false).items
					local IsItemFocusable = p1.peekInputs().isItemFocusable
					local Largest = math.max(RowCountsResult * ItemsPerRowFunction(false), 1)
					while IsItemFocusable ~= nil and (Largest >= 1 and not IsItemFocusable(Largest)) do
						Largest -= 1
					end
					Signal2_1(if Largest >= 1 then {
						key = p1.peekInputs().itemIdentity(Items.at(Largest), Largest),
						index = Largest
					} else nil)
				end
			end)
			
			return { previous = RowCountsResult, new = Smallest }
		end
	end
	
	local v3 = nil
	local ScrollStore = if p1.page then p1.page.scrollStore else nil
	
	if ScrollStore ~= nil then
		p1.whileAttached(function(p4)
			-- upvalues: p1 (copy), forwardReachedThresholdFromEnd (copy), v3 (ref), ScrollStore (copy), Geometry (copy), RowCounts2 (copy), ItemsPerRowFunction (copy), IsEndReachedModule (upval)
			p4.effect(function(p5)
				-- upvalues: p1 (upval), forwardReachedThresholdFromEnd (upval), v3 (upval), ScrollStore (upval), Geometry (upval), RowCounts2 (upval), ItemsPerRowFunction (upval), IsEndReachedModule (upval)
				local Items = p1.inputs(p5).items
				local ForwardReachedThresholdFromEnd: () -> () = if p1.inputs(p5).onReachedThresholdFromEnd == nil then nil else forwardReachedThresholdFromEnd
				local v4 = v3
				
				if ForwardReachedThresholdFromEnd == nil or v4 ~= nil and v4.items == Items then return end
				if not ScrollStore.getIsContentSettled(p5) then return end
				local GeometryResult = Geometry(p5)
				local NewItemHeight = GeometryResult.itemHeight + GeometryResult.rowGap
				local ContentHeight = ScrollStore.getContentHeight(p5)
				local RealItemCount = p1.inputs(p5).realItemCount
				local v5 = nil
				
				if RealItemCount ~= nil then
					local RowCountsResultDelta = RowCounts2(p5) - math.ceil(RealItemCount / ItemsPerRowFunction(p5))
					
					if RowCountsResultDelta > 0 then
						v5 = ContentHeight - RowCountsResultDelta * NewItemHeight
					end
				end
				local RowCountsResult = RowCounts2(p5)
				
				if v4 ~= nil and v4.rows ~= RowCountsResult and v4.contentAt == ContentHeight then return end
				if IsEndReachedModule(ScrollStore.getCanvasPosition(p5), ScrollStore.getViewportHeight(p5), ContentHeight, (p1.inputs(p5).thresholdRowsFromBottom or 0) * NewItemHeight, v5) then
					v3 = {
						items = Items,
						rows = RowCountsResult,
						contentAt = ContentHeight
					}
					ForwardReachedThresholdFromEnd()
				end
			end)
		end)
	end
	local ItemInputs = p1.peekInputs().itemInputs
	local ItemSourcesModule = CreateItemSourcesModule(p1, {
		isEager = true,
		items = function(p4)
			-- upvalues: p1 (copy), RowCounts2 (copy), ItemsPerRowFunction (copy)
			local Items = p1.inputs(p4).items
			local ScaledRowCountsResult = RowCounts2(p4) * ItemsPerRowFunction(p4)
			
			return if Items.count <= ScaledRowCountsResult then Items else { count = ScaledRowCountsResult, at = Items.at }
		end,
		identity = itemIdentity,
		definition = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).itemDefinition
		end,
		inputs = if ItemInputs == nil then nil else function(p4, p5)
			-- upvalues: p1 (copy), ItemInputs (copy)
			return (p1.peekInputs().itemInputs or ItemInputs)(p4, p5)
		end,
		bound = BandMountsModule.bound
	})
	
	local function tooltipInfoText(p4)
		-- upvalues: p1 (copy)
		return p1.inputs(p4).tooltipInfoText
	end
	
	local GridBandsModule = CreateGridBandsModule({
		geometry = Geometry,
		itemsPerRow = ItemsPerRowFunction,
		cellOf = function(p4, p5)
			-- upvalues: ItemSourcesModule (copy)
			return ItemSourcesModule.itemViewModels(p5)[p4]
		end,
		focusTargetIndex = focusTargetIndex,
		onMountBand = MountBand,
		onFocusTargetTaken = clearFocusTarget
	})
	
	return {
		testId = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).testId
		end,
		Position = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).position
		end,
		LayoutOrder = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).layoutOrder
		end,
		ZIndex = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).zIndex
		end,
		containerRef = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).containerRef
		end,
		getItemHeight = function()
			-- upvalues: getItemHeight (copy)
			return getItemHeight
		end,
		subtitle = subtitle,
		tooltipInfoText = tooltipInfoText,
		header = HeaderChildModule(p1, {
			hideHeaderButton = hideHeaderButton,
			subtitle = subtitle,
			infoText = tooltipInfoText,
			onActivateInfoIcon = function(p4)
				-- upvalues: p1 (copy), forwardActivateInfoIcon (copy)
				return if p1.inputs(p4).onActivateInfoIcon == nil then nil else forwardActivateInfoIcon
			end,
			onActivateSubtitle = function()
				return nil
			end,
			onActivateHeader = onActivateHeader,
			tag = headerTag
		}),
		headerMenu = HeaderMenuChildModule(p1, p1.inputs, subtitle, nil),
		headerTag = headerTag,
		hasHeaderAction = function(p4): boolean
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			return (if p1.inputs(p4).onActivateHeader == nil then nil else forwardActivateHeader) ~= nil
		end,
		hideHeaderButton = hideHeaderButton,
		itemsPerRow = ItemsPerRowFunction,
		containerWidth = function()
			-- upvalues: ContainerWidthFunction (copy)
			return ContainerWidthFunction
		end,
		highestPossibleRow = RowCounts2,
		itemViewModels = ItemSourcesModule.itemViewModels,
		itemRecords = ItemSourcesModule.itemRecords,
		listRows = Computed,
		onMountBand = MountBand,
		bands = SignalsModule.createComputed(function(p4)
			-- upvalues: Computed (copy), GridBandsModule (copy)
			local RecordOfResults = {}
			local t = {}
			
			for _, value in Computed(p4) do
				if value.kind == "band" then
					RecordOfResults[value.key] = GridBandsModule.recordOf(value, p4)
					t[value.key] = true
				end
			end
			GridBandsModule.keep(t)
			
			return RecordOfResults
		end),
		showMoreText = GetLocalizationStoreFunction().getText("CommonUI.Controls.Action.ShowMore"),
		isBandBound = IsBandBound,
		isItemBound = IsItemBound,
		geometry = Geometry,
		hasBoundBands = HasBoundBands,
		isDrawnAsList = IsDrawnAsList,
		boundBandsChanges = BoundBandsChanges,
		totalRowCount = RowCounts,
		shownRowCount = RowCounts2,
		hasMoreRows = RowCounts3,
		focusTarget = focusTarget,
		focusTargetIndex = focusTargetIndex,
		onFocusTargetTaken = clearFocusTarget,
		onRevealMore = revealMore,
		onContainerSizeChanged = function(p5)
			-- upvalues: p1 (copy)
			local OnContainerSizeChangedFunction: (any) -> () = p1.peekInputs().onContainerSizeChanged
			
			if OnContainerSizeChangedFunction then
				OnContainerSizeChangedFunction(p5)
			end
		end,
		onActivateHeader = function()
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			local ForwardActivateHeader: () -> () = if p1.inputs(false).onActivateHeader == nil then nil else forwardActivateHeader
			
			if ForwardActivateHeader then
				ForwardActivateHeader()
			end
		end,
		onActivateInfoIcon = forwardActivateInfoIcon
	}
end