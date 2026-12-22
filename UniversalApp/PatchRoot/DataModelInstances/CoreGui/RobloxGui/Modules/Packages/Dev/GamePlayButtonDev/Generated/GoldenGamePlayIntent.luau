return (table.freeze({
	["experience-tile"] = {
		calls = {
			{
				backends = { "EventIngest" },
				customFields = {
					actionType = "PlayButtonClick",
					contentType = "Game",
					feedRowNumber = 3,
					gameSetTypeId = "100",
					interactionUuid = "<GenerateGUID>",
					pageName = "Games",
					placeId = "20",
					positionInRow = 2,
					referralSource = "Games",
					rootPlaceId = 20,
					rowNumber = 1,
					sortEntryIndex = "4",
					sortIndex = "3",
					tileType = "GameTile",
					universeId = "2"
				},
				eventContext = "ExperienceTile",
				eventName = "gamePlayIntent",
				kind = "logEvent",
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddSessionInfo,
					Enum.TelemetryStandardizedField.AddOsInfo
				},
				throttlingPercentage = 10000
			}
		},
		case = "experience-tile",
		input = {
			eventContext = "ExperienceTile",
			eventDetails = {
				actionType = "PlayButtonClick",
				feedRowNumber = 3,
				gameSetTypeId = "100",
				pageName = "Games",
				placeId = "20",
				positionInRow = 2,
				referralSource = "Games",
				rootPlaceId = 20,
				rowNumber = 1,
				sortEntryIndex = "4",
				sortIndex = "3",
				tileType = "GameTile",
				universeId = "2"
			}
		},
		provenance = {
			cases = "dev/golden/game-play-button/capture.cases.lua",
			casesSha256 = "9d6fd6ab90b63d7d0e4759300cef7a62d17506ca8dcbfdd282b0cca6024bc96c",
			date = "2026-11-13",
			flags = {
				LuaAppDemoModePlayButtonTelemetry2 = true,
				LuaAppGameEventsTelemetryServiceShadowTraffic = false,
				LuaAppGamePlayIntentEventMobileAdsId = false,
				LuaAppMigrateGameEventsTelemetryService = true
			},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/discovery/discovery-analytics/src/Events/gamePlayIntent.lua",
			source = "capture.sh"
		}
	},
	["play-button"] = {
		calls = {
			{
				backends = { "EventIngest" },
				customFields = {
					actionType = "PlayButtonClick",
					contentType = "Game",
					interactionUuid = "<GenerateGUID>",
					placeId = "10",
					referralSource = "Games",
					rootPlaceId = 10,
					universeId = "1"
				},
				eventContext = "PlayButton",
				eventName = "gamePlayIntent",
				kind = "logEvent",
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddSessionInfo,
					Enum.TelemetryStandardizedField.AddOsInfo
				},
				throttlingPercentage = 10000
			}
		},
		case = "play-button",
		input = {
			eventContext = "PlayButton",
			eventDetails = {
				placeId = "10",
				referralSource = "Games",
				rootPlaceId = 10,
				universeId = "1"
			}
		},
		provenance = {
			cases = "dev/golden/game-play-button/capture.cases.lua",
			casesSha256 = "9d6fd6ab90b63d7d0e4759300cef7a62d17506ca8dcbfdd282b0cca6024bc96c",
			date = "2026-11-13",
			flags = {
				LuaAppDemoModePlayButtonTelemetry2 = true,
				LuaAppGameEventsTelemetryServiceShadowTraffic = false,
				LuaAppGamePlayIntentEventMobileAdsId = false,
				LuaAppMigrateGameEventsTelemetryService = true
			},
			luaApps = "2a6ddeebe3444d32cbfa012fbd4d698e8e424e65",
			module = "modules/discovery/discovery-analytics/src/Events/gamePlayIntent.lua",
			source = "capture.sh"
		}
	}
}))