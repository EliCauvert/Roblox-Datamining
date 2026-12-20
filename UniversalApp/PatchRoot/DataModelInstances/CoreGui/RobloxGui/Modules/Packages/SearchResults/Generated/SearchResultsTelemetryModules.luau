return table.freeze({
	table.freeze({
		domain = "SearchResults",
		load = function()
			return require(script.Parent.SearchResultsTelemetry)
		end,
		events = table.freeze({
			queryImpressions = table.freeze({
				eventName = "queryImpressions",
				trigger = "timer",
				fields = table.freeze({
					absPositions = "string",
					componentType = "string",
					queryTexts = "string",
					sortId = "string",
					sortPos = "number?"
				})
			}),
			querySuggestionClicked = table.freeze({
				eventName = "querySuggestionClicked",
				trigger = "tap",
				fields = table.freeze({
					componentType = "string",
					pos = "number?",
					queryText = "string",
					sortId = "string?",
					sortPos = "number?"
				})
			})
		})
	})
})