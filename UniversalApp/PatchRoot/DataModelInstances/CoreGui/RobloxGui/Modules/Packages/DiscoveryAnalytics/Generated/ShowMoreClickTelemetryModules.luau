return table.freeze({
	table.freeze({
		domain = "ShowMoreClick",
		load = function()
			return require(script.Parent.ShowMoreClickTelemetry)
		end,
		events = table.freeze({
			showMoreClick = table.freeze({
				eventName = "showMoreClick",
				trigger = "tap",
				fields = table.freeze({
					newVisibleRows = "number?",
					previousVisibleRows = "number?",
					sortIndex = "number?",
					topicId = "string?",
					totalNumberOfRows = "number?",
					visibleRowsPerReveal = "number?"
				})
			})
		})
	})
})