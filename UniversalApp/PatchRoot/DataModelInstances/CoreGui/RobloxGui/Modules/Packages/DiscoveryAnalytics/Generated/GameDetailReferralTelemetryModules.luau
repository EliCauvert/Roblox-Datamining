return table.freeze({
	table.freeze({
		domain = "GameDetailReferral",
		load = function()
			return require(script.Parent.GameDetailReferralTelemetry)
		end,
		events = table.freeze({
			gameDetailReferral = table.freeze({
				eventName = "gameDetailReferral",
				trigger = "timer",
				open = true,
				fields = table.freeze({
					absolutePosition = "number?",
					actionType = "string?",
					ad = "string?",
					appliedFilters = "string?",
					contentType = "string?",
					conversationId = "number?",
					friendId = "string?",
					fromWhere = "string?",
					gameSetTargetId = "number?",
					gameSetTypeId = "string?",
					heroUnitId = "string?",
					interactionUuid = "string?",
					isAd = "string?",
					isSdui = "string?",
					loadSource = "string?",
					locale = "string?",
					nativeAdData = "string?",
					navigationUniverseId = "string?",
					pg = "string?",
					pid = "number|string?",
					pos = "number?",
					position = "number?",
					positionInRow = "number?",
					refId = "string?",
					refSongId = "string?",
					rowNumber = "number?",
					rowOnPage = "number?",
					seeAllFlag = "number?",
					shareLinkId = "string?",
					shareLinkType = "string?",
					sortPos = "number?",
					sortSubId = "string?",
					src = "string?",
					tileType = "string?",
					tis = "number?",
					topicDataPosition = "number?",
					universeId = "string|number?"
				})
			})
		})
	})
})