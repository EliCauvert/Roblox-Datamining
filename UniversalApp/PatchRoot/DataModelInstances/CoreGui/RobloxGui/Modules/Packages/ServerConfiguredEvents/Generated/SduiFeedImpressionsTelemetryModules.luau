return table.freeze({
	table.freeze({
		domain = "SduiFeedImpressions",
		load = function()
			return require(script.Parent.SduiFeedImpressionsTelemetry)
		end,
		events = table.freeze({
			sduiFeedImpressions = table.freeze({
				eventName = "sduiFeedImpressions",
				trigger = "timer",
				fieldSources = table.freeze({ pageContext = "route" }),
				fields = table.freeze({
					feedCollectionIds = "string?",
					feedComponentTypes = "string?",
					feedItemPositions = "string?",
					pageContext = "string?"
				})
			})
		})
	})
})