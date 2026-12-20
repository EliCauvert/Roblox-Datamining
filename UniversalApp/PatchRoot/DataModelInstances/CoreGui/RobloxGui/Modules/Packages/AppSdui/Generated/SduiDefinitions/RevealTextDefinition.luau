local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiSharedContent.Components.RevealText).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					anchorPoint = PropsResult.anchorPoint,
					layoutOrder = PropsResult.layoutOrder,
					position = PropsResult.position,
					size = PropsResult.size,
					onActivated = PropsResult.onActivated,
					text = PropsResult.text,
					richText = PropsResult.richText,
					fontStyle = PropsResult.fontStyle,
					textStyle = PropsResult.textStyle,
					textWrapped = PropsResult.textWrapped,
					textTruncate = PropsResult.textTruncate,
					textXAlignment = PropsResult.textXAlignment,
					textYAlignment = PropsResult.textYAlignment,
					automaticSize = PropsResult.automaticSize,
					tag = PropsResult.tag,
					revealInterval = PropsResult.revealInterval,
					delimiter = PropsResult.delimiter,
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