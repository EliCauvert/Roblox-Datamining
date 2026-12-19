return table.freeze({
	table.freeze({
		domain = "BackToTop",
		load = function()
			return require(script.Parent.BackToTopTelemetry)
		end,
		events = table.freeze({
			backToTopClick = table.freeze({
				eventName = "backToTopClick",
				trigger = "timer",
				fields = table.freeze({})
			})
		})
	})
})