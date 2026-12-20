return table.freeze({
	table.freeze({
		domain = "NotInterested",
		load = function()
			return require(script.Parent.NotInterestedTelemetry)
		end,
		events = table.freeze({
			Discovery_NotInterestedMissingAppPage = table.freeze({
				eventName = "Discovery_NotInterestedMissingAppPage",
				trigger = "timer",
				fields = table.freeze({})
			}),
			Discovery_NotInterestedUserSignalFailed = table.freeze({
				eventName = "Discovery_NotInterestedUserSignalFailed",
				trigger = "timer",
				fields = table.freeze({})
			}),
			notInterestedFeedbackFormAction = table.freeze({
				eventName = "notInterestedFeedbackFormAction",
				trigger = "timer",
				fields = table.freeze({
					actionType = "string?",
					sortId = "string?",
					universeId = "string?"
				})
			})
		})
	})
})