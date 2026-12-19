local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)

return function()
	-- upvalues: ConstantGetterModule (copy), ItemListOfModule (copy)
	local t = {}
	
	for i = 1, 8 do
		t[i] = { index = i, ref = function() end }
	end
	return {
		testId = ConstantGetterModule(nil),
		Position = ConstantGetterModule(nil),
		LayoutOrder = ConstantGetterModule(nil),
		AutomaticSize = ConstantGetterModule(nil),
		containerRef = ConstantGetterModule(nil),
		collectionItemSize = ConstantGetterModule(nil),
		window = ConstantGetterModule(ConstantGetterModule({ startingIndex = 1, endingIndex = 8 })),
		getItemHeight = ConstantGetterModule(function(p1: number): number
			return p1 + 40
		end),
		subtitle = ConstantGetterModule(nil),
		tooltipInfoText = ConstantGetterModule(nil),
		header = ConstantGetterModule(nil),
		headerMenu = ConstantGetterModule(nil),
		hideSubtitleChevron = ConstantGetterModule(nil),
		enableHoverOverflow = ConstantGetterModule(false),
		uniformItemHeight = ConstantGetterModule(false),
		hasHeaderAction = ConstantGetterModule(false),
		hasSubtitleAction = ConstantGetterModule(false),
		hideHeaderButton = ConstantGetterModule(true),
		itemsPerRow = ConstantGetterModule(3),
		isScrollingEnabled = ConstantGetterModule(true),
		totalItemsOnCanvas = ConstantGetterModule(8),
		sizingItemCount = ConstantGetterModule(3),
		scrollerRef = ConstantGetterModule({ current = nil }),
		scrollButtonsEnabled = ConstantGetterModule(false),
		isLeftEnabled = ConstantGetterModule(false),
		isRightEnabled = ConstantGetterModule(true),
		containerWidth = ConstantGetterModule(ConstantGetterModule(360)),
		layout = ConstantGetterModule(ConstantGetterModule({
			gutter = 12,
			carouselPeek = 24,
			itemSize = Vector2.new(104, 144)
		})),
		gutter = ConstantGetterModule(ConstantGetterModule(12)),
		itemSize = ConstantGetterModule(ConstantGetterModule(Vector2.new(104, 144))),
		onScrollingFrameChanged = function() end,
		onCanvasPositionChanged = function() end,
		onContainerSizeChanged = function() end,
		onActivateHeader = function() end,
		onActivateSubtitle = function() end,
		onActivateInfoIcon = function() end,
		onScrollButtonEnter = function() end,
		onScrollButtonLeave = function() end,
		onScrollLeft = function() end,
		onScrollRight = function() end,
		itemCount = 8,
		records = ItemListOfModule(t)
	}
end