return table.freeze({
	table.freeze({
		domain = "DiscoveryEventError",
		load = function()
			return require(script.Parent.DiscoveryEventErrorTelemetry)
		end,
		events = table.freeze({
			DiscoveryEventErrorLogger_ErrorCounter = table.freeze({
				eventName = "DiscoveryEventErrorLogger_ErrorCounter",
				trigger = "timer",
				fields = table.freeze({ errorType = "string" })
			}),
			DiscoveryEventErrorLogger_ErrorDetails = table.freeze({
				eventName = "DiscoveryEventErrorLogger_ErrorDetails",
				trigger = "timer",
				open = true,
				fields = table.freeze({ errorMessage = "string?", errorType = "string" })
			})
		})
	})
})