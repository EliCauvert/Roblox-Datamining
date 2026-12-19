local CollectionGridSamplePartsModule = require(script.Parent.CollectionGridSampleParts)
local ConstantGetterModule = require(script:FindFirstAncestor("CollectionViewsDev").Parent.Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: CollectionGridSamplePartsModule (copy), ConstantGetterModule (copy)
	local CollectionGridSamplePartsModuleResult = CollectionGridSamplePartsModule()
	
	return {
		testId = CollectionGridSamplePartsModuleResult.testId,
		Position = CollectionGridSamplePartsModuleResult.Position,
		LayoutOrder = CollectionGridSamplePartsModuleResult.LayoutOrder,
		ZIndex = CollectionGridSamplePartsModuleResult.ZIndex,
		containerRef = CollectionGridSamplePartsModuleResult.containerRef,
		getItemHeight = CollectionGridSamplePartsModuleResult.getItemHeight,
		subtitle = CollectionGridSamplePartsModuleResult.subtitle,
		tooltipInfoText = CollectionGridSamplePartsModuleResult.tooltipInfoText,
		header = CollectionGridSamplePartsModuleResult.header,
		headerMenu = CollectionGridSamplePartsModuleResult.headerMenu,
		headerTag = CollectionGridSamplePartsModuleResult.headerTag,
		hasHeaderAction = CollectionGridSamplePartsModuleResult.hasHeaderAction,
		hideHeaderButton = CollectionGridSamplePartsModuleResult.hideHeaderButton,
		itemsPerRow = CollectionGridSamplePartsModuleResult.itemsPerRow,
		containerWidth = CollectionGridSamplePartsModuleResult.containerWidth,
		highestPossibleRow = CollectionGridSamplePartsModuleResult.highestPossibleRow,
		itemViewModels = ConstantGetterModule({}),
		itemRecords = CollectionGridSamplePartsModuleResult.itemRecords,
		listRows = CollectionGridSamplePartsModuleResult.listRows,
		onMountBand = CollectionGridSamplePartsModuleResult.onMountBand,
		bands = ConstantGetterModule({}),
		showMoreText = CollectionGridSamplePartsModuleResult.showMoreText,
		isBandBound = CollectionGridSamplePartsModuleResult.isBandBound,
		boundBandsChanges = CollectionGridSamplePartsModuleResult.boundBandsChanges,
		geometry = CollectionGridSamplePartsModuleResult.geometry,
		isItemBound = CollectionGridSamplePartsModuleResult.isItemBound,
		hasBoundBands = CollectionGridSamplePartsModuleResult.hasBoundBands,
		isDrawnAsList = CollectionGridSamplePartsModuleResult.isDrawnAsList,
		totalRowCount = CollectionGridSamplePartsModuleResult.totalRowCount,
		shownRowCount = CollectionGridSamplePartsModuleResult.shownRowCount,
		hasMoreRows = CollectionGridSamplePartsModuleResult.hasMoreRows,
		focusTarget = CollectionGridSamplePartsModuleResult.focusTarget,
		focusTargetIndex = CollectionGridSamplePartsModuleResult.focusTargetIndex,
		onFocusTargetTaken = CollectionGridSamplePartsModuleResult.onFocusTargetTaken,
		onRevealMore = CollectionGridSamplePartsModuleResult.onRevealMore,
		onContainerSizeChanged = CollectionGridSamplePartsModuleResult.onContainerSizeChanged,
		onActivateHeader = CollectionGridSamplePartsModuleResult.onActivateHeader,
		onActivateInfoIcon = CollectionGridSamplePartsModuleResult.onActivateInfoIcon
	}
end