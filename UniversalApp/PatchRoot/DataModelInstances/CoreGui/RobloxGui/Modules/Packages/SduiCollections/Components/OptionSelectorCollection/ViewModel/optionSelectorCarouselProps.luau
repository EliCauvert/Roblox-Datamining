local _ = script:FindFirstAncestor("SduiCollections").Parent

return function(p1, Items, ItemTags, p2)
	return {
		layoutOrder = 1,
		sideMargin = 0,
		sduiContext = p1.sduiContext,
		analyticsContext = p1.analyticsContext,
		componentConfig = p1.componentConfig,
		debugName = if p1.debugName then `{p1.debugName}.OptionSelector` else nil,
		index = p1.index,
		impressionEventName = p2.optionImpressionEventName,
		skipItemImpressionsLog = p2.skipOptionItemImpressionsLog,
		selectionOrderBase = p1.selectionOrderBase,
		startRow = p1.startRow,
		items = Items,
		itemTags = ItemTags,
		itemHeight = p2.itemHeight,
		itemPadding = p2.itemPadding,
		scrollButtonsEnabled = p2.scrollButtonsEnabled,
		headerComponent = p2.headerComponent,
		title = p2.title,
		inherited = p1.inherited
	}
end