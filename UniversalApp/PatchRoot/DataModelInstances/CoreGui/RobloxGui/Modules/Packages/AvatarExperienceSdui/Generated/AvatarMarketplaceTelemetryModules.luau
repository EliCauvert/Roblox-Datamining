return table.freeze({
	table.freeze({
		domain = "AvatarMarketplace",
		load = function()
			return require(script.Parent.AvatarMarketplaceTelemetry)
		end,
		events = table.freeze({
			marketplaceOrganicFELog = table.freeze({
				eventName = "marketplaceOrganicFELog",
				trigger = "tap",
				fields = table.freeze({
					actionType = "number",
					event_sender_api = "number",
					group = "string?",
					item_id = "string",
					item_type = "string",
					surface = "number"
				})
			}),
			unifiedEventLog = table.freeze({
				eventName = "unifiedEventLog",
				trigger = "tap",
				fields = table.freeze({
					action = "string",
					category = "string?",
					itemId = "string",
					itemType = "string",
					organicItemPrice = "number?",
					requestId = "string?",
					surface = "string",
					uiTreatmentType = "string?",
					widgetId = "string?",
					widgetItemIds = "string?",
					widgetItemPrice = "number?",
					widgetType = "string?"
				})
			})
		})
	})
})