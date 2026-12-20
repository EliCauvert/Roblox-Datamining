return table.freeze({
	table.freeze({
		domain = "Sessionization",
		load = function()
			return require(script.Parent.SessionizationTelemetry)
		end,
		events = table.freeze({
			LuaAppNavigation_AnalyticsUnmapped = table.freeze({
				eventName = "LuaAppNavigation_AnalyticsUnmapped",
				fieldSources = table.freeze({ route = "route" }),
				fields = table.freeze({ route = "string" })
			})
		})
	})
})