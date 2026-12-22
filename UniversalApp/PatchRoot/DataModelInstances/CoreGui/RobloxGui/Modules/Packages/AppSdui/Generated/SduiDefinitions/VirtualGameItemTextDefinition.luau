local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.ExperienceStoreSdui.Components.VirtualGameItemText).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					title = PropsResult.title,
					titleMaxLines = PropsResult.titleMaxLines,
					priceText = PropsResult.priceText,
					basePriceText = PropsResult.basePriceText,
					showBasePriceCrossed = PropsResult.showBasePriceCrossed,
					hideRobuxIconInPrice = PropsResult.hideRobuxIconInPrice,
					pendingReceiptsCountText = PropsResult.pendingReceiptsCountText,
					pendingReceiptsTooltipText = PropsResult.pendingReceiptsTooltipText,
					tag = PropsResult.tag,
					layoutOrder = PropsResult.layoutOrder,
					titleTag = PropsResult.titleTag,
					priceRowTag = PropsResult.priceRowTag,
					currentPriceTag = PropsResult.currentPriceTag,
					priceTextTag = PropsResult.priceTextTag,
					basePriceTag = PropsResult.basePriceTag,
					basePriceContentTag = PropsResult.basePriceContentTag,
					basePriceTextTag = PropsResult.basePriceTextTag,
					strikethroughTag = PropsResult.strikethroughTag,
					ownedCountTag = PropsResult.ownedCountTag,
					ownedCountSeparatorTag = PropsResult.ownedCountSeparatorTag,
					ownedCountSeparatorText = PropsResult.ownedCountSeparatorText,
					ownedCountTextTag = PropsResult.ownedCountTextTag,
					priceRobuxIconSize = PropsResult.priceRobuxIconSize,
					priceRobuxIconStyle = PropsResult.priceRobuxIconStyle,
					basePriceRobuxIconSize = PropsResult.basePriceRobuxIconSize,
					basePriceRobuxIconStyle = PropsResult.basePriceRobuxIconStyle,
					titleFontStyle = PropsResult.titleFontStyle,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children
				}
			end
		})
	}
end