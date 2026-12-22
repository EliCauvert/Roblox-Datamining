local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			inherited = "inherited",
			component = require(Parent.SduiCollections.Components.SingleItemCollection).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					automaticSize = PropsResult.automaticSize,
					anchorPoint = PropsResult.anchorPoint,
					position = PropsResult.position,
					size = PropsResult.size,
					item = PropsResult.item,
					impressionEventName = PropsResult.impressionEventName,
					skipItemImpressionsLog = PropsResult.skipItemImpressionsLog,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					inherited = p1.inherited(p2),
					index = PropsResult.index,
					layoutOrder = PropsResult.layoutOrder,
					startRow = PropsResult.startRow
				}
			end
		})
	}
end