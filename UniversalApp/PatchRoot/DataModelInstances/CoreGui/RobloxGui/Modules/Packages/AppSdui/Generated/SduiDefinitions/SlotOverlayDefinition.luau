local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			nodeProps = {
				bottomLeftSlot = "bottomLeftSlot",
				bottomMiddleSlot = "bottomMiddleSlot",
				bottomRightSlot = "bottomRightSlot",
				centerLeftSlot = "centerLeftSlot",
				centerMiddleSlot = "centerMiddleSlot",
				centerRightSlot = "centerRightSlot",
				topLeftSlot = "topLeftSlot",
				topMiddleSlot = "topMiddleSlot",
				topRightSlot = "topRightSlot"
			},
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					automaticSize = PropsResult.automaticSize,
					layoutOrder = PropsResult.layoutOrder,
					anchorPoint = PropsResult.anchorPoint,
					size = PropsResult.size,
					zIndex = PropsResult.zIndex,
					position = PropsResult.position,
					padding = PropsResult.padding,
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