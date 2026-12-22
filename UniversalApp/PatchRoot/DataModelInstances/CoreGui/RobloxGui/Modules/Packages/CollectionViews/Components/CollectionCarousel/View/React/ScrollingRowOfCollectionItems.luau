local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RowOfCollectionItemsModule = require(script.Parent.RowOfCollectionItems)
local UseRowScrollBindingModule = require(script.Parent.useRowScrollBinding)
local Selection = { Selectable = false }

return (TypedReactModule.memo(function(p1)
	-- upvalues: UseRowScrollBindingModule (copy), TypedReactModule (copy), FoundationModule (copy), Selection (copy), RowOfCollectionItemsModule (copy)
	local ItemSize = p1.itemSize
	local Gutter = p1.gutter
	local MapResult = ItemSize:map(function(p2): UDim2
		return UDim2.new(1, 0, 0, p2.Y)
	end)
	
	return TypedReactModule.createElement(FoundationModule.ScrollView, {
		ClipsDescendants = false,
		Size = p1.size or MapResult,
		Position = p1.position,
		LayoutOrder = p1.layoutOrder,
		AutomaticSize = p1.automaticSize,
		selection = Selection,
		scroll = UseRowScrollBindingModule(ItemSize, Gutter, p1.sizingItemCount, p1.isScrollingEnabled and p1.columnCount < p1.totalItemsOnCanvas, p1.automaticSize),
		scrollingFrameRef = p1.onScrollingFrameChanged,
		onCanvasPositionChanged = p1.onCanvasPositionChanged
	}, {
		Row = TypedReactModule.createElement(RowOfCollectionItemsModule, {
			gutter = Gutter,
			itemSize = ItemSize,
			mountedItems = p1.mountedItems,
			renderItem = p1.renderItem,
			renderRecord = p1.renderRecord,
			uniformItemHeight = p1.uniformItemHeight
		})
	})
end))