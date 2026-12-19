return table.freeze({
	table.freeze({
		domain = "GamesPageInteraction",
		load = function()
			return require(script.Parent.GamesPageInteractionTelemetry)
		end,
		events = table.freeze({
			gamesPageInteraction = table.freeze({
				eventName = "gamesPageInteraction",
				trigger = "timer",
				fields = table.freeze({
					aType = "string",
					aValue = "string",
					gameSetTargetId = "string | number?",
					pos = "number?"
				})
			})
		})
	})
})