return table.freeze({
	table.freeze({
		domain = "ItemImpressions",
		load = function()
			return require(script.Parent.ItemImpressionsTelemetry)
		end,
		events = table.freeze({
			itemImpressions = table.freeze({
				eventName = "itemImpressions",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					collectionComponentType = "string?",
					collectionId = "string|number?",
					collectionIdStr = "string?",
					collectionPosition = "number?",
					contentType = "string?",
					feedRowNumbers = "string?",
					friendStatuses = "string?",
					interactionUuid = "string?",
					itemComponentType = "string?",
					itemIds = "string?",
					itemPositions = "string?",
					mobileAdvertisingId = "string?",
					placeId_arr = "string?",
					positionsInRow = "string?",
					positionsInTopic = "string?",
					presenceUniverseIds = "string?",
					presences = "string?",
					rowNumbers = "string?",
					sourceCarousel = "string?",
					totalNumberOfItems = "number?",
					universeId_arr = "string?"
				})
			}),
			itemImpressionsShadow = table.freeze({
				eventName = "itemImpressionsShadow",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					collectionComponentType = "string?",
					collectionId = "string|number?",
					collectionIdStr = "string?",
					collectionPosition = "number?",
					contentType = "string?",
					feedRowNumbers = "string?",
					friendStatuses = "string?",
					interactionUuid = "string?",
					itemComponentType = "string?",
					itemIds = "string?",
					itemPositions = "string?",
					mobileAdvertisingId = "string?",
					placeId_arr = "string?",
					positionsInRow = "string?",
					positionsInTopic = "string?",
					presenceUniverseIds = "string?",
					presences = "string?",
					rowNumbers = "string?",
					sourceCarousel = "string?",
					totalNumberOfItems = "number?",
					universeId_arr = "string?"
				})
			})
		})
	})
})