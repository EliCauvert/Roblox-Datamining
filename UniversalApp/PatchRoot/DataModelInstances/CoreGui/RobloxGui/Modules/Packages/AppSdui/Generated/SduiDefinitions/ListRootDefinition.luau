local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiSharedContent.Components.ListRoot).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					items = PropsResult.items,
					hasDivider = PropsResult.hasDivider,
					isInset = PropsResult.isInset,
					isContained = PropsResult.isContained,
					hasMargin = PropsResult.hasMargin,
					size = PropsResult.size,
					layoutOrder = PropsResult.layoutOrder,
					testId = PropsResult.testId,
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