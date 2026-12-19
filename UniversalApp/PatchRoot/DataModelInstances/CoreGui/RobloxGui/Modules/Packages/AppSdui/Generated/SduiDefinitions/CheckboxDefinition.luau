local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiFoundation.Components.Checkbox).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					label = PropsResult.label,
					isChecked = PropsResult.isChecked,
					isDisabled = PropsResult.isDisabled,
					size = PropsResult.size,
					placement = PropsResult.placement,
					onActivated = PropsResult.onActivated,
					layoutOrder = PropsResult.layoutOrder,
					testId = PropsResult.testId,
					hint = PropsResult.hint,
					isIndeterminate = PropsResult.isIndeterminate,
					anchorPoint = PropsResult.anchorPoint,
					position = PropsResult.position,
					zIndex = PropsResult.zIndex,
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