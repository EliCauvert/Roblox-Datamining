local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)

return function()
	-- upvalues: ConstantGetterModule (copy), ItemListOfModule (copy)
	local t = {}
	
	for i = 1, 6 do
		t[i] = { index = i, ref = function() end }
	end
	return {
		LayoutOrder = ConstantGetterModule(nil),
		Position = ConstantGetterModule(nil),
		containerRef = ConstantGetterModule(nil),
		testId = ConstantGetterModule(nil),
		subtitle = ConstantGetterModule(nil),
		tooltipInfoText = ConstantGetterModule(nil),
		header = ConstantGetterModule(nil),
		headerMenu = ConstantGetterModule(nil),
		headerContentPadding = ConstantGetterModule(nil),
		itemHeight = ConstantGetterModule(48),
		itemPadding = ConstantGetterModule(8),
		itemLayout = ConstantGetterModule({
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		canvas = ConstantGetterModule({ size = UDim2.new(0, 0, 0, 48) }),
		sideMargin = ConstantGetterModule(12),
		hasHeaderAction = ConstantGetterModule(false),
		hideHeaderButton = ConstantGetterModule(true),
		itemRecords = ConstantGetterModule((ItemListOfModule(t))),
		scrollButtonsEnabled = ConstantGetterModule(false),
		isLeftEnabled = ConstantGetterModule(false),
		isRightEnabled = ConstantGetterModule(true),
		onScrollingFrameChanged = function() end,
		onCanvasPositionChanged = function() end,
		onAbsoluteWindowSizeChanged = function() end,
		onActivateHeader = function() end,
		onActivateInfoIcon = function() end,
		onScrollLeft = function() end,
		onScrollRight = function() end
	}
end