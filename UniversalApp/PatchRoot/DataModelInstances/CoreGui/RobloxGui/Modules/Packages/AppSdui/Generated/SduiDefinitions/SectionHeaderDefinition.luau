local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local SduiSectionHeaderModule = require(Parent.SduiSharedContent.Mappings.SduiSectionHeader)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SectionHeader.Components.SectionHeader).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			nodeProps = {
				iconComponent = "icon",
				rightComponent = "right",
				subtitleComponent = "subtitle",
				titleComponent = "title"
			},
			renderedInputs = function(p1, p2)
				-- upvalues: SduiSectionHeaderModule (copy)
				local PropsResult = p1.props(p2)
				
				return {
					automaticSize = PropsResult.automaticSize,
					layoutOrder = PropsResult.layoutOrder,
					size = PropsResult.size,
					zIndex = PropsResult.zIndex,
					position = PropsResult.position,
					infoText = PropsResult.infoText,
					onTitleActivated = PropsResult.onTitleActivated,
					onSubtitleActivated = PropsResult.onSubtitleActivated,
					onInfoIconActivated = PropsResult.onInfoIconActivated,
					subtitleColor = PropsResult.subtitleColor,
					subtitleIcon = SduiSectionHeaderModule.subtitleIcon(p1, p2),
					subtitleIconWidth = PropsResult.subtitleIconWidth,
					subtitleFontStyle = PropsResult.subtitleFontStyle,
					subtitleGap = PropsResult.subtitleGap,
					subtitleText = PropsResult.subtitleText,
					titleColor = PropsResult.titleColor,
					titleGap = SduiSectionHeaderModule.titleGap(p1, p2),
					titleIcon = SduiSectionHeaderModule.titleIcon(p1, p2),
					titleIconWidth = SduiSectionHeaderModule.titleIconWidth(p1, p2),
					titleFontStyle = PropsResult.titleFontStyle,
					titleText = PropsResult.titleText,
					verticalGap = PropsResult.verticalGap,
					allowInteractionForDirectionalInput = PropsResult.allowInteractionForDirectionalInput,
					tag = PropsResult.tag,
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