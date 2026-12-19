return table.freeze({
	table.freeze({
		domain = "PlayIntent",
		load = function()
			return require(script.Parent.PlayIntentTelemetry)
		end,
		events = table.freeze({
			gamePlayIntent = table.freeze({
				eventName = "gamePlayIntent",
				trigger = "timer",
				open = true,
				fieldSources = table.freeze({ pageName = "route+appPage" }),
				fields = table.freeze({
					actionType = "string?",
					appliedFilters = "string?",
					contentType = "string?",
					conversationId = "string?",
					feedRowNumber = "number?",
					friendId = "string?",
					gameSetTargetId = "number?",
					gameSetTypeId = "string?",
					heroUnitId = "string?",
					interactionUuid = "string?",
					joinAttemptId = "string?",
					launchData = "string?",
					linkId = "string?",
					linkStatus = "string?",
					linkType = "string?",
					loadSource = "string?",
					mobileAdvertisingId = "string?",
					nativeAdData = "string?",
					pageName = "string?",
					placeId = "string?",
					positionInRow = "number?",
					referralSource = "string?",
					rootPlaceId = "number?",
					rowNumber = "number?",
					rowOnPage = "number?",
					sortEntryIndex = "string?",
					sortIndex = "string?",
					sortSubId = "string?",
					tileType = "string?",
					topicDataPosition = "number?",
					universeId = "string?"
				})
			}),
			invalidPlayIntent = table.freeze({
				eventName = "invalidPlayIntent",
				trigger = "timer",
				fieldSources = table.freeze({ pageName = "route" }),
				fields = table.freeze({
					pageName = "string?",
					playButtonState = "string?",
					playabilityStatus = "string?",
					universeId = "string?"
				})
			}),
			playButtonLoadingDuration = table.freeze({
				eventName = "playButtonLoadingDuration",
				trigger = "timer",
				fieldSources = table.freeze({ pageName = "route" }),
				fields = table.freeze({
					durationMs = "number?",
					endPlayButtonState = "string?",
					endPlayabilityStatus = "string?",
					endReason = "string?",
					pageName = "string?",
					universeId = "string?"
				})
			})
		})
	})
})