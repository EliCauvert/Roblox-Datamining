-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local SduiResponseType = require(script.SduiIntegrationTypes).SduiResponseType
local SduiRequestConcurrencyPolicy = require(script.SduiIntegrationTypes).SduiRequestConcurrencyPolicy
local _ = require(script.SduiIntegrationTypes)
local Parent = script.Parent
local _ = require(Parent.SduiCoreSystem)
local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagSduiApiStoreUpdateInputData = require(Parent.SharedFlags).FFlagSduiApiStoreUpdateInputData
local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint

return {
	["jest.config"] = script["jest.config"],
	["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
	SduiFocusTags = require(script.FocusNavigation.SduiFocusTags),
	OnNavigateBackWrapper = require(script.FocusNavigation.NavigateBackBindings).OnNavigateBackWrapper,
	useOnNavigateBack = function(p1, p2)
		return require(script.FocusNavigation.NavigateBackBindings).useOnNavigateBack(p1, p2)
	end,
	useInitialFocusOnTag = function(p1, p2)
		require(script.FocusNavigation.useInitialFocusOnTag)(p1, p2)
	end,
	useSelectionOrderTracking = function(p1)
		require(script.FocusNavigation.useSelectionOrderTracking)(p1)
	end,
	usePageButtonBindings = function(p1, p2, p3)
		return require(script.FocusNavigation.usePageButtonBindings)(p1, p2, p3)
	end,
	useBackButtonBinding = function(p1)
		return require(script.FocusNavigation.useBackButtonBinding)(p1)
	end,
	createSduiFocusActivationStore = function()
		return require(script.FocusNavigation.createSduiFocusActivationStore)()
	end,
	getSduiFocusActivationStore = function()
		return require(script.FocusNavigation.getSduiFocusActivationStore)()
	end,
	useSduiFocusActivation = function(p1, p2)
		require(script.FocusNavigation.useSduiFocusActivation)(p1, p2)
	end,
	createSduiApiStore = require(script.createSduiApiStore),
	getSduiApiStore = require(script.getSduiApiStore),
	SduiInputDataUpdates = if FFlagSduiApiStoreUpdateInputData then require(script.SduiInputDataUpdates) else nil,
	useDataHydrationAccountGeneration = if FFlagHomePageRefetchOnDataHydrationAccountReset then require(script.hooks.useDataHydrationAccountGeneration) else nil,
	fetchSduiTemplates = function(p1, p2)
		return require(script.fetchSduiTemplates)(p1, p2)
	end,
	createTemplateApiRequestConfig = function(p1)
		return require(script.createTemplateApiRequestConfig)(p1)
	end,
	handleSduiApiResponse = require(script.handleSduiApiResponse),
	prewarmAppTemplatesOnLaunch = function()
		return require(script.prewarmAppTemplatesOnLaunch)()
	end,
	SduiLoadTimer = require(script.SduiLoadTimer),
	SduiSurfaceLoadTimeTracker = require(script.SduiSurfaceLoadTimeTracker),
	SduiPageEntryPoint = require(script.SduiPageEntryPoint),
	SduiPageWrapperEntryPoint = require(script.SduiPageWrapperEntryPoint),
	SduiFeedItem = require(script.SduiFeedItem),
	SduiFeedContext = require(script.SduiFeedContext),
	SduiFeedImpressionsDetector = require(script.SduiFeedImpressionsDetector),
	getSpacingAfterFeedItem = require(script.getSpacingAfterFeedItem),
	SduiVerticalFeedRules = require(script.SduiVerticalFeedRules),
	SduiPoolLayoutStoreWiring = require(script.SduiPoolLayoutStoreWiring),
	useFeedVideoScrollCallbacks = require(script.hooks.useFeedVideoScrollCallbacks),
	SduiPageNavigationHeader = require(script.SduiPageNavigationHeader),
	useScrollAwayHeaderPosition = require(script.useScrollAwayHeaderPosition),
	SduiFeatureEntryPoint = require(script.SduiFeatureEntryPoint),
	getSduiTemplateStore = require(script.getSduiTemplateStore),
	getSduiPageEntrySnackbarStore = require(script.getSduiPageEntrySnackbarStore),
	requestTemplateImage = require(script.ImageShare.imageShareHosts).requestTemplateImage,
	ImageShareError = require(script.ImageShare.ImageShareError),
	isImageShareInProgress = require(script.ImageShare.imageShareHosts).isImageShareInProgress,
	PageEntryImageShare = require(script.ImageShare.PageEntryImageShare),
	usePageEntrySnackbar = require(script.usePageEntrySnackbar),
	useComponentConfig = require(script.hooks.useComponentConfig),
	usePreferredTextSizeLineBudget = require(script.hooks.usePreferredTextSizeLineBudget),
	usePublishContainerWidth = require(script.hooks.usePublishContainerWidth),
	useEntrySurfacing = require(script.hooks.useEntrySurfacing),
	useInputData = require(script.hooks.useInputData),
	useSduiPageScopeField = require(script.hooks.useSduiPageScopeField),
	useUiStatus = require(script.hooks.useUiStatus),
	UiStatus = require(script.SduiIntegrationTypes).UiStatus,
	SduiProtobufResponseHelpers = require(script.SduiProtobufResponseHelpers),
	SduiPageAnalytics = require(script.SduiPageAnalytics),
	SduiRequestConcurrencyPolicy = SduiRequestConcurrencyPolicy,
	SduiRetryPolicy = require(script.SduiRetryPolicy),
	SduiResponseType = SduiResponseType,
	SduiApiStorePostConfigContentType = require(script.SduiApiStorePostConfig).SduiApiStorePostConfigContentType,
	SduiOverlayEntryPoint = require(script.SduiOverlayEntryPoint),
	getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope,
	usePageScopeRef = require(Parent.SduiCoreSystem).usePageScopeRef,
	SduiCapabilities = require(Parent.SduiCoreSystem).SduiCapabilities,
	getSduiDataBinder = require(Parent.SduiCoreSystem).getSduiDataBinder,
	streamingFeedMergeStrategy = require(script.streamingFeedMergeStrategy),
	buildSduiCollectionInfo = require(script.buildSduiCollectionInfo),
	getPreferredTextSizeLineBudget = require(script.getPreferredTextSizeLineBudget),
	isRobloxContentUrl = if FFlagSduiPreloadImageClientHint then require(script.isRobloxContentUrl) else nil
}