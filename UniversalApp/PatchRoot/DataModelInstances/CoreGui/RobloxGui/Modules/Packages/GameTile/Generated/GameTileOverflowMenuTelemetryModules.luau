return table.freeze({
	table.freeze({
		domain = "GameTileOverflowMenu",
		load = function()
			return require(script.Parent.GameTileOverflowMenuTelemetry)
		end,
		events = table.freeze({
			gameTileOverflowMenuAction = table.freeze({
				eventName = "gameTileOverflowMenuAction",
				trigger = "tap",
				fields = table.freeze({
					actionType = "string?",
					availableMenuItems = "string?",
					contentType = "string?",
					isDirectAction = "boolean?",
					menuItem = "string?",
					sortId = "string?",
					universeId = "string?"
				})
			})
		})
	})
})