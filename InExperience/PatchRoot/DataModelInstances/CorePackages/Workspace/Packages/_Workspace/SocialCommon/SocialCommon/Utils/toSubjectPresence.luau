-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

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