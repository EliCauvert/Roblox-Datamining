-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("GameInfosRodux").Parent
local _ = require(Parent.DataHydration)
local _ = require(Parent.DiscoveryTypes)

return function(p1)
	local Creator = p1.creator
	
	return {
		universeId = p1.universeId,
		placeId = p1.rootPlaceId,
		name = p1.name,
		playerCount = p1.playerCount,
		contentMaturity = p1.contentMaturity,
		minimumAge = p1.gameMinimumAge,
		ageRecommendationDisplayName = p1.gameAgeDisplayName,
		creatorId = if Creator then Creator.id else nil,
		creatorName = if Creator then Creator.name else nil
	}
end