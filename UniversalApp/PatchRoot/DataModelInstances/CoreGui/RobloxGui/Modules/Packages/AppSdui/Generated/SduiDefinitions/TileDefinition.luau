local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local SduiTileModule = require(Parent.SduiSharedContent.Mappings.SduiTile)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.Tile.Components.BoundTile).definition,
			nodeProps = {
				backgroundImageComponent = "backgroundImageComponent",
				bottomButtonComponent = "bottomButtonComponent",
				ctaButtonComponent = "ctaButtonComponent",
				focusNavigationActionsComponent = "focusNavigationActionsComponent",
				footerComponent = "footerComponent",
				imageComponent = "imageComponent",
				thumbnailOverlayComponent = "thumbnailOverlayComponent",
				titleComponent = "titleComponent"
			},
			renderedInputs = function(p1, p2)
				-- upvalues: SduiTileModule (copy)
				local PropsResult = p1.props(p2)
				
				return {
					imageAspectRatio = PropsResult.imageAspectRatio,
					titleText = PropsResult.titleText,
					image = PropsResult.image,
					isContained = PropsResult.isContained,
					onActivated = PropsResult.onActivated,
					backgroundImage = PropsResult.backgroundImage,
					containmentPadding = PropsResult.containmentPadding,
					cornerRadius = PropsResult.cornerRadius,
					titleLines = PropsResult.titleLines,
					thumbnailBackgroundStyle = PropsResult.thumbnailBackgroundStyle,
					titleFont = PropsResult.titleFont,
					enableLegacyHoverState = PropsResult.enableLegacyHoverState,
					holdActionConfig = SduiTileModule.holdActionConfig(p1, p2),
					bottomButtonGap = PropsResult.bottomButtonGap,
					backgroundStyle = PropsResult.backgroundStyle,
					titleTextXAlignment = PropsResult.titleTextXAlignment,
					imagePadding = PropsResult.imagePadding,
					imageCornerRadius = PropsResult.imageCornerRadius,
					thumbnailPadding = PropsResult.thumbnailPadding,
					onTouchLongPress = PropsResult.onTouchLongPress,
					hoverThumbnailOverlayComponent = PropsResult.hoverThumbnailOverlayComponent,
					focusThumbnailOverlayComponent = PropsResult.focusThumbnailOverlayComponent,
					anchorPoint = PropsResult.anchorPoint,
					automaticSize = PropsResult.automaticSize,
					backgroundColor3 = PropsResult.backgroundColor3,
					children = PropsResult.children,
					isDisabled = PropsResult.isDisabled,
					isHovered = PropsResult.isHovered,
					onGuiStateChanged = PropsResult.onGuiStateChanged,
					onHoldCompleted = SduiTileModule.onHoldCompleted(p1, p2),
					onMouseEnter = PropsResult.onMouseEnter,
					onMouseLeave = PropsResult.onMouseLeave,
					onSelectionGained = PropsResult.onSelectionGained,
					onSelectionLost = PropsResult.onSelectionLost,
					position = PropsResult.position,
					renderHoverState = PropsResult.renderHoverState,
					selectable = PropsResult.selectable,
					setGuiObject = PropsResult.setGuiObject,
					testId = PropsResult.testId,
					thumbnailOverflowMenuComponent = PropsResult.thumbnailOverflowMenuComponent,
					zIndex = PropsResult.zIndex,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					layoutOrder = PropsResult.layoutOrder,
					selectionOrder = PropsResult.selectionOrder
				}
			end
		})
	}
end