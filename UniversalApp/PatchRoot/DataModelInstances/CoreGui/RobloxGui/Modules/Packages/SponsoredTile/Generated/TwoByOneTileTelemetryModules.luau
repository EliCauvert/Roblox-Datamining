return table.freeze({
	table.freeze({
		domain = "TwoByOneTile",
		load = function()
			return require(script.Parent.TwoByOneTileTelemetry)
		end,
		events = table.freeze({
			TwoByOneTileActivated = table.freeze({
				eventName = "TwoByOneTileActivated",
				trigger = "tap",
				fields = table.freeze({})
			}),
			TwoByOneTileCtaActivated = table.freeze({
				eventName = "TwoByOneTileCtaActivated",
				trigger = "tap",
				fields = table.freeze({})
			}),
			TwoByOneTileGameJoinInitiated = table.freeze({
				eventName = "TwoByOneTileGameJoinInitiated",
				trigger = "tap",
				fields = table.freeze({})
			}),
			TwoByOneTileViewGameDetailsActivated = table.freeze({
				eventName = "TwoByOneTileViewGameDetailsActivated",
				trigger = "tap",
				fields = table.freeze({})
			}),
			adClickout = table.freeze({
				eventName = "adClickout",
				trigger = "tap",
				fields = table.freeze({
					clickoutUrl = "string",
					encryptedTrackingData = "string",
					tileType = "string"
				})
			})
		})
	})
})