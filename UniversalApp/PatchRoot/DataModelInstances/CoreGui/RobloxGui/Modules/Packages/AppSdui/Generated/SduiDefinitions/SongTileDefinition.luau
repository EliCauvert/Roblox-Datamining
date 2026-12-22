local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.DiscoverySdui.Components.SongTile).definition,
			nested = {
				"backgroundImageComponent", "bottomButtonComponent", "ctaButtonComponent",
				"focusNavigationActionsComponent", "footerComponent", "imageComponent",
				"thumbnailOverlayComponent", "titleComponent"
			},
			inputs = require(Parent.DiscoverySdui.Mappings.SduiSongTile).inputs
		})
	}
end