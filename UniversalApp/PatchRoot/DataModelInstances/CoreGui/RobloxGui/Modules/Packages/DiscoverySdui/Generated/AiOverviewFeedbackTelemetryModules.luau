return table.freeze({
	table.freeze({
		domain = "AiOverviewFeedback",
		load = function()
			return require(script.Parent.AiOverviewFeedbackTelemetry)
		end,
		events = table.freeze({
			aiOverviewExplicitFeedback = table.freeze({
				eventName = "aiOverviewExplicitFeedback",
				trigger = "tap",
				fields = table.freeze({
					didSubmit = "boolean",
					feedbackText = "string?",
					query = "string",
					searchSessionId = "string",
					sentiment = "string"
				})
			}),
			aiOverviewSentiment = table.freeze({
				eventName = "aiOverviewSentiment",
				trigger = "tap",
				fields = table.freeze({
					query = "string",
					searchSessionId = "string",
					sentiment = "string",
					universeIds = "string?"
				})
			})
		})
	})
})