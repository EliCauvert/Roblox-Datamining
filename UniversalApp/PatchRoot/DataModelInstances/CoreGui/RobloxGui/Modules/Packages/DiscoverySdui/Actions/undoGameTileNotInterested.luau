local Parent = script:FindFirstAncestor("DiscoverySdui").Parent

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: Parent (copy)
		require(Parent.GameTile.undoGameNotInterested)({
			appPage = p2.appPage,
			collectionId = p1.collectionId,
			universeId = p1.universeId
		})
	end
}