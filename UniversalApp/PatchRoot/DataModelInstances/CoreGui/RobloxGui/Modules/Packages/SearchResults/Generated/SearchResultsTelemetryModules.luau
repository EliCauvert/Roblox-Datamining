return table.freeze({
	table.freeze({
		domain = "SearchResults",
		load = function()
			return require(script.Parent.SearchResultsTelemetry)
		end,
		events = table.freeze({
			playerTileClick = table.freeze({
				eventName = "playerTileClick",
				trigger = "tap",
				fieldSources = table.freeze({ pageContext = "appPage" }),
				fields = table.freeze({
					actionType = "string",
					contentType = "string",
					feedRowNumber = "number?",
					interactionUuid = "string",
					locale = "string",
					pageContext = "string",
					playerId = "string",
					positionInRow = "number?",
					rowInSort = "number?",
					sortId = "string?",
					sortPosition = "number?",
					tilePos = "number?",
					userSearchSessionId = "string?"
				})
			}),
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