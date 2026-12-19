local Parent = script:FindFirstAncestor("GameFiltersDev").Parent.Parent
local _ = Parent.GameFilters.Components.FilterPillCarousel
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local FilterPillSampleModule = require(script.Parent.FilterPillSample)

return function()
	-- upvalues: ConstantGetterModule (copy), FilterPillSampleModule (copy), ItemListOfModule (copy)
	return {
		title = ConstantGetterModule(nil),
		estimatedListHeight = ConstantGetterModule(36),
		carousel = ConstantGetterModule({
			LayoutOrder = ConstantGetterModule(nil),
			Position = ConstantGetterModule(nil),
			containerRef = ConstantGetterModule(nil),
			testId = ConstantGetterModule(nil),
			subtitle = ConstantGetterModule(nil),
			tooltipInfoText = ConstantGetterModule(nil),
			header = ConstantGetterModule(nil),
			headerMenu = ConstantGetterModule(nil),
			headerContentPadding = ConstantGetterModule(nil),
			itemHeight = ConstantGetterModule(36),
			itemPadding = ConstantGetterModule(12),
			itemLayout = ConstantGetterModule({
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Top,
				Padding = UDim.new(0, 12),
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			canvas = ConstantGetterModule({ size = UDim2.new(0, 0, 0, 36) }),
			sideMargin = ConstantGetterModule(0),
			hasHeaderAction = ConstantGetterModule(false),
			hideHeaderButton = ConstantGetterModule(true),
			itemViewModels = ConstantGetterModule({ FilterPillSampleModule(), FilterPillSampleModule() }),
			itemRecords = ConstantGetterModule(ItemListOfModule({})),
			scrollButtonsEnabled = ConstantGetterModule(false),
			isLeftEnabled = ConstantGetterModule(false),
			isRightEnabled = ConstantGetterModule(false),
			onScrollingFrameChanged = function(_) end,
			onCanvasPositionChanged = function(_) end,
			onAbsoluteWindowSizeChanged = function(_) end,
			onActivateHeader = function() end,
			onActivateInfoIcon = function(_) end,
			onScrollLeft = function() end,
			onScrollRight = function() end
		})
	}
end