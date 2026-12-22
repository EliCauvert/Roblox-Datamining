local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiCollections.Components.SduiCollectionGrid).definition,
			nested = { "focusNavActionsComponent", "headerComponent" },
			lists = { "children" },
			nestedChildProps = require(Parent.SduiCollections.Mappings.SduiCollectionGrid).nestedChildProps,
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
					focusNavActionsComponent = p1.nested("focusNavActionsComponent", p2),
					headerComponent = p1.nested("headerComponent", p2),
					itemHeightFromWidth = PropsResult.itemHeightFromWidth,
					items = PropsResult.items,
					maxNumRows = PropsResult.maxNumRows,
					shouldUseFrameBoundsForImpressions = PropsResult.shouldUseFrameBoundsForImpressions,
					disableSelectionOrder = PropsResult.disableSelectionOrder,
					thresholdRowsFromBottom = PropsResult.thresholdRowsFromBottom,
					onReachedThresholdFromEnd = PropsResult.onReachedThresholdFromEnd,
					impressionEventName = PropsResult.impressionEventName,
					skipItemImpressionsLog = PropsResult.skipItemImpressionsLog,
					initialFeedVisibleRows = PropsResult.initialFeedVisibleRows,
					visibleRowsPerReveal = PropsResult.visibleRowsPerReveal,
					revealRowsComponent = PropsResult.revealRowsComponent,
					preferredTextSizeLineCount = PropsResult.preferredTextSizeLineCount,
					dwellLoggingEnabled = PropsResult.dwellLoggingEnabled,
					maxItemHeight = PropsResult.maxItemHeight,
					children = Children1,
					disableImpressionsDetector = PropsResult.disableImpressionsDetector,
					impressionsTag = PropsResult.impressionsTag,
					onCollectionViewabilityChanged = PropsResult.onCollectionViewabilityChanged,
					sendGameImpressions = PropsResult.sendGameImpressions,
					setLogImpressions = PropsResult.setLogImpressions,
					testId = PropsResult.testId,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					inherited = p1.inherited(p2),
					entryLayout = PropsResult.entryLayout,
					index = PropsResult.index,
					layoutOrder = PropsResult.layoutOrder,
					selectionOrderBase = PropsResult.selectionOrderBase,
					startRow = PropsResult.startRow
				}
			end
		}),
		propInterface = { itemHeightFromWidth = require(Parent.t).UDim }
	}
end