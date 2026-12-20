local Parent = script:FindFirstAncestor("Components").Parent.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local SignalsModule = require(Parent.Signals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CreateCollectionAnalyticsModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionAnalytics)
local CreateScrollReporterModule = require(Parent.ScrollTelemetry.createScrollReporter)
local CreateCollectionImpressionSenderModule = require(Parent.ServerConfiguredEvents.Collections.createCollectionImpressionSender)
local SduiVariableItemWidthCarouselImpressionSurfaceModule = require(script.Parent.Generated.SduiVariableItemWidthCarouselImpressionSurface)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)
local t = {}
local t1 = {}

local function _(p1)
	-- upvalues: FindAnalyticsFieldModule (copy), t (copy)
	return FindAnalyticsFieldModule("componentType", p1.analyticsData or t) or p1.componentType
end

local function reportInvalidItem(SduiContext, Name, p1, Index)
	-- upvalues: SduiErrorsModule (copy), FindAnalyticsFieldModule (copy), t (copy)
	if not p1 then
		SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilItem, {
			componentType = "VariableItemWidthCarousel",
			name = Name,
			message = `Nil item in VariableItemWidthCarousel.renderItem at index {Index}`
		}, SduiContext.appPage)
		
		return
	end
	if (FindAnalyticsFieldModule("componentType", p1.analyticsData or t) or p1.componentType) == nil then
		SduiContext.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.NilComponentType, {
			componentType = "VariableItemWidthCarousel",
			name = Name,
			message = `Nil componentType in VariableItemWidthCarousel.renderItem at index {Index}`
		}, SduiContext.appPage)
	end
end

local _ = function(p1)
	-- upvalues: SignalsModule (copy)
	local v1 = nil
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil
	
	return SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), v1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref)
		local SduiContextResult = p1.sduiContext(p2)
		local SelectionOrderBaseResult = p1.selectionOrderBase(p2)
		local InheritedResult = p1.inherited(p2)
		local ItemConfigsResult = p1.itemConfigs(p2)
		local v6 = v1
		
		if v6 == nil or v2 ~= SduiContextResult or v3 ~= SelectionOrderBaseResult or v4 ~= InheritedResult or v5 ~= ItemConfigsResult then
			local ItemConfigsResult1 = if v6 == nil or v5 ~= ItemConfigsResult then ItemConfigsResult else table.clone(ItemConfigsResult)
			v1 = ItemConfigsResult1
			v2 = SduiContextResult
			v3 = SelectionOrderBaseResult
			v4 = InheritedResult
			v5 = ItemConfigsResult
			
			return ItemConfigsResult1
		else
			return v6
		end
	end)
end

local function itemIdentity(_, p1): string
	return (tostring(p1))
end

local function createAnalytics(p1, SduiContext, StartRow, ItemsPerRow)
	-- upvalues: CreateCollectionAnalyticsModule (copy)
	return CreateCollectionAnalyticsModule({
		defaultComponentType = "VariableItemWidthCarousel",
		whileAttached = p1.whileAttached,
		sduiContext = SduiContext,
		analyticsContext = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).analyticsContext
		end,
		componentConfig = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).componentConfig
		end,
		index = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).index
		end,
		debugName = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).debugName
		end,
		startRow = StartRow,
		itemsPerRow = ItemsPerRow,
		totalNumberOfItems = ItemsPerRow,
		renders = function(p2)
			-- upvalues: p1 (copy)
			p1.inputs(p2)
		end
	})
end

return function(p1)
	-- upvalues: Parent (copy), SignalsModule (copy), t1 (copy), GetStoreModule (copy), createAnalytics (copy), CreateCollectionImpressionRequestsModule (copy), CreateScrollReporterModule (copy), SduiErrorsModule (copy), FindAnalyticsFieldModule (copy), t (copy), reportInvalidItem (copy), DeclaresFocusModule (copy), ItemListOfModule (copy), itemIdentity (copy), HostFlagsModule (copy), AttachComponentImpressionsModule (copy), SduiVariableItemWidthCarouselImpressionSurfaceModule (copy), CreateCollectionImpressionSenderModule (copy)
	local DefinitionResult = require(Parent.CollectionViews.Components.VariableItemWidthCarousel).definition()
	local ChildNodesFunction = require(Parent.SduiRenderer.createSduiNode).childNodes
	
	local function sduiContext(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end
	
	local function startRow(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).startRow
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).items
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).itemTags
	end
	
	local function selectionOrderBase(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).selectionOrderBase
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).shouldUseFrameBoundsForImpressions
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).respectClipAncestors
	end
	
	local function impressionEventName(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).impressionEventName
	end
	
	local function skipItemImpressionsLog(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).skipItemImpressionsLog
	end
	
	local t2 = {}
	
	local function inherited(p2)
		-- upvalues: p1 (copy), t2 (copy)
		return p1.inputs(p2).inherited or t2
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), t1 (upval)
		return p1.inputs(p2).items or t1
	end)
	
	local function totalNumberOfItems(p2): number
		-- upvalues: Computed (copy)
		return #Computed(p2)
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).itemHeight
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).itemPadding
	end
	
	local StoreModule = GetStoreModule()
	
	local function itemHeight(p2)
		-- upvalues: p1 (copy), StoreModule (copy)
		return p1.inputs(p2).itemHeight or StoreModule.getTokens(p2).Size.Size_800
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), StoreModule (copy)
		return p1.inputs(p2).itemPadding or StoreModule.getTokens(p2).Padding.XSmall
	end
	
	local t3 = {}
	local Analytics = createAnalytics(p1, sduiContext, startRow, totalNumberOfItems)
	local ImpressionsTagFunction = Analytics.impressionsTag
	local CollectionAnalyticsDataRef = Analytics.collectionAnalyticsDataRef
	local ScrollingFrameRef = { current = nil }
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(p1.whileAttached, function(p2)
		-- upvalues: p1 (copy), t2 (copy)
		return (p1.inputs(p2).inherited or t2).impressionsRequest
	end)
	
	local function onCanvasPositionChanged(_)
		-- upvalues: CollectionImpressionRequestsModule (copy)
		CollectionImpressionRequestsModule.request()
	end
	
	local _ = function(Key, p2)
		-- upvalues: t3 (copy)
		t3[Key] = p2
	end
	
	local function calculateItemWidth(p2)
		-- upvalues: t3 (copy)
		local Entry = t3[p2]
		
		return if Entry then Entry.AbsoluteSize.X else 0
	end
	
	local v1 = nil
	local SduiContext = nil
	
	local function sendScrollEvent(p2)
		-- upvalues: p1 (copy), v1 (ref), SduiContext (ref), CreateScrollReporterModule (upval), ScrollingFrameRef (copy), CollectionAnalyticsDataRef (copy), SduiErrorsModule (upval)
		local SduiContext1 = p1.inputs(p2).sduiContext
		
		if v1 == nil or SduiContext ~= SduiContext1 then
			SduiContext = SduiContext1
			v1 = CreateScrollReporterModule({
				getScrollingFrame = function()
					-- upvalues: ScrollingFrameRef (upval)
					return ScrollingFrameRef.current
				end,
				eventContext = SduiContext1.appPage,
				getCollection = function()
					-- upvalues: CollectionAnalyticsDataRef (upval)
					return CollectionAnalyticsDataRef.current
				end,
				onInvalidDirection = function(p3, Message)
					-- upvalues: SduiContext1 (copy), SduiErrorsModule (upval)
					SduiContext1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.InvalidScrollDirection, { name = `{p3}`, message = Message }, SduiContext1.appPage)
				end
			})
			
			return v1
		else
			return v1
		end
	end
	
	local config = {
		sduiContext = sduiContext,
		selectionOrderBase = selectionOrderBase,
		inherited = inherited,
		itemConfigs = Computed
	}
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil
	local v6 = nil
	local ChildNodesResult, ChildNodesResult2 = ChildNodesFunction(p1, SignalsModule.createComputed(function(p2)
		-- upvalues: config (copy), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref)
		local SduiContextResult = config.sduiContext(p2)
		local SelectionOrderBaseResult = config.selectionOrderBase(p2)
		local InheritedResult = config.inherited(p2)
		local ItemConfigsResult = config.itemConfigs(p2)
		local v7 = v2
		
		if v7 == nil or v3 ~= SduiContextResult or v4 ~= SelectionOrderBaseResult or v5 ~= InheritedResult or v6 ~= ItemConfigsResult then
			local ItemConfigsResult1 = if v7 == nil or v6 ~= ItemConfigsResult then ItemConfigsResult else table.clone(ItemConfigsResult)
			v2 = ItemConfigsResult1
			v3 = SduiContextResult
			v4 = SelectionOrderBaseResult
			v5 = InheritedResult
			v6 = ItemConfigsResult
			
			return ItemConfigsResult1
		else
			return v7
		end
	end), {
		identity = "index",
		lazy = "onAttach",
		inputs = function(Config, Index)
			-- upvalues: p1 (copy), FindAnalyticsFieldModule (upval), t (upval), reportInvalidItem (upval), ImpressionsTagFunction (copy), t2 (copy), Parent (upval), Analytics (copy)
			local SduiContext = p1.inputs(false).sduiContext
			local ComponentType = if Config then FindAnalyticsFieldModule("componentType", Config.analyticsData or t) or Config.componentType else nil
			
			if Config == nil or ComponentType == nil then
				reportInvalidItem(SduiContext, ImpressionsTagFunction(false), Config, Index)
				
				return nil
			else
				local SelectionOrderBase = p1.inputs(false).selectionOrderBase
				local Inherited = p1.inputs(false).inherited or t2
				local LocalAnalyticsData = {
					itemPosition = Index,
					itemComponentType = ComponentType,
					componentType = ComponentType
				}
				Analytics.itemImpressionsDatas[Index] = require(Parent.ServerConfiguredEvents.SduiCollectionAnalyticsBuilder).buildAndValidateItemAnalyticsData(SduiContext, Config.analyticsData, nil, LocalAnalyticsData, ComponentType, nil, Config)
				
				return {
					config = Config,
					sduiContext = SduiContext,
					debugName = `{ComponentType}_{Index}`,
					extraLocalProps = {
						index = Index,
						selectionOrder = if SelectionOrderBase then SelectionOrderBase + Index else nil
					},
					localAnalyticsData = LocalAnalyticsData,
					inherited = Inherited
				}
			end
		end
	})
	p1.defaultFocus({ from = ChildNodesResult, eligible = DeclaresFocusModule })
	local v7 = nil
	
	local function v73(p2)
		-- upvalues: ChildNodesResult2 (copy)
		return ChildNodesResult2(p2)
	end
	
	local function nodeOf(p2)
		-- upvalues: ChildNodesResult (copy), v7 (ref), v73 (ref), ChildNodesResult2 (copy)
		local ChildNodesResultResult = ChildNodesResult(p2)
		
		if ChildNodesResultResult ~= v7 then
			v7 = ChildNodesResultResult
			
			v73 = function(p3)
				-- upvalues: ChildNodesResult2 (upval)
				return ChildNodesResult2(p3)
			end
		end
		return v73
	end
	
	local t4 = {}
	local ItemListOfModuleResult = ItemListOfModule(t4)
	
	local function itemRecords(p2)
		-- upvalues: Computed (copy), p1 (copy), t4 (ref), ItemListOfModuleResult (ref), t3 (copy), ItemListOfModule (upval)
		local Count = #Computed(p2)
		local ItemTags = p1.inputs(p2).itemTags
		local IsCountMatch = Count == #t4
		
		if IsCountMatch then
			for i, value in t4 do
				if value.tag ~= (if ItemTags then ItemTags[i] else nil) then
					IsCountMatch = false
					break
				end
			end
		end
		if IsCountMatch then
			return ItemListOfModuleResult
		end
		local t = {}
		
		for i1 = 1, Count do
			local ItemTag = if ItemTags then ItemTags[i1] else nil
			local Entry = t4[i1]
			
			if Entry and Entry.tag == ItemTag then
				t[i1] = Entry
			else
				t[i1] = {
					index = i1,
					automaticSize = Enum.AutomaticSize.X,
					tag = ItemTag,
					ref = function(p3)
						-- upvalues: i1 (copy), t3 (upval)
						t3[i1] = p3
					end
				}
			end
		end
		t4 = t
		ItemListOfModuleResult = ItemListOfModule(t)
		
		return ItemListOfModuleResult
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).layoutOrder
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).position
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).subtitle
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).scrollButtonsEnabled
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).scrollSpeed
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).sideMargin
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).title
	end
	
	return {
		nodeOf = nodeOf,
		impressionStamp = AttachComponentImpressionsModule(p1, SduiVariableItemWidthCarouselImpressionSurfaceModule, {
			visibilityObserver = "none",
			impressionsTag = ImpressionsTagFunction,
			isTracking = function(): boolean
				return true
			end,
			area = function(p3): string
				-- upvalues: HostFlagsModule (upval), p1 (copy)
				local IsShouldUseFrameBoundsForImpressions: boolean = if HostFlagsModule().FFlagLuaAppUseFrameBoundsImpressions then true else p1.inputs(p3).shouldUseFrameBoundsForImpressions == true
				
				return if IsShouldUseFrameBoundsForImpressions then if p1.inputs(p3).respectClipAncestors then "frameClipped" else "frame" else "screen"
			end,
			container = Signal,
			scroller = Signal,
			requests = CollectionImpressionRequestsModule.pulse,
			send = CreateCollectionImpressionSenderModule({
				componentType = "VariableItemWidthCarousel",
				sduiContext = sduiContext,
				itemConfigs = Computed,
				analytics = Analytics,
				startRow = startRow,
				impressionEventName = impressionEventName,
				skipItemImpressionsLog = skipItemImpressionsLog
			})
		}).stamp,
		carousel = p1.createChild(DefinitionResult, function(p3)
			-- upvalues: p1 (copy), calculateItemWidth (copy), itemRecords (copy), itemIdentity (upval), StoreModule (copy), onCanvasPositionChanged (copy), ScrollingFrameRef (copy), Signal2 (copy)
			return {
				layoutOrder = p1.inputs(p3).layoutOrder,
				position = p1.inputs(p3).position,
				title = p1.inputs(p3).title,
				subtitle = p1.inputs(p3).subtitle,
				calculateItemWidth = calculateItemWidth,
				scrollButtonsEnabled = p1.inputs(p3).scrollButtonsEnabled,
				scrollSpeed = p1.inputs(p3).scrollSpeed,
				items = itemRecords(p3),
				itemIdentity = itemIdentity,
				itemHeight = p1.inputs(p3).itemHeight or StoreModule.getTokens(p3).Size.Size_800,
				itemPadding = p1.inputs(p3).itemPadding or StoreModule.getTokens(p3).Padding.XSmall,
				onCanvasPositionChanged = onCanvasPositionChanged,
				scrollingFrameRef = ScrollingFrameRef,
				onScrollingFrameRefCallback = Signal2,
				sideMargin = p1.inputs(p3).sideMargin or 0
			}
		end),
		header = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).headerComponent
		end,
		itemHeight = itemHeight,
		scrollingFrameRef = function()
			-- upvalues: ScrollingFrameRef (copy)
			return ScrollingFrameRef
		end,
		sendScrollEvent = sendScrollEvent
	}
end