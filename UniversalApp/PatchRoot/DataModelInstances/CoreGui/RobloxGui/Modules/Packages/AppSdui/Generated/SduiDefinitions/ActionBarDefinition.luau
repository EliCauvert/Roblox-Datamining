local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiSharedContent.Components.ActionBar).definition,
			nested = { "footer" },
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					items = PropsResult.items,
					layoutOrder = PropsResult.layoutOrder,
					anchorPoint = PropsResult.anchorPoint,
					position = PropsResult.position,
					size = PropsResult.size,
					footer = p1.nested("footer", p2),
					rowTag = PropsResult.rowTag,
					wrapperTag = PropsResult.wrapperTag,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					inherited = p1.inherited(p2)
				}
			end
		})
	}
end