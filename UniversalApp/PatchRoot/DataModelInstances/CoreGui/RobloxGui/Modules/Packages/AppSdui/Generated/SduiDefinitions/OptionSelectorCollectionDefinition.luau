local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiCollections.Components.OptionSelectorCollection).definition,
			nested = {
				"collectionComponent",
				"headerComponent",
				"placeholderCollectionComponent"
			},
			nestedChildProps = require(Parent.SduiCollections.Mappings.SduiOptionSelectorCollection).nestedChildProps,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					title = PropsResult.title,
					selectedOption = PropsResult.selectedOption,
					onOptionActivated = PropsResult.onOptionActivated,
					collectionComponent = p1.nested("collectionComponent", p2),
					placeholderCollectionComponent = p1.nested("placeholderCollectionComponent", p2),
					placeholderTransitionDurationSeconds = PropsResult.placeholderTransitionDurationSeconds,
					optionItemConfigs = PropsResult.optionItemConfigs,
					optionsData = PropsResult.optionsData,
					itemHeight = PropsResult.itemHeight,
					itemPadding = PropsResult.itemPadding,
					scrollButtonsEnabled = PropsResult.scrollButtonsEnabled,
					paddingBetweenOptionSelectorAndCollection = PropsResult.paddingBetweenOptionSelectorAndCollection,
					optionImpressionEventName = PropsResult.optionImpressionEventName,
					skipOptionItemImpressionsLog = PropsResult.skipOptionItemImpressionsLog,
					headerComponent = p1.nested("headerComponent", p2),
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					inherited = p1.inherited(p2),
					index = PropsResult.index,
					layoutOrder = PropsResult.layoutOrder,
					selectionOrderBase = PropsResult.selectionOrderBase,
					startRow = PropsResult.startRow
				}
			end
		})
	}
end