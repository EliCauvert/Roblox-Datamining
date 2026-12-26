-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local FFlagLuaAppRfySignalApportioning = require(script.Parent.SharedFlags).FFlagLuaAppRfySignalApportioning
local SduiCoreSystemModule = require(script.Parent.SduiCoreSystem)

return {
	["jest.config"] = script["jest.config"],
	SduiComponent = SduiCoreSystemModule.SduiComponent,
	SduiComponentType = SduiCoreSystemModule.SduiComponentType,
	SduiOmniFeedItem = require(script.Migration.SduiOmniFeedItem),
	SduiV2OmniFeedItem = require(script.Migration.SduiV2OmniFeedItem),
	SduiV2OmniFeedConstants = require(script.Migration.SduiV2OmniFeedConstants),
	SduiSeeAllGrid = require(script.Migration.SduiSeeAllGrid),
	AddSduiRootConfig = require(script.Rodux.AddSduiRootConfig),
	RemoveSduiRootConfig = require(script.Rodux.RemoveSduiRootConfig),
	SduiConfigReducer = require(script.Rodux.SduiConfigReducer),
	useSduiContext = require(script.System.useSduiContext),
	isSduiGameOmniFeedItem = require(script.Migration.isSduiGameOmniFeedItem),
	useSduiContextFromRoduxAndProcessConfigs = require(script.Migration.useSduiContextFromRoduxAndProcessConfigs),
	useApportioningPreprocessingFromOmniRecommendations = if FFlagLuaAppRfySignalApportioning then require(script.Migration.useApportioningPreprocessingFromOmniRecommendations) else nil,
	seedHomeOmniSduiV2Payload = require(script.Migration.seedHomeOmniSduiV2Payload),
	validateSduiComponentConfig = SduiCoreSystemModule.validateSduiComponentConfig,
	useSduiContextFromSignalAndProcessConfigs = require(script.Migration.useSduiContextFromSignalAndProcessConfigs),
	getSduiFeedStore = require(script.DataStore.getSduiFeedStore),
	useSduiEdpFeedItemConfigs = require(script.Migration.useSduiEdpFeedItemConfigs),
	SduiErrors = SduiCoreSystemModule.SduiErrors,
	SduiLogger = SduiCoreSystemModule.SduiLogger,
	SduiDiscoveryDependencyUpdater = require(script.System.SduiDiscoveryDependencyUpdater),
	registerDiscoveryActions = require(script.Actions.registerDiscoveryActions),
	registerDiscoveryActionTelemetryHandlers = require(script.Actions.TelemetryHandlers.registerDiscoveryActionTelemetryHandlers),
	registerDiscoveryImpressions = require(script.Impressions.registerDiscoveryImpressions),
	registerDiscoveryUiComponents = require(script.Content.registerDiscoveryUiComponents),
	SearchPageTabSwitchBridge = require(script.System.SearchPageTabSwitchBridge),
	OpenSearchResultsWithQueryBridge = require(script.System.OpenSearchResultsWithQueryBridge),
	ItemHeightMode = require(script.Content.Collections.ItemHeightMode)
}