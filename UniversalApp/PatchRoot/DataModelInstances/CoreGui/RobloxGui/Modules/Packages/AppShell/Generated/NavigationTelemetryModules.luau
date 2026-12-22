return table.freeze({
	table.freeze({
		domain = "Navigation",
		load = function()
			return require(script.Parent.NavigationTelemetry)
		end,
		events = table.freeze({
			buttonClick = table.freeze({
				eventName = "buttonClick",
				trigger = "timer",
				fields = table.freeze({ btn = "string", cstm = "string?" })
			})
		})
	})
})