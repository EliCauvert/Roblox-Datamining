local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			listNodeProps = {
				content = "content",
				leading = "leading",
				trailing = "trailing",
				trailingHover = "trailingHover"
			},
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					onActivated = PropsResult.onActivated,
					tag = PropsResult.tag,
					leadingTag = PropsResult.leadingTag,
					contentTag = PropsResult.contentTag,
					trailingTag = PropsResult.trailingTag,
					layoutOrder = PropsResult.layoutOrder,
					position = PropsResult.position,
					zIndex = PropsResult.zIndex,
					stateLayerAffordance = PropsResult.stateLayerAffordance,
					selectable = PropsResult.selectable,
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