local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SponsoredTile.Components.SponsoredTwoByOneTile).definition,
			context = { appPage = "appPage" },
			configProps = { "hiddenStateComponent", "overflowMenuComponent" },
			create = require(Parent.DiscoverySdui.Mappings.SduiSponsoredTwoByOneTile).create,
			renderedInputs = function(p1, p2)
				local PropsResult = p1.props(p2)
				
				return {
					universeId = PropsResult.universeId,
					rootPlaceId = PropsResult.rootPlaceId,
					ageRatingText = PropsResult.ageRatingText,
					titleText = PropsResult.titleText,
					subtitle = PropsResult.subtitle,
					imageAssetId = PropsResult.imageAssetId,
					logoAssetId = PropsResult.logoAssetId,
					logoAspectRatio = PropsResult.logoAspectRatio,
					ctaText = PropsResult.ctaText,
					nativeAdData = PropsResult.nativeAdData,
					badgeText = PropsResult.badgeText,
					badgeAnalyticsId = PropsResult.badgeAnalyticsId,
					placeIdOverride = PropsResult.placeIdOverride,
					launchDataOverride = PropsResult.launchDataOverride,
					onOpenGameDetails = PropsResult.onOpenGameDetails,
					collectionId = PropsResult.collectionId,
					footnoteText = PropsResult.footnoteText,
					contentType = PropsResult.contentType,
					clickoutUrl = PropsResult.clickoutUrl,
					componentConfig = PropsResult.componentConfig,
					sduiContext = p1.sduiContext(p2),
					debugName = PropsResult.debugName,
					analyticsContext = PropsResult.analyticsContext,
					children = PropsResult.children,
					appPage = p1.sduiContext(p2).appPage,
					selectionOrder = PropsResult.selectionOrder
				}
			end,
			renderedConfigs = function(p1, p2, Callback)
				return {
					hiddenStateComponent = Callback(p1, p2, "hiddenStateComponent"),
					overflowMenuComponent = Callback(p1, p2, "overflowMenuComponent")
				}
			end
		})
	}
end