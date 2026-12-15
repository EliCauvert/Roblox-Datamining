local _ = require(script:FindFirstAncestor("SocialCommon").Enums.PresenceTypes)

return function(p1)
	return {
		locationString = p1.lastLocation,
		locationPlaceId = p1.placeId,
		locationRootPlaceId = p1.rootPlaceId,
		locationUniverseId = p1.universeId,
		status = p1.userPresenceType
	}
end