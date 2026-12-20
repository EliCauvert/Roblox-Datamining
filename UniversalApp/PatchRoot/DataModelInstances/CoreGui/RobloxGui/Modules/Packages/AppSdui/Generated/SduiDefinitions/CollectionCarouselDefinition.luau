local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiCollections.Components.SduiCollectionCarousel).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			nested = { "focusNavActionsComponent", "headerComponent" },
			lists = { "children" },
			nestedChildProps = require(Parent.SduiCollections.Mappings.SduiCollectionCarousel).nestedChildProps,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				local Children = p1.lists("children", p2)
				local Children1 = nil
				
				if Children ~= nil then
					Children1 = {}
					
					for _, child in Children do
						Children1[child.identity] = child.viewModel
					end
				end
				return {
					collectionItemSize = PropsResult.collectionItemSize,
					itemHeightFromWidth = PropsResult.itemHeightFromWidth,
					headerComponent = p1.nested("headerComponent", p2),
					scrollingEnabledOverride = PropsResult.scrollingEnabledOverride,
					maxItemsToShow = PropsResult.maxItemsToShow,
					shouldUseFrameBoundsForImpressions = PropsResult.shouldUseFrameBoundsForImpressions,
					onScrollToEnd = PropsResult.onScrollToEnd,
					scrollThresholdFromEnd = PropsResult.scrollThresholdFromEnd,
					focusNavActionsComponent = p1.nested("focusNavActionsComponent", p2),
					disableSelectionOrder = PropsResult.disableSelectionOrder,
					numItemsToRenderOffScreen = PropsResult.numItemsToRenderOffScreen,
					items = PropsResult.items,
					itemHeightMode = PropsResult.itemHeightMode,
					impressionEventName = PropsResult.impressionEventName,
					skipItemImpressionsLog = PropsResult.skipItemImpressionsLog,
					enableHoverOverflow = PropsResult.enableHoverOverflow,
					numColumnsOverride = PropsResult.numColumnsOverride,
					respectClipAncestors = PropsResult.respectClipAncestors,
					overflowItem = PropsResult.overflowItem,
					preferredTextSizeLineCount = PropsResult.preferredTextSizeLineCount,
					testId = PropsResult.testId,
					children = Children1,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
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