return table.freeze({
	table.freeze({
		domain = "InteractionFeedback",
		load = function()
			return require(script.Parent.InteractionFeedbackTelemetry)
		end,
		events = table.freeze({
			hapticTriggerAttempt = table.freeze({
				eventName = "hapticTriggerAttempt",
				trigger = "timer",
				open = true,
				fieldSources = table.freeze({
					contextKey = "constant",
					hapticEnabledByUser = "server",
					hapticStrength = "server",
					hapticType = "constant",
					interactionType = "constant"
				}),
				fields = table.freeze({
					contextKey = "string",
					hapticEnabledByUser = "boolean",
					hapticStrength = "number",
					hapticType = "string",
					interactionType = "string"
				})
			})
		})
	})
})