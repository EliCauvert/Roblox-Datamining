return table.freeze({
	table.freeze({
		domain = "PersistedValue",
		load = function()
			return require(script.Parent.PersistedValueTelemetry)
		end,
		events = table.freeze({
			discoveryClientAppStorageEmptyCache = table.freeze({
				eventName = "discoveryClientAppStorageEmptyCache",
				trigger = "timer",
				fieldSources = table.freeze({ cacheKey = "server" }),
				fields = table.freeze({ cacheKey = "string" })
			})
		})
	})
})