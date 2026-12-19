local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			nodeProps = { messageComponent = "messageComponent" },
			configProps = { "undoButtonComponent" },
			create = require(Parent.DiscoverySdui.Mappings.SduiGameTileHiddenState).create,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					onUndoActivated = PropsResult.onUndoActivated,
					containerTag = PropsResult.containerTag,
					parentRef = PropsResult.parentRef,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children
				}
			end,
			renderedConfigs = function(p1, p2, Callback)
				return {
					undoButtonComponent = Callback(p1, p2, "undoButtonComponent")
				}
			end
		})
	}
end