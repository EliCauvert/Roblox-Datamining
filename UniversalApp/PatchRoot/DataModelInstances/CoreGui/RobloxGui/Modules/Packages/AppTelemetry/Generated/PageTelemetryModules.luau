return table.freeze({
	table.freeze({
		domain = "Page",
		load = function()
			return require(script.Parent.PageTelemetry)
		end,
		events = table.freeze({
			luaPageLoad = table.freeze({
				eventName = "luaPageLoad",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					detail = "string?",
					locale = "string",
					page = "string",
					previousDetail = "string|number?",
					previousPage = "string?"
				})
			}),
			luaPageUnload = table.freeze({
				eventName = "luaPageUnload",
				trigger = "timer",
				fieldSources = table.freeze({ page = "route" }),
				fields = table.freeze({
					detail = "string?",
					locale = "string",
					nextDetail = "string|number?",
					nextPage = "string",
					page = "string",
					timeOnPage = "number"
				})
			}),
			pageHeartbeat = table.freeze({
				eventName = "pageHeartbeat",
				trigger = "timer",
				fields = table.freeze({ url = "string?" })
			}),
			userInteractions = table.freeze({
				eventName = "userInteractions",
				trigger = "timer",
				fields = table.freeze({})
			})
		})
	})
})