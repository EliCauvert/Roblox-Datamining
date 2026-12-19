local Parent = script:FindFirstAncestor("Components").Parent.Parent
local BudgetFunction = require(Parent.LayoutCore.textLinesHeight).budget
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local GetCompositionLayoutModule = require(Parent.AppComposition.getCompositionLayout)
local CalculateItemWidthModule = require(Parent.CollectionLayout.calculateItemWidth)
local ReadCollectionWidthModule = require(Parent.CollectionViews.readCollectionWidth)
local ResolveCarouselPeekModule = require(Parent.CollectionViews.resolveCarouselPeek)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local _UDim = UDim.new(1, 72)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetStoreModule (copy), ReadCollectionWidthModule (copy), GetCompositionLayoutModule (copy), _UDim (copy), ResolveCarouselPeekModule (copy), CalculateItemWidthModule (copy), BudgetFunction (copy), HostFlagsModule (copy), HeightFunction (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	
	local function itemsPerRow(p2)
		-- upvalues: ReadCollectionWidthModule (upval), p1 (copy)
		return ReadCollectionWidthModule.itemsPerRow(p1.page, nil, nil, p1.inputs(p2).collectionItemSize, p2)
	end
	
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local GetTokenScaleFunction = DisplayStore.getTokenScale
	
	local function _(p2)
		-- upvalues: p1 (copy), _UDim (upval)
		return p1.inputs(p2).itemHeightFromWidth or _UDim
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).preferredTextSizeLineCount
	end
	
	local function layout(p2)
		-- upvalues: CompositionLayoutModule (copy), ResolveCarouselPeekModule (upval), ReadCollectionWidthModule (upval), p1 (copy), CalculateItemWidthModule (upval), _UDim (upval), GetTokenScaleFunction (copy), BudgetFunction (upval), DisplayStore (copy)
		local Layout = CompositionLayoutModule.getLayout(p2)
		local ResolveCarouselPeekModuleResult: number = ResolveCarouselPeekModule(ReadCollectionWidthModule.itemsWidth(p1.page, nil, p2), p2)
		local ItemWidthModule = CalculateItemWidthModule(ReadCollectionWidthModule.itemsPerRow(p1.page, nil, nil, p1.inputs(p2).collectionItemSize, p2), Layout.gutter, 0, ReadCollectionWidthModule.containerWidth(p1.page, nil, p2), { carouselPeek = ResolveCarouselPeekModuleResult })
		
		return {
			itemSize = Vector2.new(ItemWidthModule, (math.max(ItemWidthModule * (p1.inputs(p2).itemHeightFromWidth or _UDim).Scale + (p1.inputs(p2).itemHeightFromWidth or _UDim).Offset * GetTokenScaleFunction(p2) + BudgetFunction(DisplayStore.getTextSizeOffset(p2), p1.inputs(p2).preferredTextSizeLineCount), 0))),
			gutter = Layout.gutter,
			isPeekItemVisible = ResolveCarouselPeekModuleResult > 0
		}
	end
	
	local function HidesHeader(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hideHeader == true
	end
	
	local HostFlagsModuleResult = HostFlagsModule()
	local FIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio = HostFlagsModuleResult.FIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPct / 100
	local NewFIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio = FIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio + math.random() * (HostFlagsModuleResult.FIntLuaAppSduiCarouselPlaceholderHeaderMaxWidthPct / 100 - FIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio)
	local FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx = HostFlagsModuleResult.FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx
	
	local function headerHeight(p2): number
		-- upvalues: StoreModule (copy), FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx (copy), GetTokenScaleFunction (copy), DisplayStore (copy), HeightFunction (upval)
		local Tokens = StoreModule.getTokens(p2)
		local TextSizeOffset = DisplayStore.getTextSizeOffset(p2)
		
		return (math.max(FIntLuaAppSduiCarouselPlaceholderHeaderHeightPx * GetTokenScaleFunction(p2), HeightFunction(Tokens.Typography.HeadingSmall, 1, TextSizeOffset) + Tokens.Gap.XXSmall + HeightFunction(Tokens.Typography.BodyMedium, 1, TextSizeOffset)))
	end
	
	return {
		estimatedListHeight = function(p2): number
			-- upvalues: p1 (copy), headerHeight (copy), StoreModule (copy), layout (copy)
			local IsHideHeader = p1.inputs(p2).hideHeader == true
			local IsHideHeader1 = p1.inputs(p2).hideHeader == true
			
			return (if IsHideHeader then 0 else headerHeight(p2)) + (if IsHideHeader1 then 0 else StoreModule.getTokens(p2).Size.Size_400) + math.round(layout(p2).itemSize.Y)
		end,
		backgroundStyle = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).backgroundStyle
		end,
		cornerRadius = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).cornerRadius
		end,
		anchorPoint = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).anchorPoint
		end,
		position = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).position
		end,
		layoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		nodeZIndex = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).zIndex
		end,
		hidesHeader = HidesHeader,
		headerWidthFraction = function()
			-- upvalues: NewFIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio (copy)
			return NewFIntLuaAppSduiCarouselPlaceholderHeaderMinWidthPctRatio
		end,
		headerHeight = headerHeight,
		headerToRowGap = function(p2)
			-- upvalues: p1 (copy), StoreModule (copy)
			return if p1.inputs(p2).hideHeader == true then 0 else StoreModule.getTokens(p2).Size.Size_400
		end,
		itemsPerRow = itemsPerRow,
		itemPlaceholderNode = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).itemPlaceholderComponent
		end,
		layout = function()
			-- upvalues: layout (copy)
			return layout
		end
	}
end