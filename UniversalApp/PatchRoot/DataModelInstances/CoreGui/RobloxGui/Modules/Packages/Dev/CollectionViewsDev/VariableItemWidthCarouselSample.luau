local VariableItemWidthCarouselSamplePartsModule = require(script.Parent.VariableItemWidthCarouselSampleParts)
local ConstantGetterModule = require(script:FindFirstAncestor("CollectionViewsDev").Parent.Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: VariableItemWidthCarouselSamplePartsModule (copy), ConstantGetterModule (copy)
	local VariableItemWidthCarouselSamplePartsModuleResult = VariableItemWidthCarouselSamplePartsModule()
	
	return {
		LayoutOrder = VariableItemWidthCarouselSamplePartsModuleResult.LayoutOrder,
		Position = VariableItemWidthCarouselSamplePartsModuleResult.Position,
		containerRef = VariableItemWidthCarouselSamplePartsModuleResult.containerRef,
		testId = VariableItemWidthCarouselSamplePartsModuleResult.testId,
		subtitle = VariableItemWidthCarouselSamplePartsModuleResult.subtitle,
		tooltipInfoText = VariableItemWidthCarouselSamplePartsModuleResult.tooltipInfoText,
		header = VariableItemWidthCarouselSamplePartsModuleResult.header,
		headerMenu = VariableItemWidthCarouselSamplePartsModuleResult.headerMenu,
		headerContentPadding = VariableItemWidthCarouselSamplePartsModuleResult.headerContentPadding,
		itemHeight = VariableItemWidthCarouselSamplePartsModuleResult.itemHeight,
		itemPadding = VariableItemWidthCarouselSamplePartsModuleResult.itemPadding,
		itemLayout = VariableItemWidthCarouselSamplePartsModuleResult.itemLayout,
		canvas = VariableItemWidthCarouselSamplePartsModuleResult.canvas,
		sideMargin = VariableItemWidthCarouselSamplePartsModuleResult.sideMargin,
		hasHeaderAction = VariableItemWidthCarouselSamplePartsModuleResult.hasHeaderAction,
		hideHeaderButton = VariableItemWidthCarouselSamplePartsModuleResult.hideHeaderButton,
		itemViewModels = ConstantGetterModule({}),
		itemRecords = VariableItemWidthCarouselSamplePartsModuleResult.itemRecords,
		scrollButtonsEnabled = VariableItemWidthCarouselSamplePartsModuleResult.scrollButtonsEnabled,
		isLeftEnabled = VariableItemWidthCarouselSamplePartsModuleResult.isLeftEnabled,
		isRightEnabled = VariableItemWidthCarouselSamplePartsModuleResult.isRightEnabled,
		onScrollingFrameChanged = VariableItemWidthCarouselSamplePartsModuleResult.onScrollingFrameChanged,
		onCanvasPositionChanged = VariableItemWidthCarouselSamplePartsModuleResult.onCanvasPositionChanged,
		onAbsoluteWindowSizeChanged = VariableItemWidthCarouselSamplePartsModuleResult.onAbsoluteWindowSizeChanged,
		onActivateHeader = VariableItemWidthCarouselSamplePartsModuleResult.onActivateHeader,
		onActivateInfoIcon = VariableItemWidthCarouselSamplePartsModuleResult.onActivateInfoIcon,
		onScrollLeft = VariableItemWidthCarouselSamplePartsModuleResult.onScrollLeft,
		onScrollRight = VariableItemWidthCarouselSamplePartsModuleResult.onScrollRight
	}
end