return (table.freeze({
	["game-details"] = {
		calls = {
			{
				eventContext = "recommended",
				eventParams = {
					absPositions = "1,2",
					hasSponsoredContent = false,
					locale = "en-us",
					refId = "ref-1",
					rootPlaceIds = "1701,1702",
					tileBadgeContexts = "0,0",
					tileTypes = "GameTile,GameTile",
					topicDataPositions = "1,2",
					universeIds = "2701,2702"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 2,
				eventContext = "recommended",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "game-details",
		input = {
			entries = {
				{
					entry = { placeId = "1701", universeId = "2701" },
					index = 1
				},
				{
					entry = { placeId = "1702", universeId = "2702" },
					index = 2
				}
			},
			entryPoint = "sendFromGameDetails",
			impressionsToSend = { 1, 2 },
			refId = "ref-1"
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["mobile-ads-id-off"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "1",
					componentType = "GameTile",
					gameSetTypeId = "sort-ads-id",
					hasSponsoredContent = false,
					locale = "en-us",
					positionsInRows = "1",
					rootPlaceIds = "1501",
					rowsOnPage = "1",
					sortPos = 1,
					tileBadgeContexts = "0",
					tileTypes = "GameTile",
					topicDataPositions = "1",
					universeIds = "2501"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 1,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "mobile-ads-id-off",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = { placeId = "1501", universeId = "2501" },
					index = 1
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-ads-id",
			impressionsToSend = { 1 },
			isGridTiles = false,
			sortPos = 1,
			startRow = 1,
			storage = { MobileAdvertisingId = "mobile-ad-1" }
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["mobile-ads-id-on"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "1",
					componentType = "GameTile",
					gameSetTypeId = "sort-ads-id",
					hasSponsoredContent = false,
					locale = "en-us",
					mobileAdvertisingId = "mobile-ad-1",
					positionsInRows = "1",
					rootPlaceIds = "1501",
					rowsOnPage = "1",
					sortPos = 1,
					tileBadgeContexts = "0",
					tileTypes = "GameTile",
					topicDataPositions = "1",
					universeIds = "2501"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 1,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "mobile-ads-id-on",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = { placeId = "1501", universeId = "2501" },
					index = 1
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-ads-id",
			impressionsToSend = { 1 },
			isGridTiles = false,
			sortPos = 1,
			startRow = 1,
			storage = { MobileAdvertisingId = "mobile-ad-1" }
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = true },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	search = {
		calls = {
			{
				eventContext = "SearchPage",
				eventParams = {
					absPositions = "2,3",
					adFlags = "0,1",
					adIds = "0,ad-search",
					componentType = "GameTile",
					emphasisFlag = 0,
					gameSetTypeId = "sort-search",
					hasSponsoredContent = true,
					locale = "en-us",
					positionsInRows = "2,1",
					rootPlaceIds = "1602,1603",
					rows = "1,2",
					rowsOnPage = "1,2",
					searchUuid = "search-uuid",
					seeAllFlag = 0,
					sortPos = 1,
					tileBadgeContexts = "0,0",
					tileTypes = "GameTile,GameTile",
					topicDataPositions = "2,3",
					universeIds = "2602,2603"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 2,
				eventContext = "SearchPage",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "search",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = { placeId = "1602", universeId = "2602" },
					index = 2
				},
				{
					entry = {
						adId = "ad-search",
						isSponsored = true,
						placeId = "1603",
						universeId = "2603"
					},
					index = 3
				}
			},
			entryPoint = "sendFromSearch",
			eventContext = "SearchPage",
			impressionsToSend = { 2, 3 },
			isGridTiles = false,
			itemsPerRow = 2,
			searchParams = {
				emphasisFlag = 0,
				gameSetTypeId = "sort-search",
				searchUuid = "search-uuid",
				seeAllFlag = 0,
				sortPos = 1
			},
			startRowNumber = 1
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["see-all"] = {
		calls = {
			{
				details = { entryIndex = 2, pageContext = "Games" },
				errorType = "SponsoredGamePreviewVideoEligibleImpressionOutsideHome",
				kind = "reportError",
				message = "A sponsored GPV-eligible tile was impressed outside Home; exposure was suppressed"
			},
			{
				eventContext = "Games",
				eventParams = {
					absPositions = "1,2",
					adFlags = "0,1",
					adIds = "0,ad-see-all",
					analyticsData = { contentKey_arr = "see-all-1,0" },
					appliedFilters = "filter-see-all",
					footerLocalizationKeys = "0,0",
					footerTextLiterals = "0,0",
					gameSetTargetId = 9,
					gameSetTypeId = "sort-see-all",
					hasSponsoredContent = true,
					locale = "en-us",
					pageId = "page-see-all",
					rootPlaceIds = "1801,1802",
					seeAllFlag = 1,
					thumbnailAssetIds = "0,0",
					thumbnailListIds = "0,0",
					tileBadgeContexts = "0,0",
					tileTypes = "GameTile,GameTile",
					topicDataPositions = "1,2",
					universeIds = "2801,2802",
					videoIsMoment_arr = "0,0",
					videoThumbnailAssetIds = "0,0"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 2,
				eventContext = "Games",
				kind = "reportGameImpressionCounts",
				seeAllFlag = 1
			}
		},
		case = "see-all",
		input = {
			appliedFilters = "filter-see-all",
			entries = {
				{
					entry = {
						analyticsData = { contentKey = "see-all-1" },
						placeId = "1801",
						universeId = "2801"
					},
					index = 1
				},
				{
					entry = {
						adId = "ad-see-all",
						isSponsored = true,
						placeId = "1802",
						sponsoredGamePreviewVideoEligible = true,
						universeId = "2802"
					},
					index = 2
				}
			},
			entryPoint = "sendFromSeeAll",
			eventContext = "Games",
			gameSetTargetId = 9,
			gameSortId = "sort-see-all",
			impressionsToSend = { 1, 2 },
			isGridTiles = true,
			pageId = "page-see-all"
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["topic-blank-tile"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				details = { entryIndex = 1, gameSortId = "sort-blank" },
				errorType = "InvalidGameImpressionCollectionItemType",
				kind = "reportError",
				message = "An impression for a blank tile was attempted to be logged, which should not happen."
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "2",
					componentType = "GameTile",
					gameSetTypeId = "sort-blank",
					hasSponsoredContent = false,
					locale = "en-us",
					positionsInRows = "2",
					rootPlaceIds = "1302",
					rowsOnPage = "6",
					sortPos = 5,
					tileBadgeContexts = "0",
					tileTypes = "TwoByOneTile",
					topicDataPositions = "2",
					universeIds = "2302"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 1,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "topic-blank-tile",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = {
						gameCollectionItemTypeOverride = "Blank",
						placeId = "1301",
						universeId = "2301"
					},
					index = 1
				},
				{
					entry = {
						gameCollectionItemTypeOverride = "TwoByOneTile",
						placeId = "1302",
						universeId = "2302"
					},
					index = 2
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-blank",
			impressionsToSend = { 1, 2 },
			isGridTiles = false,
			sortPos = 5,
			startRow = 6
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["topic-carousel"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "1,2",
					componentType = "GameTile",
					gameSetTypeId = "sort-carousel",
					hasSponsoredContent = false,
					locale = "en-us",
					positionsInRows = "1,5",
					rootPlaceIds = "1001,1002",
					rowsOnPage = "4,4",
					sortPos = 3,
					sortSubId = "sub-1",
					tileBadgeContexts = "0,0",
					tileTypes = "GameTile,GameTile",
					topicDataPositions = "1,7",
					universeIds = "2001,2002"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 2,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "topic-carousel",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = { placeId = "1001", universeId = "2001" },
					index = 1
				},
				{
					entry = {
						placeId = "1002",
						topicContentsIndex = 7,
						uiIndex = 5,
						universeId = "2002"
					},
					index = 2
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-carousel",
			impressionsToSend = { 1, 2 },
			isGridTiles = false,
			sortPos = 3,
			sortSubId = "sub-1",
			startRow = 4
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["topic-grid"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				eventContext = "Games",
				eventParams = {
					absPositions = "1,2,4,5",
					analyticsData = {
						contentKey_arr = "a1,a2,0,0",
						otherKey_arr = "o1,0,0,0",
						sortKey = "sort-value"
					},
					appliedFilters = "filter-a",
					componentType = "GameTile",
					footerLocalizationKeys = "Key.Footer,0,0,0",
					footerTextLiterals = "footer-1,0,entry-footer-4,0",
					gameSetTargetId = 77,
					gameSetTypeId = "sort-grid",
					hasSponsoredContent = false,
					loadSource = "load-1",
					locale = "en-us",
					pageId = "page-1",
					positionsInRows = "1,2,1,2",
					rootPlaceIds = "1101,1102,1104,1105",
					rows = "1,1,2,2",
					rowsOnPage = "2,2,3,3",
					sortPos = 1,
					thumbnailAssetIds = "img-1,0,thumb-4,wide-image-5",
					thumbnailListIds = "list-1,0,thumb-list-4,wide-list-5",
					tileBadgeContexts = "0,0,0,0",
					tileTypes = "GameTile,GameTile,GameTile,GameTile",
					topicDataPositions = "1,2,4,5",
					universeIds = "2101,2102,2104,2105",
					videoIsMoment_arr = "0,0,0,0",
					videoThumbnailAssetIds = "0,0,vthumb-4,wide-video-5"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 4,
				eventContext = "Games",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "topic-grid",
		input = {
			appliedFilters = "filter-a",
			componentType = "GameTile",
			entries = {
				{
					entry = {
						analyticsData = { contentKey = "a1", otherKey = "o1" },
						footer = {
							analytics = { locKey = "Key.Footer", textLiteral = "footer-1" }
						},
						placeId = "1101",
						primaryWideImageAssetId = "img-1",
						primaryWideImageListId = "list-1",
						universeId = "2101"
					},
					index = 1
				},
				{
					entry = {
						analyticsData = { contentKey = "a2" },
						placeId = "1102",
						universeId = "2102"
					},
					index = 2
				},
				{
					entry = {
						footer = { analytics = { textLiteral = "entry-footer-4" } },
						placeId = "1104",
						thumbnailAssetId = "thumb-4",
						thumbnailListId = "thumb-list-4",
						universeId = "2104",
						videoThumbnailAssetId = "vthumb-4"
					},
					index = 4
				},
				{
					entry = {
						placeId = "1105",
						primaryWideAssetId = "wide-5",
						primaryWideImageAssetId = "wide-image-5",
						primaryWideListId = "wide-list-5",
						primaryWideVideoAssetId = "wide-video-5",
						universeId = "2105"
					},
					index = 5
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Games",
			gameSetTargetId = 77,
			gameSortId = "sort-grid",
			impressionsToSend = { 1, 2, 4, 5 },
			isGridTiles = true,
			itemsPerRow = 3,
			loadSource = "load-1",
			pageId = "page-1",
			sortAnalyticsData = { sortKey = "sort-value" },
			sortPos = 1,
			startRow = 2
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["topic-missing-row"] = {
		calls = {
			{
				eventName = "feedItemRowDataMissingCounter",
				kind = "counter"
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "1",
					componentType = "GameTile",
					gameSetTypeId = "sort-no-row",
					hasSponsoredContent = false,
					locale = "en-us",
					rootPlaceIds = "1401",
					sortPos = 1,
					tileBadgeContexts = "0",
					tileTypes = "GameTile",
					topicDataPositions = "1",
					universeIds = "2401"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 1,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "topic-missing-row",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = { placeId = "1401", universeId = "2401" },
					index = 1
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-no-row",
			impressionsToSend = { 1 },
			isGridTiles = false,
			sortPos = 1
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	},
	["topic-sponsored-badges"] = {
		calls = {
			{
				eventName = "feedItemRowDataHitCounter",
				kind = "counter"
			},
			{
				eventContext = "Home",
				eventParams = {
					absPositions = "1,2,3,4",
					adFlags = "1,1,0,0",
					adIds = "ad-1,0,0,0",
					componentType = "GameTile",
					gameSetTypeId = "sort-ads",
					hasSponsoredContent = true,
					locale = "en-us",
					positionsInRows = "1,2,3,4",
					rootPlaceIds = "1201,1202,1203,1204",
					rowsOnPage = "1,1,1,1",
					sortPos = 2,
					tileBadgeContexts = "0,ImageTopLeft=badge-entry,0,ImageTopRight=raw-1",
					tileTypes = "GameTile,GameTile,GameTile,GameTile",
					topicDataPositions = "1,2,3,4",
					universeIds = "2201,2202,2203,2204"
				},
				kind = "gameImpressionsEvent"
			},
			{
				count = 4,
				eventContext = "Home",
				kind = "reportGameImpressionCounts"
			}
		},
		case = "topic-sponsored-badges",
		input = {
			componentType = "GameTile",
			entries = {
				{
					entry = {
						adId = "ad-1",
						isSponsored = true,
						placeId = "1201",
						universeId = "2201"
					},
					index = 1
				},
				{
					entry = {
						badgeAnalyticsId = "badge-entry",
						badgePosition = "ImageTopLeft",
						badgeText = "New",
						badgeType = "Text",
						isSponsored = true,
						placeId = "1202",
						universeId = "2202"
					},
					index = 2
				},
				{
					entry = { placeId = "1203", universeId = "2203" },
					index = 3
				},
				{
					entry = {
						placeId = "1204",
						tileBadgeIds = "ImageTopRight=raw-1",
						universeId = "2204"
					},
					index = 4
				}
			},
			entryPoint = "sendFromTopicContents",
			eventContext = "Home",
			gameSortId = "sort-ads",
			impressionsToSend = { 1, 2, 3, 4 },
			isGridTiles = false,
			sortPos = 2,
			startRow = 1
		},
		provenance = {
			cases = "dev/golden/game-impressions/capture.cases.lua",
			casesSha256 = "973788a9013e1f64f76971158030dabbd42fd82c4e4e7c2bdd403272562ad24c",
			date = "2026-11-30",
			flags = { LuaAppGameImpressionsMobileAdsId = false },
			luaApps = "be7efc638b8ef0af18e7f3227bd1ecb046ff6ec7",
			module = "modules/discovery/game-collections/src/Impressions/SendGameImpressions.lua",
			source = "capture.sh"
		}
	}
}))