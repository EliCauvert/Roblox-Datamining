local Parent = script:FindFirstAncestor("DiscoverySdui").Parent

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: Parent (copy)
		local IsSponsored = p1.isSponsored
		require(Parent.GameTile.activateGameNotInterested)({
			appPage = p2.appPage,
			collectionId = p1.collectionId,
			isSponsored = if typeof(IsSponsored) == "boolean" then IsSponsored else nil,
			placeId = p1.placeId,
			universeId = p1.universeId
		})
	end
}