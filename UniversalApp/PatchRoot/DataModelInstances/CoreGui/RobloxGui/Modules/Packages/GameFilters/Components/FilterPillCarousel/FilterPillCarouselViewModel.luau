local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local CreateCollectionImpressionRequestsModule = require(Parent.Impressions.createCollectionImpressionRequests)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local FilterPillModule = require(Components.FilterPill)
local FilterPillCarouselImpressionSurfaceModule = require(script.Parent.Generated.FilterPillCarouselImpressionSurface)
local AttachComponentImpressionsModule = require(Parent.PageRuntime.attachComponentImpressions)

return function(p1)
	-- upvalues: CreateCollectionImpressionRequestsModule (copy), GetStoreModule (copy), SignalsModule (copy), HostFlagsModule (copy), AttachComponentImpressionsModule (copy), FilterPillCarouselImpressionSurfaceModule (copy), VariableItemWidthCarouselModule (copy), ItemListOfModule (copy), FilterPillModule (copy)
	local t = {}
	local CollectionImpressionRequestsModule = CreateCollectionImpressionRequestsModule(p1.whileAttached, function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).scrollViewPositionChangedSignal
	end)
	
	local function onChipChanged(Key, p2)
		-- upvalues: t (copy)
		t[Key] = p2
	end
	
	local function calculateItemWidth(p2)
		-- upvalues: t (copy)
		local Entry = t[p2]
		
		return if Entry then Entry.AbsoluteSize.X else 0
	end
	
	local function onFilterApplied(p2, p3)
		-- upvalues: p1 (copy)
		p1.peekInputs().onFilterApplied(p2, p3)
	end
	
	local function onSendFilterClick(p2, p3, p4, p5, p6, p7, p8)
		-- upvalues: p1 (copy)
		p1.peekInputs().sendFilterClick(p2, p3, p4, p5, p6, p7, p8)
	end
	
	local StoreModule = GetStoreModule()
	
	local function _(p2)
		-- upvalues: StoreModule (copy)
		return StoreModule.getTokens(p2).Size.Size_800
	end
	
	local _ = function(p2)
		-- upvalues: StoreModule (copy)
		return StoreModule.getTokens(p2).Padding.XSmall
	end
	
	local ScrollingFrameRef = { current = nil }
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local AttachComponentImpressionsModuleResult = AttachComponentImpressionsModule(p1, FilterPillCarouselImpressionSurfaceModule, {
		visibilityObserver = "none",
		impressionsTag = SignalsModule.createComputed(function(p2): string
			-- upvalues: p1 (copy)
			return `FilterPillCarousel_{p1.inputs(p2).sortIndex}`
		end),
		isTracking = SignalsModule.createSignal(true),
		area = SignalsModule.createComputed(function(): string
			-- upvalues: HostFlagsModule (upval)
			return if HostFlagsModule().FFlagLuaAppUseFrameBoundsImpressions then "frame" else "screen"
		end),
		container = Signal,
		scroller = Signal,
		requests = CollectionImpressionRequestsModule.pulse,
		send = function()
			-- upvalues: p1 (copy)
			return function(p2)
				-- upvalues: p1 (upval)
				p1.peekInputs().sendImpressions(p2)
			end
		end
	})
	
	return {
		title = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).title
		end,
		estimatedListHeight = function(p2)
			-- upvalues: p1 (copy), StoreModule (copy)
			local Title = p1.inputs(p2).title
			
			return if Title == nil or Title == "" then StoreModule.getTokens(p2).Size.Size_800 else nil
		end,
		carousel = p1.createChild(VariableItemWidthCarouselModule.definition(), SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), AttachComponentImpressionsModuleResult (copy), ScrollingFrameRef (copy), Signal2 (copy), calculateItemWidth (copy), StoreModule (copy), CollectionImpressionRequestsModule (copy), ItemListOfModule (upval), FilterPillModule (upval), onFilterApplied (copy), onChipChanged (copy), onSendFilterClick (copy)
			local Filters = p1.inputs(p2).filters
			local StampResult = AttachComponentImpressionsModuleResult.stamp(p2)
			
			return {
				layoutOrder = p1.inputs(p2).sortIndex,
				containerRef = p1.inputs(p2).containerRef,
				scrollingFrameRef = ScrollingFrameRef,
				onScrollingFrameRefCallback = Signal2,
				calculateItemWidth = calculateItemWidth,
				itemHeight = StoreModule.getTokens(p2).Size.Size_800,
				itemPadding = StoreModule.getTokens(p2).Padding.XSmall,
				headerContentPadding = StoreModule.getTokens(p2).Padding.XSmall,
				onCanvasPositionChanged = function(_)
					-- upvalues: CollectionImpressionRequestsModule (upval)
					CollectionImpressionRequestsModule.request()
				end,
				items = ItemListOfModule(Filters),
				itemIdentity = function(_, p3: number)
					-- upvalues: Filters (copy)
					local FilterId = Filters[p3].filterId
					
					for i = 1, p3 - 1 do
						if Filters[i].filterId == FilterId then
							return `{FilterId}#{p3}`
						end
					end
					return FilterId
				end,
				itemDefinition = FilterPillModule.definition,
				itemInputs = function(Filter, Index)
					-- upvalues: StampResult (copy), onFilterApplied (upval), onChipChanged (upval), onSendFilterClick (upval)
					return {
						filter = Filter,
						impressionStamp = StampResult,
						index = Index,
						onFilterApplied = onFilterApplied,
						onChipChanged = onChipChanged,
						sendFilterClick = onSendFilterClick
					}
				end
			}
		end))
	}
end