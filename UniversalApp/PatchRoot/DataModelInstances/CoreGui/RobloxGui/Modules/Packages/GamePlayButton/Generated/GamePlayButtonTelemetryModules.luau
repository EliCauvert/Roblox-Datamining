return table.freeze({
	table.freeze({
		domain = "GamePlayButton",
		load = function()
			return require(script.Parent.GamePlayButtonTelemetry)
		end,
		events = table.freeze({
			ExperienceParentalControlsUpsellUnexpectedContentMaturityRating = table.freeze({
				eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
				trigger = "timer",
				fields = table.freeze({
					contentMaturityRating = "string",
					eventName = "string",
					universeId = "string"
				})
			}),
			playButtonContextualMessageImpression = table.freeze({
				eventName = "playButtonContextualMessageImpression",
				trigger = "timer",
				fields = table.freeze({
					contextualMessage = "string?",
					playabilityStatus = "string?",
					universeId = "string?"
				})
			}),
			unlockPlayIntent = table.freeze({
				eventName = "unlockPlayIntent",
				trigger = "timer",
				fieldSources = table.freeze({ pageName = "route" }),
				fields = table.freeze({
					pageName = "string?",
					playabilityStatus = "string?",
					universeId = "string",
					upsellName = "string"
				})
			})
		})
	})
})