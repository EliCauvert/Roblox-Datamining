-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local ReactModule = require(Parent.React)
local ArgCheckModule = require(Parent.ArgCheck)
local UseHorizontalScrolledToEndThresholdModule = require(CollectionViews.Carousel.useHorizontalScrolledToEndThreshold)
local UseHorizontalWindowStartIndexModule = require(CollectionViews.Carousel.useHorizontalWindowStartIndex)
local RowOfCollectionItemsModule = require(CollectionViews.Carousel.RowOfCollectionItems)

local function getNumToRenderWithVirtualization(TotalItemsOnCanvas: number, NumColumns, NumItemsToRenderOffScreen): number --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
	return if NumColumns == 0 then 0 else math.min(NumColumns + (NumItemsToRenderOffScreen or 6), TotalItemsOnCanvas)
end

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactModule (copy), UseHorizontalScrolledToEndThresholdModule (copy), ArgCheckModule (copy), UseHorizontalWindowStartIndexModule (copy), RowOfCollectionItemsModule (copy), getNumToRenderWithVirtualization (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), Frame (copy)
		UseRefResult.current = Current
		
		if Frame.onScrollingFrameRefCallback then
			Frame.onScrollingFrameRefCallback(Current)
		end
	end, { Frame.onScrollingFrameRefCallback })
	UseHorizontalScrolledToEndThresholdModule(UseRefResult, Frame.thresholdFromEnd, Frame.onReachedThresholdFromEnd, Frame.ScrollingEnabled)
	ArgCheckModule.assert(Frame.totalItemsOnCanvas >= 0)
	ArgCheckModule.assert(Frame.numColumns >= 1)
	ArgCheckModule.assert(Frame.columnGap >= 0)
	local IsTotalItemsOnCanvasAbove: boolean = Frame.numItemsToRenderOffScreen ~= -1 and (Frame.ScrollingEnabled and Frame.totalItemsOnCanvas > Frame.numColumns * 2)
	local NumToRenderWithVirtualization = nil
	
	if IsTotalItemsOnCanvasAbove then
		local TotalItemsOnCanvas: number = Frame.totalItemsOnCanvas
		local NumColumns = Frame.numColumns
		local NumItemsToRenderOffScreen = Frame.numItemsToRenderOffScreen
		NumToRenderWithVirtualization = getNumToRenderWithVirtualization(TotalItemsOnCanvas, NumColumns, NumItemsToRenderOffScreen)
	else
		NumToRenderWithVirtualization = math.min(Frame.totalItemsOnCanvas, #Frame.items)
	end
	local Largest = math.max(Frame.numColumns, Frame.totalItemsOnCanvas)
	ArgCheckModule.assert(NumToRenderWithVirtualization >= 0)
	local Smallest = math.min(UseHorizontalWindowStartIndexModule(UseRefResult, Frame.itemSizeBinding, Frame.columnGap, IsTotalItemsOnCanvasAbove), #Frame.items)
	local Largest1 = math.max(0, (math.min(Frame.totalItemsOnCanvas, Smallest + NumToRenderWithVirtualization - 1)))
	ArgCheckModule.assert(Smallest >= 0 and Smallest <= #Frame.items, `startingIndex: {Smallest} failed check >= 0 and <= {#Frame.items}`)
	ArgCheckModule.assert(Smallest <= Largest1 and Largest1 <= #Frame.items, `endingIndex: {Largest1} failed check >= {Smallest} and <= {#Frame.items}`)
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy), Smallest (copy), Largest1 (copy)
		if Frame.onViewableItemsChanged then
			Frame.onViewableItemsChanged(Smallest, Largest1)
		end
	end, { Smallest, Largest1, Frame.onViewableItemsChanged })
	
	return ReactModule.createElement("ScrollingFrame", {
		Size = if Frame.Size then Frame.Size else Frame.itemSizeBinding:map(function(p1): UDim2
			return UDim2.new(1, 0, 0, p1.Y)
		end),
		Position = Frame.Position,
		LayoutOrder = Frame.LayoutOrder,
		ScrollBarThickness = 0,
		BackgroundTransparency = 1,
		ClipsDescendants = false,
		CanvasSize = Frame.itemSizeBinding:map(function(Vector): UDim2
			-- upvalues: Largest (copy), Frame (copy)
			return UDim2.new(0, math.max(0, Largest * (Vector.X + Frame.columnGap) - Frame.columnGap), 0, Vector.Y)
		end),
		ScrollingEnabled = Frame.ScrollingEnabled and Frame.numColumns < Frame.totalItemsOnCanvas,
		ScrollingDirection = Enum.ScrollingDirection.X,
		ElasticBehavior = Enum.ElasticBehavior.Always,
		Selectable = false,
		[ReactModule.Change.CanvasPosition] = Frame.onChangeCanvasPosition,
		ref = UseResult,
		AutomaticSize = Frame.AutomaticSize
	}, {
		RowOfCollectionItems = ReactModule.createElement(RowOfCollectionItemsModule, {
			startingIndex = Smallest,
			endingIndex = Largest1,
			numToRender = NumToRenderWithVirtualization,
			items = Frame.items,
			totalItemsOnCanvas = Frame.totalItemsOnCanvas,
			columnGap = Frame.columnGap,
			renderItem = Frame.renderItem,
			sideMargin = Frame.sideMargin,
			numItemsForSizing = Largest
		})
	})
end)