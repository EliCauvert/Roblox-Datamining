local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetVerticalGapModule = require(Parent.CollectionLayout.getVerticalGap)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local RealItemCountFunction = require(Parent.SduiBuilder.SduiPlaceholderConfig).realItemCount
local SignalsModule = require(Parent.Signals)
local CreateCollectionAnalyticsModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionAnalytics)
local CreateSduiGridBandsModule = require(script.Parent.createSduiGridBands)
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local CreateGridImpressionsModule = require(script.Parent.createGridImpressions)
local CreateGridHeaderRowModule = require(script.Parent.createGridHeaderRow)
local CreateGridItemHeightModule = require(script.Parent.createGridItemHeight)
local CreateGridItemNodesModule = require(script.Parent.createGridItemNodes)
local CreateGridSpansModule = require(script.Parent.createGridSpans)
local GridRevealDefinitionModule = require(script.Parent.gridRevealDefinition)
local CreateRevealRowsModule = require(script.Parent.createRevealRows)
local t = {}

local function itemIdentity(_, p1): string
	return (tostring(p1))
end

return function(GridContext)
	-- upvalues: Parent (copy), SignalsModule (copy), t (copy), CreateCollectionAnalyticsModule (copy), GetRuntimeHostFunction (copy), CreateGridItemHeightModule (copy), GetStoreModule (copy), GetVerticalGapModule (copy), GetCompositionLayoutModule (copy), CreateCollectionImpressionRequestsModule (copy), CreateGridItemNodesModule (copy), RealItemCountFunction (copy), CreateGridSpansModule (copy), CreateGridHeaderRowModule (copy), HostFlagsModule (copy), CreateRevealRowsModule (copy), itemIdentity (copy), GridRevealDefinitionModule (copy), CreateGridImpressionsModule (copy), CreateSduiGridBandsModule (copy)
	local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
	
	local function sduiContext(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).sduiContext
	end
	
	local function analyticsContext(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).analyticsContext
	end
	
	local function _(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).items
	end
	
	local function startRow(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).startRow
	end
	
	local function index(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).index
	end
	
	local _ = function(p1)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p1).collectionItemSize
	end
	
	local t1 = {}
	
	local function Inherited(p1)
		-- upvalues: GridContext (copy), t1 (copy)
		return GridContext.inputs(p1).inherited or t1
	end
	
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: GridContext (copy), t (upval)
		local Items = GridContext.inputs(p1).items
		
		return if Items == nil then t else Items
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local function onContainerChanged(p1)
		-- upvalues: Signal2 (copy)
		Signal2(p1)
	end
	
	local v1 = nil
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	
	local _ = function(p1)
		-- upvalues: Signal1 (copy), v1 (ref)
		if Signal1(p1) then
			local Callback = v1
			
			return if Callback then Callback(p1) else nil
		else
			return nil
		end
	end
	
	local function itemsPerRow(p1)
		-- upvalues: Signal1 (copy), v1 (ref)
		local v2 = nil
		if Signal1(p1) then
			local Callback = v1
			v2 = if Callback then Callback(p1) else nil
		else
			v2 = nil
		end
		return if v2 then v2.itemsPerRow(p1) else 1
	end
	
	local function boundAsList(p1)
		-- upvalues: Signal1 (copy), v1 (ref)
		local v2 = nil
		if Signal1(p1) then
			local Callback = v1
			v2 = if Callback then Callback(p1) else nil
		else
			v2 = nil
		end
		return v2 ~= nil and v2.isDrawnAsList(p1)(p1)
	end
	
	local CollectionAnalyticsModule = CreateCollectionAnalyticsModule({
		whileAttached = GridContext.whileAttached,
		sduiContext = sduiContext,
		analyticsContext = analyticsContext,
		componentConfig = function(p1)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p1).componentConfig
		end,
		index = index,
		debugName = function(p1)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p1).debugName
		end,
		startRow = startRow,
		itemsPerRow = itemsPerRow,
		totalNumberOfItems = function(p1): number
			-- upvalues: Computed (copy)
			local Count = 0
			
			for _, value in Computed(p1) do
				if not value.isBlank then
					Count += 1
				end
			end
			return Count
		end,
		impressionsTagOverride = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).impressionsTag
		end,
		renders = function(p2)
			-- upvalues: GridContext (copy), Signal (copy), Signal1 (copy), v1 (ref)
			GridContext.inputs(p2)
			Signal(p2)
			local v2 = nil
			
			if Signal1(p2) then
				local Callback = v1
				v2 = if Callback then Callback(p2) else nil
			else
				v2 = nil
			end
			if v2 then
				local _ = v2.itemsPerRow(p2)
				
				return
			end
		end
	})
	local GridItemHeightModule = CreateGridItemHeightModule(GridContext, (GetRuntimeHostFunction().getDisplayStore()))
	local StoreModule = GetStoreModule()
	
	local function VerticalGap(p2)
		-- upvalues: GetVerticalGapModule (upval), StoreModule (copy)
		return GetVerticalGapModule(StoreModule.getTokens(p2))
	end
	
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local Config = nil
	
	local function cellGeometry(p2)
		-- upvalues: CompositionLayoutModule (copy), GetVerticalGapModule (upval), StoreModule (copy), Config (ref)
		local Gutter = CompositionLayoutModule.getLayout(p2).gutter
		local VerticalGapModule = GetVerticalGapModule(StoreModule.getTokens(p2))
		
		if Config == nil or Config.gutter ~= Gutter or Config.verticalGap ~= VerticalGapModule then
			Config = { gutter = Gutter, verticalGap = VerticalGapModule }
		end
		return Config
	end
	
	local function inWindow(p2, p3)
		-- upvalues: Signal1 (copy), v1 (ref)
		local v2 = nil
		if Signal1(p3) then
			local Callback = v1
			v2 = if Callback then Callback(p3) else nil
		else
			v2 = nil
		end
		return v2 ~= nil and v2.isItemBound(p3)(p2, p3)
	end
	
	local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(GridContext.whileAttached, function(p2)
		-- upvalues: GridContext (copy), t1 (copy)
		return (GridContext.inputs(p2).inherited or t1).impressionsRequest
	end)
	local GridItemNodesModule = CreateGridItemNodesModule(GridContext, {
		itemConfigs = Computed,
		attached = inWindow,
		inherited = Inherited,
		analytics = CollectionAnalyticsModule,
		verticalGap = VerticalGap
	})
	local ItemRecordsFunction = GridItemNodesModule.itemRecords
	local NodeOfFunction = GridItemNodesModule.nodeOf
	
	local _ = function(p2)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p2).layoutOrder
	end
	
	local _ = function(p2)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p2).testId
	end
	
	local function forwardOnReachedThresholdFromEnd()
		-- upvalues: GridContext (copy)
		local OnReachedThresholdFromEndFunction: () -> () = GridContext.peekInputs().onReachedThresholdFromEnd
		
		if OnReachedThresholdFromEndFunction then
			OnReachedThresholdFromEndFunction()
		end
	end
	
	local _ = function(p2)
		-- upvalues: GridContext (copy), forwardOnReachedThresholdFromEnd (copy)
		return if GridContext.inputs(p2).onReachedThresholdFromEnd == nil then nil else forwardOnReachedThresholdFromEnd
	end
	
	local _ = function(p2)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p2).thresholdRowsFromBottom
	end
	
	local _ = function(p2)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p2).maxNumRows
	end
	
	local _ = function(p2)
		-- upvalues: Computed (copy), RealItemCountFunction (upval)
		local ComputedResult = Computed(p2)
		local RealItemCountResult = RealItemCountFunction(ComputedResult)
		
		return if RealItemCountResult < #ComputedResult then RealItemCountResult else nil
	end
	
	local function headerNode(p2)
		-- upvalues: GridContext (copy)
		return GridContext.inputs(p2).headerComponent
	end
	
	local GridSpansModule = CreateGridSpansModule({ itemConfigs = Computed })
	local RowSpanOfFunction = GridSpansModule.rowSpanOf
	local SpanOf = GridSpansModule.spanOf
	
	local function isItemFocusable(p2): boolean
		-- upvalues: NodeOfFunction (copy)
		return NodeOfFunction(p2, false) ~= nil
	end
	
	local GridHeaderRowModule = CreateGridHeaderRowModule(headerNode)
	local Height = GridHeaderRowModule.height
	local Gap = GridHeaderRowModule.gap
	
	local _ = function()
		-- upvalues: HostFlagsModule (upval)
		return HostFlagsModule().FIntLuaAppGameGridRevealMoreButtonGapPx
	end
	
	local RevealRowsModule = CreateRevealRowsModule(GridContext)
	local Child = GridContext.createChild(CollectionGridModule.definition(), function(p2)
		-- upvalues: GridContext (copy), onContainerChanged (copy), GridItemHeightModule (copy), ItemRecordsFunction (copy), itemIdentity (upval), forwardOnReachedThresholdFromEnd (copy), Computed (copy), RealItemCountFunction (upval), RowSpanOfFunction (copy), isItemFocusable (copy), Height (copy), Gap (copy), HostFlagsModule (upval), RevealRowsModule (copy)
		local ComputedResult = Computed(p2)
		local RealItemCountResult = RealItemCountFunction(ComputedResult)
		
		return {
			collectionItemSize = GridContext.inputs(p2).collectionItemSize,
			containerRef = onContainerChanged,
			getItemHeight = GridItemHeightModule(p2),
			items = ItemRecordsFunction(p2),
			itemIdentity = itemIdentity,
			layoutOrder = GridContext.inputs(p2).layoutOrder,
			testId = GridContext.inputs(p2).testId or "--sdui-collection-grid",
			onReachedThresholdFromEnd = if GridContext.inputs(p2).onReachedThresholdFromEnd == nil then nil else forwardOnReachedThresholdFromEnd,
			realItemCount = if RealItemCountResult < #ComputedResult then RealItemCountResult else nil,
			thresholdRowsFromBottom = GridContext.inputs(p2).thresholdRowsFromBottom,
			maxRowCount = GridContext.inputs(p2).maxNumRows,
			getRowSpan = RowSpanOfFunction(p2),
			isItemFocusable = isItemFocusable,
			headerRowHeight = Height,
			headerRowGap = Gap,
			showMoreRowGap = HostFlagsModule().FIntLuaAppGameGridRevealMoreButtonGapPx,
			revealRows = RevealRowsModule.revealRows(p2)
		}
	end)
	v1 = Child
	Signal2_1(true)
	local config = {
		gridContext = GridContext,
		sources = {
			grid = Child,
			itemsPerRow = itemsPerRow,
			itemCount = function(p2): number
				-- upvalues: Computed (copy)
				return #Computed(p2)
			end,
			containerFrame = Signal
		},
		rows = RevealRowsModule
	}
	local OptionalChild = GridContext.createOptionalChild(GridRevealDefinitionModule, function(p2)
		-- upvalues: RevealRowsModule (copy), config (copy)
		return if RevealRowsModule.revealConfigured(p2) then config else nil
	end)
	
	local function revealMoreButton(p2)
		-- upvalues: OptionalChild (copy)
		local OptionalChildResult = OptionalChild(p2)
		
		return if OptionalChildResult == nil then nil else OptionalChildResult.revealMoreButton(p2)
	end
	
	local SduiGridBandsModule = CreateSduiGridBandsModule({
		grid = Child,
		nodeOf = NodeOfFunction,
		spanOf = SpanOf,
		cellGeometry = cellGeometry,
		stamp = CreateGridImpressionsModule(GridContext, {
			itemConfigs = Computed,
			containerFrame = Signal,
			boundAsList = boundAsList,
			grid = Child,
			inherited = Inherited,
			analytics = CollectionAnalyticsModule,
			requests = CollectionImpressionRequestsModule
		}).stamp
	})
	
	return {
		children = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).children
		end,
		rows = SignalsModule.createComputed(function(p2)
			-- upvalues: Child (copy), SduiGridBandsModule (copy), GridContext (copy), OptionalChild (copy)
			local ChildResult = Child(p2)
			
			if ChildResult == nil then
				return nil
			end
			local t = {}
			local t2 = {}
			
			for _, value in ChildResult.listRows(p2) do
				local View = nil
				if value.kind == "band" then
					View = {
						viewModel = nil,
						band = SduiGridBandsModule.recordOf(value, p2)
					}
				else
					local HeaderComponent = nil
					if value.kind == "header" then
						HeaderComponent = GridContext.inputs(p2).headerComponent
					else
						local OptionalChildResult = OptionalChild(p2)
						HeaderComponent = if OptionalChildResult == nil then nil else OptionalChildResult.revealMoreButton(p2)
					end
					View = if HeaderComponent then { band = nil, viewModel = HeaderComponent } else nil
				end
				if value.kind == "band" then
					t2[value.key] = true
				end
				if View ~= nil then
					t[#t + 1] = {
						key = value.key,
						kind = value.kind,
						estimatedHeight = value.estimatedHeight,
						gapBefore = value.gapBefore,
						view = View
					}
				end
			end
			SduiGridBandsModule.keep(t2)
			
			return t
		end),
		revealMoreButton = revealMoreButton,
		focusNavActions = function(p3)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p3).focusNavActionsComponent
		end,
		containerFrame = Signal,
		grid = Child
	}
end