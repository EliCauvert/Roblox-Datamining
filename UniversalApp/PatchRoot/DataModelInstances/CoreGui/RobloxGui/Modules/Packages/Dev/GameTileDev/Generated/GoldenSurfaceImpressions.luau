return (table.freeze({
	["carousel-game-dual"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when game tiles become visible to the user",
					eventName = "gameImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for gameImpressions event recovery percentage",
					eventName = "gameImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				count = 2,
				kind = "appCounter",
				name = "Mac-GameImps-Home"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for itemImpressions event recovery percentage",
					eventName = "itemImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "carousel-game-dual",
		input = {
			appPage = "Home",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 123,
				collectionPosition = 2,
				contentType = "Game",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			indexes = { 1, 2 },
			legacy = true,
			legacyStartRow = 4,
			unifiedStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["carousel-game-dual-no-shadow"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when game tiles become visible to the user",
					eventName = "gameImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				count = 2,
				kind = "appCounter",
				name = "Mac-GameImps-Home"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "carousel-game-dual-no-shadow",
		input = {
			appPage = "Home",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 123,
				collectionPosition = 2,
				contentType = "Game",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			indexes = { 1, 2 },
			legacy = true,
			legacyStartRow = 4,
			unifiedStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = false,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = false,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["carousel-game-event-name"] = {
		calls = {
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest", "Points" },
					description = "SDUI custom impression event: gameImpressions",
					eventName = "gameImpressions",
					lastUpdated = { 26, 3, 17 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for itemImpressions event recovery percentage",
					eventName = "itemImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "carousel-game-event-name",
		input = {
			appPage = "Home",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 123,
				collectionPosition = 2,
				contentType = "Game",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			eventName = "gameImpressions",
			indexes = { 1, 2 },
			unifiedStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["carousel-non-game"] = {
		calls = {
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 7,
						collectionPosition = 1,
						contentType = "Other",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 7,
						collectionPosition = 1,
						contentType = "Other",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for itemImpressions event recovery percentage",
					eventName = "itemImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "carousel-non-game",
		input = {
			appPage = "Home",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 7,
				collectionPosition = 1,
				contentType = "Other",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			indexes = { 1, 2 },
			unifiedStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["dwell-end"] = {
		calls = {
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						collectionComponentType = "CollectionCarousel",
						collectionItemSize = "Medium",
						dwellTimesMs = "2000,2000",
						endReasons = "notVisible,collectionReplaced",
						gameSetTypeId = "123",
						itemComponentTypes = "GameTile,GameTile",
						lastPresentOffsetsMs = "2000,2000",
						maxObservationGapsMs = "500,500",
						measurementVersion = 1,
						positionsInRows = "1,2",
						precedingScanGapsMs = "0,0",
						rows = "1,1",
						rowsOnPage = "4,4",
						sampledEndTimestampsMs = "1700000003000,1700000003250",
						sampledStartTimestampsMs = "1700000001000,1700000001250",
						scanDebounceMs = 250,
						sortPos = 2,
						topicDataPositions = "7,-1",
						universeIds = "2001,2002",
						viewUuids = "view-1,view-2",
						visibleSampleCounts = "4,4"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Ends observed game tile dwell on opted-in SDUI collections",
					eventName = "gameDwellEnd",
					lastUpdated = { 26, 11, 3 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "dwell-end",
		input = {
			endings = {
				{
					duration = 2000,
					reason = "notVisible",
					timestamp = 1700000003000,
					view = {
						cell = 1,
						count = 4,
						item = {
							adFlag = 0,
							adId = "0",
							cell = 1,
							componentType = "GameTile",
							positionInRow = 1,
							rank = 7,
							row = 1,
							rowOnPage = 4,
							universeId = 2001
						},
						lastPresent = 3000,
						maxGap = 500,
						precedingGap = 0,
						start = 1000,
						startTimestamp = 1700000001000,
						uuid = "view-1"
					}
				},
				{
					duration = 2000,
					reason = "collectionReplaced",
					timestamp = 1700000003250,
					view = {
						cell = 2,
						count = 4,
						item = {
							adFlag = 1,
							adId = "ad-9",
							cell = 2,
							componentType = "GameTile",
							positionInRow = 2,
							rank = -1,
							row = 1,
							rowOnPage = 4,
							universeId = 2002
						},
						lastPresent = 3250,
						maxGap = 500,
						precedingGap = 0,
						start = 1250,
						startTimestamp = 1700000001250,
						uuid = "view-2"
					}
				}
			},
			pageContext = "Home",
			snapshot = {
				collectionComponentType = "CollectionCarousel",
				collectionItemSize = "Medium",
				gameSetTypeId = "123",
				measurementVersion = 1,
				scanDebounceMs = 250,
				sortPos = 2
			}
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["dwell-start"] = {
		calls = {
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						collectionComponentType = "CollectionCarousel",
						collectionItemSize = "Medium",
						gameSetTypeId = "123",
						itemComponentTypes = "GameTile,GameTile",
						measurementVersion = 1,
						positionsInRows = "1,2",
						precedingScanGapsMs = "0,0",
						rows = "1,1",
						rowsOnPage = "4,4",
						sampledStartTimestampsMs = "1700000001000,1700000001250",
						scanDebounceMs = 250,
						sortPos = 2,
						topicDataPositions = "7,-1",
						universeIds = "2001,2002",
						viewUuids = "view-1,view-2"
					},
					eventContext = "Home",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Starts observed game tile dwell on opted-in SDUI collections",
					eventName = "gameDwellStart",
					lastUpdated = { 26, 11, 3 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "dwell-start",
		input = {
			pageContext = "Home",
			snapshot = {
				collectionComponentType = "CollectionCarousel",
				collectionItemSize = "Medium",
				gameSetTypeId = "123",
				measurementVersion = 1,
				scanDebounceMs = 250,
				sortPos = 2
			},
			views = {
				{
					cell = 1,
					count = 4,
					item = {
						adFlag = 0,
						adId = "0",
						cell = 1,
						componentType = "GameTile",
						positionInRow = 1,
						rank = 7,
						row = 1,
						rowOnPage = 4,
						universeId = 2001
					},
					lastPresent = 3000,
					maxGap = 500,
					precedingGap = 0,
					start = 1000,
					startTimestamp = 1700000001000,
					uuid = "view-1"
				},
				{
					cell = 2,
					count = 4,
					item = {
						adFlag = 1,
						adId = "ad-9",
						cell = 2,
						componentType = "GameTile",
						positionInRow = 2,
						rank = -1,
						row = 1,
						rowOnPage = 4,
						universeId = 2002
					},
					lastPresent = 3250,
					maxGap = 500,
					precedingGap = 0,
					start = 1250,
					startTimestamp = 1700000001250,
					uuid = "view-2"
				}
			}
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["feed-empty"] = {
		calls = {},
		case = "feed-empty",
		input = {
			ids = {},
			pageContext = "Games",
			positions = {},
			types = {}
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["feed-length-mismatch"] = {
		calls = {
			{
				details = {
					feedCollectionIdsCount = 1,
					feedComponentTypesCount = 2,
					feedItemPositionsCount = 2
				},
				errorType = "SendSduiFeedImpressionsArrayLengthMismatch",
				kind = "reportError",
				message = "feedItemPositions (2), feedCollectionIds (1), and feedComponentTypes (2) must have equal length"
			}
		},
		case = "feed-length-mismatch",
		input = {
			ids = { "10" },
			pageContext = "Games",
			positions = { 1, 2 },
			types = { "CollectionCarousel", "CollectionGrid" }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["feed-three"] = {
		calls = {
			{
				args = {
					customFields = {
						feedCollectionIds = "10,11,12",
						feedComponentTypes = "CollectionCarousel,CollectionGrid,FilterPillsCarousel",
						feedItemPositions = "1,2,3",
						pageContext = "Games"
					},
					eventContext = "Games",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Feed-level section impressions for SDUI feed containers (e.g. SduiVerticalFeed)",
					eventName = "sduiFeedImpressions",
					lastUpdated = { 26, 5, 11 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "feed-three",
		input = {
			ids = { "10", "11", "12" },
			pageContext = "Games",
			positions = { 1, 2, 3 },
			types = {
				"CollectionCarousel",
				"CollectionGrid",
				"FilterPillsCarousel"
			}
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["filter-handler"] = {
		calls = {
			{
				eventContext = "Games",
				eventName = "filterImpressions",
				kind = "eventIngest",
				params = {
					absPositions = "1,2",
					filterIds = "f1,f2",
					gameSetTargetId = 9,
					gameSetTypeId = "55",
					selectedOptionContextTags = "tag-a,0",
					selectedOptionIds = "o1,",
					sortPos = 1
				}
			}
		},
		case = "filter-handler",
		input = {
			collection = {
				collectionId = 55,
				collectionPosition = 1,
				contentType = "Filter",
				gameSetTargetId = 9
			},
			datas = {
				{
					id = "f1",
					selectedOptionContextTag = "tag-a",
					selectedOptionId = "o1"
				},
				{ filterId = "f2" }
			},
			indexes = { 1, 2 }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["filter-handler-missing-item"] = {
		calls = {
			{
				appPage = "Games",
				details = {
					message = "Missing itemData at index 3",
					name = "SduiFilterImpressionsHandler"
				},
				errorType = "FailedToLogFilterImpressions",
				kind = "sduiLoggerError"
			},
			{
				eventContext = "Games",
				eventName = "filterImpressions",
				kind = "eventIngest",
				params = {
					absPositions = "1",
					filterIds = "f1",
					gameSetTargetId = 9,
					gameSetTypeId = "55",
					selectedOptionContextTags = "tag-a",
					selectedOptionIds = "o1",
					sortPos = 1
				}
			}
		},
		case = "filter-handler-missing-item",
		input = {
			collection = {
				collectionId = 55,
				collectionPosition = 1,
				contentType = "Filter",
				gameSetTargetId = 9
			},
			datas = {
				{
					id = "f1",
					selectedOptionContextTag = "tag-a",
					selectedOptionId = "o1"
				},
				{ filterId = "f2" }
			},
			indexes = { 1, 3 }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["filter-handler-no-collection"] = {
		calls = {
			{
				appPage = "Games",
				details = {
					message = "Missing collectionAnalyticsData",
					name = "SduiFilterImpressionsHandler"
				},
				errorType = "FailedToLogFilterImpressions",
				kind = "sduiLoggerError"
			}
		},
		case = "filter-handler-no-collection",
		input = {
			datas = {
				{
					id = "f1",
					selectedOptionContextTag = "tag-a",
					selectedOptionId = "o1"
				},
				{ filterId = "f2" }
			},
			indexes = { 1 }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["filter-plain-sender"] = {
		calls = {
			{
				eventContext = "Games",
				eventName = "filterImpressions",
				kind = "eventIngest",
				params = {
					absPositions = "1,2",
					filterIds = "f1,f2",
					gameSetTargetId = 9,
					gameSetTypeId = "55",
					selectedOptionContextTags = "tag-a,0",
					selectedOptionIds = "o1,o2",
					sortPos = 1
				}
			}
		},
		case = "filter-plain-sender",
		input = {
			filters = {
				{
					filterId = "f1",
					filterOptions = {
						{ optionContextTag = "tag-a", optionId = "o1" },
						{ optionId = "o2" }
					},
					selectedOptionId = "o1"
				},
				{
					filterId = "f2",
					filterOptions = { { optionId = "o2" } },
					selectedOptionId = "o2"
				}
			},
			indexes = { 1, 2 },
			pageContext = "Games"
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["grid-game-dual"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rows = "1,1",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when game tiles become visible to the user",
					eventName = "gameImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rows = "1,1",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for gameImpressions event recovery percentage",
					eventName = "gameImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				count = 2,
				kind = "appCounter",
				name = "Mac-GameImps-Games"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for itemImpressions event recovery percentage",
					eventName = "itemImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "grid-game-dual",
		input = {
			appPage = "Games",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 123,
				collectionPosition = 2,
				contentType = "Game",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			indexes = { 1, 2 },
			legacy = true,
			legacyItemsPerRow = 3,
			legacyStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["grid-game-dual-start-row"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rows = "1,1",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when game tiles become visible to the user",
					eventName = "gameImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						absPositions = "1,2",
						adFlags = "0,1",
						adIds = "0,ad-9",
						componentType = "GameTile",
						contentType = "Game",
						gameSetTypeId = "123",
						hasSponsoredContent = true,
						interactionUuid = "<GenerateGUID>",
						locale = "en-us",
						positionsInRows = "1,2",
						rootPlaceIds = "1001,1002",
						rows = "1,1",
						rowsOnPage = "4,4",
						sortPos = 2,
						tileBadgeContexts = "0,0",
						tileTypes = "GameTile,GameTile",
						topicDataPositions = "7,8",
						universeIds = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for gameImpressions event recovery percentage",
					eventName = "gameImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				count = 2,
				kind = "appCounter",
				name = "Mac-GameImps-Games"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Fires when items become visible to the user, primarily through SDUI",
					eventName = "itemImpressions",
					lastUpdated = { 26, 2, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			},
			{
				args = {
					customFields = {
						adFlag_arr = "false,true",
						adId_arr = ",ad-9",
						collectionComponentType = "CollectionCarousel",
						collectionId = 123,
						collectionPosition = 2,
						contentType = "Game",
						feedRowNumbers = "4,4",
						itemComponentType_arr = "GameTile,GameTile",
						itemIds = "g1,g2",
						itemPositions = "1,2",
						itemsPerRow = 3,
						placeId_arr = "1001,1002",
						positionsInRow = "1,2",
						positionsInTopic = "1,2",
						rowNumbers = "1,1",
						tileType_arr = "GameTile,GameTile",
						topicContentsIndex_arr = "7,8",
						totalNumberOfItems = 5,
						universeId_arr = "2001,2002"
					},
					eventContext = "Games",
					legacyOverrideTargetForEventIngest = "client",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Shadow traffic for itemImpressions event recovery percentage",
					eventName = "itemImpressionsShadow",
					lastUpdated = { 26, 3, 4 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "grid-game-dual-start-row",
		input = {
			appPage = "Games",
			collection = {
				collectionComponentType = "CollectionCarousel",
				collectionId = 123,
				collectionPosition = 2,
				contentType = "Game",
				itemsPerRow = 3,
				totalNumberOfItems = 5
			},
			datas = {
				{
					adFlag = "false",
					id = "g1",
					itemComponentType = "GameTile",
					itemPosition = 1,
					placeId = 1001,
					tileType = "GameTile",
					topicContentsIndex = 7,
					universeId = 2001
				},
				{
					adFlag = "true",
					adId = "ad-9",
					id = "g2",
					itemComponentType = "GameTile",
					itemPosition = 2,
					placeId = 1002,
					tileType = "GameTile",
					topicContentsIndex = 8,
					universeId = 2002
				},
				{
					adFlag = "false",
					id = "g3",
					itemComponentType = "GameTile",
					itemPosition = 3,
					placeId = 1003,
					tileType = "GameTile",
					topicContentsIndex = 9,
					universeId = 2003
				}
			},
			indexes = { 1, 2 },
			legacy = true,
			legacyItemsPerRow = 3,
			legacyStartRow = 4,
			unifiedStartRow = 4
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["play-button-message"] = {
		calls = {
			{
				args = {
					customFields = {
						contextualMessage = "Early access",
						playabilityStatus = "Playable",
						universeId = "2001"
					},
					eventContext = "ExperienceTile",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Impressions for play button contextual message",
					eventName = "playButtonContextualMessageImpression",
					lastUpdated = { 26, 5, 6 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "play-button-message",
		input = {
			eventContext = "ExperienceTile",
			params = {
				contextualMessage = "Early access",
				playabilityStatus = "Playable",
				universeId = "2001"
			}
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["play-button-message-invalid"] = {
		calls = {
			{
				errorType = "PlayButtonContextualMessageImpressionInvalidInterface",
				kind = "reportError",
				message = "[interface] bad value for contextualMessage:\n\tstring expected, got nil"
			},
			{
				args = {
					customFields = { universeId = "2001" },
					eventContext = "GameDetail",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Impressions for play button contextual message",
					eventName = "playButtonContextualMessageImpression",
					lastUpdated = { 26, 5, 6 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "play-button-message-invalid",
		input = {
			eventContext = "GameDetail",
			params = { universeId = "2001" }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	},
	["play-button-message-no-status"] = {
		calls = {
			{
				args = {
					customFields = { contextualMessage = "Join friends", universeId = "2001" },
					eventContext = "GameDetail",
					standardizedFields = {
						Enum.TelemetryStandardizedField.AddSessionInfo,
						Enum.TelemetryStandardizedField.AddOsInfo
					}
				},
				config = {
					backends = { "EventIngest" },
					description = "Impressions for play button contextual message",
					eventName = "playButtonContextualMessageImpression",
					lastUpdated = { 26, 5, 6 },
					throttlingPercentage = 10000
				},
				kind = "LogEvent"
			}
		},
		case = "play-button-message-no-status",
		input = {
			eventContext = "GameDetail",
			params = { contextualMessage = "Join friends", universeId = "2001" }
		},
		provenance = {
			cases = "dev/golden/surface-impressions/capture.cases.lua",
			casesSha256 = "9e65d7a915cee2f8c8ac97fb480bcdfdca1e70a0524e83573797ca10a0229030",
			date = "2026-11-30",
			flags = {
				LuaAppGameEventsTelemetryServiceShadowTraffic = true,
				LuaAppGameImpressionsMobileAdsId = false,
				LuaAppItemEventsTelemetryServiceShadowTraffic = true,
				LuaAppMigrateGameEventsTelemetryService = true,
				LuaAppMigrateItemEventsTelemetryService = true
			},
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/server-driven-ui/src/Analytics/sendLegacyGameImpressionsForSdui.lua",
			source = "capture.sh"
		}
	}
}))