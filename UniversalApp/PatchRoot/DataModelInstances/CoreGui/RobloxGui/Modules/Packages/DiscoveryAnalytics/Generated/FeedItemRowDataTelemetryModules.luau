return table.freeze({
	table.freeze({
		domain = "FeedItemRowData",
		load = function()
			return require(script.Parent.FeedItemRowDataTelemetry)
		end,
		events = table.freeze({
			feedItemRowDataHitCounter = table.freeze({
				eventName = "feedItemRowDataHitCounter",
				trigger = "timer",
				fields = table.freeze({})
			}),
			feedItemRowDataMissingCounter = table.freeze({
				eventName = "feedItemRowDataMissingCounter",
				trigger = "timer",
				fields = table.freeze({})
			})
		})
	})
})