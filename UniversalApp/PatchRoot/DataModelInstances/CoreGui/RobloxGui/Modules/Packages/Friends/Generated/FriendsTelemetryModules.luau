return table.freeze({
	table.freeze({
		domain = "Friends",
		load = function()
			return require(script.Parent.FriendsTelemetry)
		end,
		events = table.freeze({
			FriendsSortFeFindFriendsResponse = table.freeze({
				eventName = "FriendsSortFeFindFriendsResponse",
				trigger = "timer",
				fields = table.freeze({
					friendIds = "string?",
					requestId = "string?",
					sortType = "string?"
				})
			}),
			FriendsSortFeGetAllOnlineFriendsResponse = table.freeze({
				eventName = "FriendsSortFeGetAllOnlineFriendsResponse",
				trigger = "timer",
				fields = table.freeze({
					friendIds = "string?",
					requestId = "string?",
					sortType = "string?"
				})
			}),
			FriendsSortFeRtnMessage = table.freeze({
				eventName = "FriendsSortFeRtnMessage",
				trigger = "timer",
				fields = table.freeze({
					friendIds = "string?",
					messageId = "string?",
					sortType = "string?",
					userId = "string?"
				})
			}),
			PresenceEventReceiverErrorEvent = table.freeze({
				eventName = "PresenceEventReceiverErrorEvent",
				trigger = "timer",
				fields = table.freeze({ errorMessage = "string?" })
			}),
			["PresenceEventReceiverErrorEvent.counter"] = table.freeze({
				eventName = "PresenceEventReceiverErrorEvent",
				trigger = "timer",
				fields = table.freeze({})
			}),
			PresencePropagationDelay = table.freeze({
				eventName = "PresencePropagationDelay",
				trigger = "timer",
				fieldSources = table.freeze({
					deviceCurrentTimestampEpochMs = "server",
					sessionChangedTimestampEpochMs = "server"
				}),
				fields = table.freeze({
					deviceCurrentTimestampEpochMs = "number",
					sessionChangedTimestampEpochMs = "number"
				})
			}),
			PresencePropagationDelayStat = table.freeze({
				eventName = "PresencePropagationDelayStat",
				nameFlag = "FStringPresencePropagationDelayMetricName",
				trigger = "timer",
				fields = table.freeze({})
			}),
			PresenceRefetchComparison = table.freeze({
				eventName = "PresenceRefetchComparison",
				trigger = "timer",
				fieldSources = table.freeze({
					comparisonTimestampMs = "server",
					fetchedFriendsCount = "server",
					newOnlinePresences = "server",
					oldOnlinePresences = "server",
					userId = "server"
				}),
				fields = table.freeze({
					comparisonTimestampMs = "number",
					fetchedFriendsCount = "number?",
					newOnlinePresences = "string",
					oldOnlinePresences = "string",
					userId = "number?"
				})
			}),
			PresenceRefetchComparisonCount = table.freeze({
				eventName = "PresenceRefetchComparisonCount",
				trigger = "timer",
				fields = table.freeze({})
			}),
			PresenceRefetchComparisonHasMismatch = table.freeze({
				eventName = "PresenceRefetchComparisonHasMismatch",
				trigger = "timer",
				fields = table.freeze({})
			}),
			PresenceRefetchComparisonMismatch = table.freeze({
				eventName = "PresenceRefetchComparisonMismatch",
				trigger = "timer",
				fieldSources = table.freeze({ mismatchKind = "constant" }),
				fields = table.freeze({ mismatchKind = "string" })
			}),
			PresenceRefetchComparisonTotal = table.freeze({
				eventName = "PresenceRefetchComparisonTotal",
				trigger = "timer",
				fields = table.freeze({})
			})
		})
	})
})