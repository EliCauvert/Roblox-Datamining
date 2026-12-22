local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiCollections.Components.SduiVariableItemWidthCarousel).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					title = PropsResult.title,
					subtitle = PropsResult.subtitle,
					items = PropsResult.items,
					itemHeight = PropsResult.itemHeight,
					itemPadding = PropsResult.itemPadding,
					scrollButtonsEnabled = PropsResult.scrollButtonsEnabled,
					scrollSpeed = PropsResult.scrollSpeed,
					impressionEventName = PropsResult.impressionEventName,
					skipItemImpressionsLog = PropsResult.skipItemImpressionsLog,
					shouldUseFrameBoundsForImpressions = PropsResult.shouldUseFrameBoundsForImpressions,
					position = PropsResult.position,
					layoutOrder = PropsResult.layoutOrder,
					respectClipAncestors = PropsResult.respectClipAncestors,
					headerComponent = PropsResult.headerComponent,
					itemTags = PropsResult.itemTags,
					sideMargin = PropsResult.sideMargin,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					inherited = p1.inherited(p2),
					index = PropsResult.index,
					selectionOrderBase = PropsResult.selectionOrderBase,
					startRow = PropsResult.startRow
				}
			end
		})
	}
end