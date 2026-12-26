-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local _ = require(Parent.AppComposition)
local CollectionViewsModule = require(Parent.CollectionViews)

return function(p1, p2, DisplaySize, p3)
	-- upvalues: CollectionViewsModule (copy)
	local Margin: number = p2.margin
	local Gutter = p2.gutter
	local CarouselPeek = if DisplaySize == Enum.DisplaySize.Small then p2.carouselPeek else 0
	local NumColumns = CollectionViewsModule.calculateNumColumns(p3, Gutter, 1, math.huge, p1 - 2 * Margin - CarouselPeek)
	local ItemWidth: number = CollectionViewsModule.calculateItemWidth(NumColumns, Gutter, Margin, p1, 0, CarouselPeek)
	local FlooredItemWidth = math.floor(ItemWidth)
	local RoundedItemWidth = math.round((ItemWidth - FlooredItemWidth) * NumColumns)
	
	return {
		margin = Margin,
		gap = Gutter,
		visibleTileCount = NumColumns + (if CarouselPeek > 0 then 1 else 0),
		maxTileCount = if CarouselPeek > 0 then math.huge else NumColumns,
		getTileWidth = function(p4): number
			-- upvalues: RoundedItemWidth (copy), FlooredItemWidth (copy)
			return if p4 <= RoundedItemWidth then FlooredItemWidth + 1 else FlooredItemWidth
		end,
		isScrollingEnabled = function(p4): boolean
			-- upvalues: NumColumns (copy)
			return NumColumns < p4
		end
	}
end