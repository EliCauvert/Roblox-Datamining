local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiCollections.Components.CollectionCarouselPlaceholder).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			nested = { "itemPlaceholderComponent" },
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					collectionItemSize = PropsResult.collectionItemSize,
					itemHeightFromWidth = PropsResult.itemHeightFromWidth,
					backgroundStyle = PropsResult.backgroundStyle,
					cornerRadius = PropsResult.cornerRadius,
					anchorPoint = PropsResult.anchorPoint,
					position = PropsResult.position,
					layoutOrder = PropsResult.layoutOrder,
					zIndex = PropsResult.zIndex,
					hideHeader = PropsResult.hideHeader,
					itemPlaceholderComponent = p1.nested("itemPlaceholderComponent", p2),
					preferredTextSizeLineCount = PropsResult.preferredTextSizeLineCount,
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