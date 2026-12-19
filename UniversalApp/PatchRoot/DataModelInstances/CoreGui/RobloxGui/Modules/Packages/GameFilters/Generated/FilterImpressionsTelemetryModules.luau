return table.freeze({
	table.freeze({
		domain = "FilterImpressions",
		load = function()
			return require(script.Parent.FilterImpressionsTelemetry)
		end,
		events = table.freeze({
			filterImpressions = table.freeze({
				eventName = "filterImpressions",
				trigger = "timer",
				fields = table.freeze({
					absPositions = "string?",
					filterIds = "string?",
					gameSetTargetId = "number?",
					gameSetTypeId = "string?",
					selectedOptionContextTags = "string?",
					selectedOptionIds = "string?",
					sortPos = "number?"
				})
			})
		})
	})
})