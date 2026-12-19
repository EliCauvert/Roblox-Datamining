local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiSharedContent.Components.FocusNavActions).definition,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					focusNavActions = PropsResult.focusNavActions,
					guiObject = PropsResult.guiObject,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children
				}
			end
		}),
		propInterface = { focusNavActions = require(Parent.t).table }
	}
end