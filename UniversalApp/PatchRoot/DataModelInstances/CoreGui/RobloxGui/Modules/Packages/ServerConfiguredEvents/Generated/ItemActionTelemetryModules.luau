return table.freeze({
	table.freeze({
		domain = "ItemAction",
		load = function()
			return require(script.Parent.ItemActionTelemetry)
		end,
		events = table.freeze({
			itemAction = table.freeze({
				eventName = "itemAction",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					actionType = "string?",
					collectionComponentType = "string?",
					collectionId = "string|number?",
					collectionIdStr = "string?",
					collectionPosition = "number?",
					contentType = "string?",
					feedRowNumber = "number?",
					friendStatus = "string?",
					interactionUuid = "string?",
					itemComponentType = "string?",
					itemId = "string?",
					itemPosition = "number?",
					mobileAdvertisingId = "string?",
					positionInRow = "number?",
					positionInTopic = "number?",
					presence = "string?",
					presenceUniverseId = "string?",
					rowNumber = "number?",
					sourceCarousel = "string?",
					totalNumberOfItems = "number?"
				})
			}),
			itemActionShadow = table.freeze({
				eventName = "itemActionShadow",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					actionType = "string?",
					collectionComponentType = "string?",
					collectionId = "string|number?",
					collectionIdStr = "string?",
					collectionPosition = "number?",
					contentType = "string?",
					feedRowNumber = "number?",
					friendStatus = "string?",
					interactionUuid = "string?",
					itemComponentType = "string?",
					itemId = "string?",
					itemPosition = "number?",
					mobileAdvertisingId = "string?",
					positionInRow = "number?",
					positionInTopic = "number?",
					presence = "string?",
					presenceUniverseId = "string?",
					rowNumber = "number?",
					sourceCarousel = "string?",
					totalNumberOfItems = "number?"
				})
			})
		})
	})
})