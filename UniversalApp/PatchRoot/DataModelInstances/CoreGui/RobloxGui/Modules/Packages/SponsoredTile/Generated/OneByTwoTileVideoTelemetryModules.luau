return table.freeze({
	table.freeze({
		domain = "OneByTwoTileVideo",
		load = function()
			return require(script.Parent.OneByTwoTileVideoTelemetry)
		end,
		events = table.freeze({
			OneByTwoTileVideoLoaded = table.freeze({
				eventName = "OneByTwoTileVideoLoaded",
				trigger = "change",
				fields = table.freeze({
					loadDurationSec = "number",
					nativeAdData = "string?",
					videoLengthSec = "number"
				})
			})
		})
	})
})