local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local TModule = require(Parent.t)
	local SduiGameTileModule = require(Parent.DiscoverySdui.Mappings.SduiGameTile)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.GameTile.Components.GameTile).definition,
			context = { appPage = "appPage" },
			nodeProps = {
				activeFriendsFooterComponent = "activeFriendsFooterComponent",
				backgroundImageComponent = "backgroundImageComponent",
				bottomButtonComponent = "bottomButtonComponent",
				ctaButtonComponent = "ctaButtonComponent",
				footerComponent = "footerComponent",
				footerTrailingComponent = "footerTrailingComponent",
				imageComponent = "imageComponent",
				thumbnailOverlayComponent = "thumbnailOverlayComponent",
				titleComponent = "titleComponent"
			},
			configProps = {
				"directActionComponent",
				"focusNavigationActionsComponent",
				"hiddenStateComponent",
				"overflowMenuComponent",
				"videoPlayer"
			},
			create = SduiGameTileModule.create,
			renderedInputs = function(p1, p2)
				-- upvalues: SduiGameTileModule (copy)
				local PropsResult = p1.props(p2)
				
				return {
					imageAspectRatio = PropsResult.imageAspectRatio,
					titleText = PropsResult.titleText,
					image = PropsResult.image,
					isContained = PropsResult.isContained,
					onActivated = SduiGameTileModule.onActivated(p1, p2),
					backgroundImage = PropsResult.backgroundImage,
					containmentPadding = PropsResult.containmentPadding,
					cornerRadius = PropsResult.cornerRadius,
					titleLines = PropsResult.titleLines,
					thumbnailBackgroundStyle = PropsResult.thumbnailBackgroundStyle,
					titleFont = PropsResult.titleFont,
					enableLegacyHoverState = PropsResult.enableLegacyHoverState,
					bottomButtonGap = PropsResult.bottomButtonGap,
					holdActionConfig = SduiGameTileModule.holdActionConfig(p1, p2),
					backgroundStyle = PropsResult.backgroundStyle,
					titleTextXAlignment = PropsResult.titleTextXAlignment,
					imagePadding = PropsResult.imagePadding,
					imageCornerRadius = PropsResult.imageCornerRadius,
					universeId = PropsResult.universeId,
					placeId = PropsResult.placeId,
					disableHoldToPlay = PropsResult.disableHoldToPlay,
					ratingText = PropsResult.ratingText,
					playerCount = PropsResult.playerCount,
					openGameDetailsOnPurchaseRequired = PropsResult.openGameDetailsOnPurchaseRequired,
					ageRatingText = PropsResult.ageRatingText,
					disableDefaultFooterLogic = PropsResult.disableDefaultFooterLogic,
					disableDefaultPlayButtonOnHover = PropsResult.disableDefaultPlayButtonOnHover,
					collectionId = PropsResult.collectionId,
					metadataFontStyle = PropsResult.metadataFontStyle,
					useFooterComponentAsDefault = PropsResult.useFooterComponentAsDefault,
					onHoldCompleted = SduiGameTileModule.onHoldCompleted(p1, p2),
					setGuiObject = PropsResult.setGuiObject,
					video = PropsResult.video,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					hasActiveFriendsFooterComponent = p1.nested("activeFriendsFooterComponent", p2) ~= nil,
					appPage = p1.sduiContext(p2).appPage,
					layoutOrder = PropsResult.layoutOrder,
					selectionOrder = PropsResult.selectionOrder
				}
			end,
			renderedConfigs = function(p1, p2, Callback)
				return {
					directActionComponent = Callback(p1, p2, "directActionComponent"),
					focusNavigationActionsComponent = Callback(p1, p2, "focusNavigationActionsComponent"),
					hiddenStateComponent = Callback(p1, p2, "hiddenStateComponent"),
					overflowMenuComponent = Callback(p1, p2, "overflowMenuComponent"),
					videoPlayer = Callback(p1, p2, "videoPlayer")
				}
			end
		}),
		propInterface = { universeId = TModule.string, placeId = TModule.string }
	}
end