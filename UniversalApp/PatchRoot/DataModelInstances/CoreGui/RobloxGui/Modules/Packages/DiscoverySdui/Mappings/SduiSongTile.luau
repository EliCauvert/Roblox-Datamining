local SduiTileHoldModule = require(script:FindFirstAncestor("DiscoverySdui").Parent.SduiSharedContent.sduiTileHold)
local list = {
	"backgroundImageComponent", "ctaButtonComponent", "footerComponent",
	"imageComponent", "thumbnailOverlayComponent", "titleComponent",
	"focusNavigationActionsComponent", "bottomButtonComponent"
}

return table.freeze({
	inputs = function(p1, p2)
		-- upvalues: list (copy), SduiTileHoldModule (copy)
		local PropsResult = p1.props(p2)
		local Copy = table.clone(PropsResult)
		
		for _, value in list do
			Copy[value] = p1.nested(value, p2)
		end
		Copy.onHoldCompleted = SduiTileHoldModule.onHoldCompleted(PropsResult.holdActionConfig)
		
		return {
			songId = PropsResult.songId,
			artistText = PropsResult.artistText,
			image = PropsResult.image,
			onActivated = PropsResult.onActivated,
			sduiContext = p1.sduiContext(p2),
			analyticsContext = PropsResult.analyticsContext,
			tile = Copy
		}
	end
})