local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			configProps = { "ctaComponent" },
			create = require(Parent.SduiCollections.Mappings.SduiRevealRowsButtonWithDivider).create,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					layoutOrder = PropsResult.layoutOrder,
					onActivated = PropsResult.onActivated,
					zIndex = PropsResult.zIndex,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children
				}
			end,
			renderedConfigs = function(p1, p2, Callback)
				return { ctaComponent = Callback(p1, p2, "ctaComponent") }
			end
		})
	}
end