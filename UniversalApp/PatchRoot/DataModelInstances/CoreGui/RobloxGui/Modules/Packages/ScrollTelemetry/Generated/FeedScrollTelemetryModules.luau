return table.freeze({
	table.freeze({
		domain = "FeedScroll",
		load = function()
			return require(script.Parent.FeedScrollTelemetry)
		end,
		events = table.freeze({
			feedScroll = table.freeze({
				eventName = "feedScroll",
				trigger = "timer",
				fields = table.freeze({
					direction = "string?",
					distance = "number?",
					gameSetTargetId = "number?",
					gameSetTypeId = "string?",
					screenSizeX = "number?",
					screenSizeY = "number?",
					scrollAreaSize = "number?",
					scrollDepth = "number?",
					scrollDuration = "number?",
					sortPos = "number?",
					startDepth = "number?",
					startPos = "number?"
				})
			})
		})
	})
})