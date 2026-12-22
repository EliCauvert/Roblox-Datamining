local SendGamesPageInteractionFunction = require(script.Parent.Parent.Generated.GamesPageInteractionTelemetry).sendGamesPageInteraction

return table.freeze({
	logSeeAll = function(p1, GameSetTargetId, p2)
		-- upvalues: SendGamesPageInteractionFunction (copy)
		SendGamesPageInteractionFunction("SeeAll", {
			aType = "touch",
			aValue = tostring(p1),
			gameSetTargetId = GameSetTargetId,
			pos = tonumber(p2)
		})
	end,
	logFilterChange = function(p1, GameSetTargetId, p2)
		-- upvalues: SendGamesPageInteractionFunction (copy)
		SendGamesPageInteractionFunction("SFMenu", {
			aType = "touch",
			aValue = tostring(p1),
			gameSetTargetId = GameSetTargetId,
			pos = tonumber(p2)
		})
	end
})