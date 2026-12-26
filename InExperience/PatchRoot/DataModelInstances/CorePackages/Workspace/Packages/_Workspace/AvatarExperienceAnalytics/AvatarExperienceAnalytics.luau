-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script.Parent
local SendPassthroughUnifiedEventLogModule = require(script.sendPassthroughUnifiedEventLog)
local SendUnifiedEventForDeferredActionModule = require(script.sendUnifiedEventForDeferredAction)
local _ = require(script.Generated.UnifiedEventTypes)

return {
	AnalyticsService = require(script.AnalyticsService),
	AvatarExperienceAnalyticsService = require(script.AvatarExperienceAnalyticsService),
	AXUnifiedEventFilter = require(script.AXUnifiedEventFilter),
	addUnifiedEventLogging = require(script.addUnifiedEventLogging),
	useUnifiedEventListener = require(script.useUnifiedEventListener),
	sendUnifiedEventLog = require(script.sendUnifiedEventLog),
	sendUnifiedEventLogForInstance = require(script.sendUnifiedEventLogForInstance),
	sendPassthroughUnifiedEventLog = SendPassthroughUnifiedEventLogModule.send,
	sendPassthroughUnifiedEventLogForInstance = SendPassthroughUnifiedEventLogModule.sendForInstance,
	logWidgetLoaded = require(script.logWidgetLoaded),
	flushDeferredWidgetLoaded = require(script.flushDeferredWidgetLoaded),
	sendUnifiedEventForDeferredAction = SendUnifiedEventForDeferredActionModule,
	sendPartialUnifiedEventForDeferredAction = SendUnifiedEventForDeferredActionModule,
	normalizeDiscoveryPurchaseEntity = require(script.normalizeDiscoveryPurchaseEntity),
	buildDiscoveryPurchaseAttempt = require(script.buildDiscoveryPurchaseAttempt),
	sendUnifiedClickItemDetailsEvent = require(script.sendUnifiedClickItemDetailsEvent),
	sendUnifiedEventsForMultiItemShopping = require(script.sendUnifiedEventsForMultiItemShopping),
	getSduiMarketplaceItemImpressionsHandler = function()
		return require(script.Sdui.SduiMarketplaceItemImpressionsHandler)
	end,
	getSduiOpenMarketplaceTryOnAction = function()
		return require(script.Sdui.SduiOpenMarketplaceTryOnAction)
	end,
	UnifiedEventLogConstants = require(script.UnifiedEventLogConstants),
	UnifiedEventLogEnums = require(script.UnifiedEventLogEnums),
	UnifiedEventEnums = require(Parent.UnifiedEventEnums),
	useUnifiedEventImpressionsReporter = require(script.useUnifiedEventImpressionsReporter),
	useRequestImpressionsOnTagAdded = require(script.useRequestImpressionsOnTagAdded),
	useUnifiedEventTagging = require(script.useUnifiedEventTagging),
	TagBasedImpressionsDetector = require(script.TagBasedImpressionsDetector),
	AvatarExperienceImpressionsDetector = require(script.AvatarExperienceImpressionsDetector),
	AvatarExperienceScreenSizeImpressionsDetector = require(script.AvatarExperienceScreenSizeImpressionsDetector),
	sendAXStat = require(script.sendAXStat),
	sendAXCounterV2 = require(script.sendAXCounterV2),
	UnifiedEventCounterAggregator = require(script.Lib.UnifiedEventCounterAggregator),
	getAvatarEventCounterNameWithPlatform = require(script.getAvatarEventCounterNameWithPlatform),
	reportAvatarEventCounterNoAnalyticsArgument = require(script.reportAvatarEventCounterNoAnalyticsArgument),
	reportAvatarEventCounterV1 = require(script.reportAvatarEventCounterV1),
	reportAvatarEditorServiceCounter = require(script.reportAvatarEditorServiceCounter),
	Flags = {
		FFlagAllowCustomUnifiedEventFilter = require(script.FFlagAllowCustomUnifiedEventFilter),
		FFlagAXAvatarEditorServiceTelemetryV2 = require(Parent.AvatarExperienceFlags).FFlagAXAvatarEditorServiceTelemetryV2,
		FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = require(Parent.AvatarExperienceFlags).FFlagAXDeprecateAvatarEditorServiceTelemetryV1,
		FFlagAXUnifiedEventCounters = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventCounters,
		FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
	},
	reportBackgroundUserActionCounter = require(script.reportBackgroundUserActionCounter),
	Enums = {
		ImpressionEnums = require(script.Enums.ImpressionEnums),
		UnifiedLoggingElementNameEnums = require(script.Enums.UnifiedLoggingElementNameEnums),
		UnifiedLoggingSectionEnums = require(script.Enums.UnifiedLoggingSectionEnums)
	},
	Lib = {
		CartIdService = require(script.Lib.CartIdService),
		JourneySession = require(script.Lib.JourneySession)
	},
	Store = {
		SeenImpressionsStore = require(script.Store.SeenImpressionsStore),
		UnifiedEventPageStore = require(script.Store.UnifiedEventPageStore),
		UnifiedSelectionListStore = require(script.Store.UnifiedSelectionListStore)
	},
	Surfaces = {
		SlotBasedEditorAnalytics = require(script.Surfaces.SlotBasedEditorAnalytics),
		SupportRegionAvatarOverlayAnalytics = require(script.Surfaces.SupportRegionAvatarOverlayAnalytics)
	},
	Utils = {
		UnifiedEventLoggingUtils = require(script.Utils.UnifiedEventLoggingUtils),
		aliasSortAndFiltersToLegacyKeys = require(script.Utils.aliasSortAndFiltersToLegacyKeys),
		getMarketplaceUnifiedItemType = require(script.Utils.getMarketplaceUnifiedItemType),
		getMarketplaceUnifiedAssetType = require(script.Utils.getMarketplaceUnifiedAssetType),
		getMarketplaceUnifiedBundleType = require(script.Utils.getMarketplaceUnifiedBundleType),
		getMarketplaceUnifiedLookType = require(script.Utils.getMarketplaceUnifiedLookType),
		getWidgetAttributionFields = require(script.Utils.getWidgetAttributionFields),
		getTimedOptionForItemData = require(script.Utils.getTimedOptionForItemData),
		getUnifiedEventsForMIS = require(script.Utils.getUnifiedEventsForMIS),
		getUnifiedLoggingSurface = require(script.Utils.getUnifiedLoggingSurface),
		getUnifiedLoggingSurfaceForAppPage = require(script.Utils.getUnifiedLoggingSurfaceForAppPage),
		getUnifiedLoggingSurfaceForRoute = require(script.Utils.getUnifiedLoggingSurfaceForRoute),
		mapAnalyticsMetadataFields = require(script.Utils.mapAnalyticsMetadataFields),
		mapMarketplaceSurfaceToUnifiedLoggingSurface = require(script.Utils.mapMarketplaceSurfaceToUnifiedLoggingSurface),
		getItemSelectionAction = require(script.Utils.getItemSelectionAction),
		getCatalogItemUnifiedLoggingFields = require(script.Utils.getCatalogItemUnifiedLoggingFields),
		ViewRecyclerImpressionsUtils = require(script.Utils.ViewRecyclerImpressionsUtils)
	},
	Constants = require(script.Constants),
	ImpressionsReporter = {
		ImpressionsUtil = require(script.ImpressionsReporter.ImpressionsUtil),
		OrganicEventImpressionsSchema = require(script.ImpressionsReporter.OrganicEventImpressionsSchema)
	},
	Events = {
		BulkPurchaseMissingPurchaseOptionsCounter = require(script.Events.BulkPurchaseMissingPurchaseOptionsCounter)
	},
	["jest.config"] = script["jest.config"]
}