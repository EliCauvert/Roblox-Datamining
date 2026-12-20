local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.GameTile.Components.GameTileActiveFriendsFooter).definition,
			inputs = require(Parent.DiscoverySdui.Mappings.SduiGameTileActiveFriendsFooter).inputs
		})
	}
end