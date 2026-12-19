return table.freeze({
	table.freeze({
		domain = "SduiUsage",
		load = function()
			return require(script.Parent.SduiUsageTelemetry)
		end,
		events = table.freeze({
			sdui_param_usage = table.freeze({
				eventName = "sdui_param_usage",
				trigger = "timer",
				fieldSources = table.freeze({ page = "surfaceKey" }),
				fields = table.freeze({
					actionParams = "string",
					page = "string",
					props = "string",
					version = "string"
				})
			}),
			sdui_type_usage = table.freeze({
				eventName = "sdui_type_usage",
				trigger = "timer",
				fieldSources = table.freeze({ page = "surfaceKey" }),
				fields = table.freeze({
					actions = "string",
					components = "string",
					page = "string",
					version = "string"
				})
			})
		})
	})
})