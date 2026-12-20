local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local SduiContentRatingLabelModule = require(Parent.SduiSharedContent.Mappings.SduiContentRatingLabel)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			nodeProps = { iconComponent = "iconComponent" },
			renderedInputs = function(p1, p2)
				-- upvalues: SduiContentRatingLabelModule (copy)
				local PropsResult = p1.props(p2)
				
				return {
					image = PropsResult.image,
					displayText = PropsResult.displayText,
					fontStyle = PropsResult.fontStyle,
					width = SduiContentRatingLabelModule.width(p1, p2),
					onActivated = PropsResult.onActivated,
					layoutOrder = PropsResult.layoutOrder,
					title = PropsResult.title,
					titleFontStyle = PropsResult.titleFontStyle,
					descriptors = PropsResult.descriptors,
					interactiveElements = PropsResult.interactiveElements,
					descriptionSeparator = PropsResult.descriptionSeparator,
					testId = PropsResult.testId,
					description = SduiContentRatingLabelModule.description(p1, p2),
					mode = SduiContentRatingLabelModule.mode(p1, p2),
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