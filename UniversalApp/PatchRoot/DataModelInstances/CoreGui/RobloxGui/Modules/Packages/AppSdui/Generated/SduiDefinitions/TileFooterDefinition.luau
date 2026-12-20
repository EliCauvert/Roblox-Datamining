local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			nodeProps = {
				leftIconComponent = "leftIconComponent",
				rightIconComponent = "rightIconComponent"
			},
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					anchorPoint = PropsResult.anchorPoint,
					automaticSize = PropsResult.automaticSize,
					layoutOrder = PropsResult.layoutOrder,
					position = PropsResult.position,
					selectable = PropsResult.selectable,
					size = PropsResult.size,
					zIndex = PropsResult.zIndex,
					sectionGap = PropsResult.sectionGap,
					textIconGap = PropsResult.textIconGap,
					fontStyle = PropsResult.fontStyle,
					iconColor = PropsResult.iconColor,
					iconWidth = PropsResult.iconWidth,
					leftIcon = PropsResult.leftIcon,
					leftText = PropsResult.leftText,
					leftTextFlexMode = PropsResult.leftTextFlexMode,
					onActivated = PropsResult.onActivated,
					rightIcon = PropsResult.rightIcon,
					rightText = PropsResult.rightText,
					rightTextFlexMode = PropsResult.rightTextFlexMode,
					textColor = PropsResult.textColor,
					testId = PropsResult.testId,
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