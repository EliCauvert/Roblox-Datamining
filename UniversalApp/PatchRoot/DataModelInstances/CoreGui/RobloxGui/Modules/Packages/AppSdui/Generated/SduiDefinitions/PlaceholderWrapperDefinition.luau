local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiSharedContent.Components.PlaceholderWrapper).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			nested = { "placeholder", "real" },
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					isPlaceholder = PropsResult.isPlaceholder,
					real = p1.nested("real", p2),
					placeholder = p1.nested("placeholder", p2),
					transitionDurationSeconds = PropsResult.transitionDurationSeconds,
					mountRealDuringPlaceholder = PropsResult.mountRealDuringPlaceholder,
					layoutOrder = PropsResult.layoutOrder,
					zIndex = PropsResult.zIndex,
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