-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return {
	GameCollectionGrid = require(script.GameCollectionGrid),
	usePersonalizedRecommendationsMenuItems = require(script.usePersonalizedRecommendationsMenuItems),
	isSeeAllTileEnabled = require(script.isSeeAllTileEnabled),
	useCountdownSubtitleTextBinding = require(script.useCountdownSubtitleTextBinding),
	useGameCollectionLayoutParams = require(script.useGameCollectionLayoutParams),
	useGameSortAnalytics = require(script.useGameSortAnalytics),
	useGameSortData = require(script.useGameSortData),
	useGameSortHeaderButtonParams = require(script.useGameSortHeaderButtonParams),
	useGameSortImpressionsParams = require(script.Impressions.useGameSortImpressionsParams),
	useGameSortTooltipParams = require(script.useGameSortTooltipParams),
	useGetGameTileHeight = require(script.useGetGameTileHeight),
	useIsHoldToPlayEnabledForGames = require(script.useIsHoldToPlayEnabledForGames),
	useNavigateToSortLinkWebView = require(script.useNavigateToSortLinkWebView),
	useRenderGameCollectionItem = require(script.useRenderGameCollectionItem),
	useTriggerGameTileFeedbackCallbacks = require(script.useTriggerGameTileFeedbackCallbacks),
	["jest.config"] = script["jest.config"],
	["jest.main.config"] = script["jest.main.config"],
	["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
	GameCollectionLayoutCalculators = require(script.GameCollectionLayoutCalculators),
	GameCollectionNavigationBindings = require(script.GameCollectionNavigationBindings),
	GameSortImpressionsDetector = require(script.Impressions.GameSortImpressionsDetector),
	PlaceholderGameGrid = require(script.PlaceholderGameGrid),
	SendGameImpressions = require(script.Impressions.SendGameImpressions),
	WaitForPropWrapper = require(script.Impressions.WaitForPropWrapper),
	SeeAllTile = require(script.SeeAllTile),
	GameCollectionItemBuilder = require(script.GameCollectionItemBuilder),
	GameCollectionItemTypes = require(script.Parent.DiscoveryTypes).GameCollectionItemTypes
}