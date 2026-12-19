local CollectionCarouselSamplePartsModule = require(script.Parent.CollectionCarouselSampleParts)
local ConstantGetterModule = require(script:FindFirstAncestor("CollectionViewsDev").Parent.Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: CollectionCarouselSamplePartsModule (copy), ConstantGetterModule (copy)
	local CollectionCarouselSamplePartsModuleResult = CollectionCarouselSamplePartsModule()
	
	return {
		testId = CollectionCarouselSamplePartsModuleResult.testId,
		Position = CollectionCarouselSamplePartsModuleResult.Position,
		LayoutOrder = CollectionCarouselSamplePartsModuleResult.LayoutOrder,
		AutomaticSize = CollectionCarouselSamplePartsModuleResult.AutomaticSize,
		containerRef = CollectionCarouselSamplePartsModuleResult.containerRef,
		collectionItemSize = CollectionCarouselSamplePartsModuleResult.collectionItemSize,
		mountedItems = ConstantGetterModule(ConstantGetterModule({
			startingIndex = 1,
			endingIndex = CollectionCarouselSamplePartsModuleResult.itemCount,
			renderCount = CollectionCarouselSamplePartsModuleResult.itemCount,
			itemViewModels = {},
			itemRecords = CollectionCarouselSamplePartsModuleResult.records
		})),
		window = CollectionCarouselSamplePartsModuleResult.window,
		getItemHeight = CollectionCarouselSamplePartsModuleResult.getItemHeight,
		subtitle = CollectionCarouselSamplePartsModuleResult.subtitle,
		tooltipInfoText = CollectionCarouselSamplePartsModuleResult.tooltipInfoText,
		header = CollectionCarouselSamplePartsModuleResult.header,
		headerMenu = CollectionCarouselSamplePartsModuleResult.headerMenu,
		hideSubtitleChevron = CollectionCarouselSamplePartsModuleResult.hideSubtitleChevron,
		enableHoverOverflow = CollectionCarouselSamplePartsModuleResult.enableHoverOverflow,
		uniformItemHeight = CollectionCarouselSamplePartsModuleResult.uniformItemHeight,
		hasHeaderAction = CollectionCarouselSamplePartsModuleResult.hasHeaderAction,
		hasSubtitleAction = CollectionCarouselSamplePartsModuleResult.hasSubtitleAction,
		hideHeaderButton = CollectionCarouselSamplePartsModuleResult.hideHeaderButton,
		itemsPerRow = CollectionCarouselSamplePartsModuleResult.itemsPerRow,
		isScrollingEnabled = CollectionCarouselSamplePartsModuleResult.isScrollingEnabled,
		totalItemsOnCanvas = CollectionCarouselSamplePartsModuleResult.totalItemsOnCanvas,
		sizingItemCount = CollectionCarouselSamplePartsModuleResult.sizingItemCount,
		scrollerRef = CollectionCarouselSamplePartsModuleResult.scrollerRef,
		scrollButtonsEnabled = CollectionCarouselSamplePartsModuleResult.scrollButtonsEnabled,
		isLeftEnabled = CollectionCarouselSamplePartsModuleResult.isLeftEnabled,
		isRightEnabled = CollectionCarouselSamplePartsModuleResult.isRightEnabled,
		containerWidth = CollectionCarouselSamplePartsModuleResult.containerWidth,
		layout = CollectionCarouselSamplePartsModuleResult.layout,
		gutter = CollectionCarouselSamplePartsModuleResult.gutter,
		itemSize = CollectionCarouselSamplePartsModuleResult.itemSize,
		onScrollingFrameChanged = CollectionCarouselSamplePartsModuleResult.onScrollingFrameChanged,
		onCanvasPositionChanged = CollectionCarouselSamplePartsModuleResult.onCanvasPositionChanged,
		onContainerSizeChanged = CollectionCarouselSamplePartsModuleResult.onContainerSizeChanged,
		onActivateHeader = CollectionCarouselSamplePartsModuleResult.onActivateHeader,
		onActivateSubtitle = CollectionCarouselSamplePartsModuleResult.onActivateSubtitle,
		onActivateInfoIcon = CollectionCarouselSamplePartsModuleResult.onActivateInfoIcon,
		onScrollButtonEnter = CollectionCarouselSamplePartsModuleResult.onScrollButtonEnter,
		onScrollButtonLeave = CollectionCarouselSamplePartsModuleResult.onScrollButtonLeave,
		onScrollLeft = CollectionCarouselSamplePartsModuleResult.onScrollLeft,
		onScrollRight = CollectionCarouselSamplePartsModuleResult.onScrollRight
	}
end