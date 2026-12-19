return table.freeze({
	table.freeze({
		domain = "VideoPlayback",
		load = function()
			return require(script.Parent.VideoPlaybackTelemetry)
		end,
		events = table.freeze({
			EdpVideoPreviewBlockingStatus = table.freeze({
				eventName = "EdpVideoPreviewBlockingStatus",
				trigger = "mount",
				fieldSources = table.freeze({ pageContext = "route" }),
				fields = table.freeze({
					availableRam = "number?",
					isBlockedByAvailableRam = "boolean?",
					isBlockedByDevice = "boolean?",
					isBlockedByManufacturer = "boolean?",
					isBlockedByMaxMemory = "boolean?",
					pageContext = "string",
					universeId = "string"
				})
			}),
			discoveryVideoEnd = table.freeze({
				eventName = "discoveryVideoEnd",
				trigger = "timer",
				fields = table.freeze({
					contentType = "string?",
					endReason = "string",
					gameSetTypeId = "string?",
					isMoment = "boolean?",
					nativeAdData = "string?",
					playbackTime = "number",
					rootPlaceId = "string?",
					sortPos = "number?",
					targetUniverseId = "string?",
					tileType = "string?",
					universeId = "string?",
					videoAssetId = "string",
					videoPlaybackSessionId = "string"
				})
			}),
			discoveryVideoLoadEvent = table.freeze({
				eventName = "discoveryVideoLoadEvent",
				trigger = "timer",
				fields = table.freeze({
					contentType = "string?",
					gameSetTypeId = "string?",
					isMoment = "boolean?",
					loadTime = "number",
					nativeAdData = "string?",
					rootPlaceId = "string?",
					sortPos = "number?",
					tileType = "string?",
					totalDuration = "number",
					universeId = "string?",
					videoAssetId = "string",
					videoPlaybackSessionId = "string"
				})
			}),
			discoveryVideoLoop = table.freeze({
				eventName = "discoveryVideoLoop",
				trigger = "timer",
				fields = table.freeze({
					contentType = "string?",
					gameSetTypeId = "string?",
					isMoment = "boolean?",
					nativeAdData = "string?",
					rootPlaceId = "string?",
					sortPos = "number?",
					tileType = "string?",
					universeId = "string?",
					videoAssetId = "string",
					videoPlaybackSessionId = "string"
				})
			}),
			discoveryVideoPlay = table.freeze({
				eventName = "discoveryVideoPlay",
				trigger = "timer",
				fields = table.freeze({
					contentType = "string?",
					gameSetTypeId = "string?",
					isMoment = "boolean?",
					nativeAdData = "string?",
					rootPlaceId = "string?",
					sortPos = "number?",
					tileType = "string?",
					universeId = "string?",
					videoAssetId = "string",
					videoPlaybackSessionId = "string"
				})
			}),
			videoEngagementEvent = table.freeze({
				eventName = "videoEngagementEvent",
				trigger = "tap",
				fields = table.freeze({
					actionType = "string",
					destination = "string?",
					impressionId = "string?",
					isAudible = "boolean?",
					isFullscreen = "boolean?",
					isVisible = "boolean?",
					loadTime = "number?",
					playbackSessionId = "string?",
					scrubEndTime = "number?",
					scrubStartTime = "number?",
					source = "string",
					sourceId = "string",
					videoAssetDuration = "number?",
					videoAssetId = "string",
					videoEngagementEventType = "string",
					volumeLevel = "number?"
				})
			})
		})
	})
})