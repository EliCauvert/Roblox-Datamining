-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local _ = require(script.SduiDataStoreTypes)
local _ = require(script.SduiFocusNavigationTypes)
local _ = require(script.ClientBinding.SduiPoolStoreTypes)

return {
	["jest.config"] = script["jest.config"],
	executeAction = require(script.executeAction),
	createSduiErrorLogger = require(script.createSduiErrorLogger),
	addSduiErrorContextFields = require(script.addSduiErrorContextFields),
	findAnalyticsField = require(script.findAnalyticsField),
	findAnalyticsFieldInAncestors = require(script.findAnalyticsFieldInAncestors),
	getActionTelemetryFieldValue = require(script.getActionTelemetryFieldValue),
	getSduiComponentWrapper = require(script.getSduiComponentWrapper),
	cloneWithLocalProps = require(script.cloneWithLocalProps),
	reportUnifiedLoggingAction = require(script.Analytics.reportUnifiedLoggingAction),
	reportUnifiedLoggingImpressions = require(script.Analytics.reportUnifiedLoggingImpressions),
	parseProps = require(script.parseProps),
	SduiActionParams = require(script.SduiActionParams),
	SduiActionType = require(script.SduiActionType),
	SduiImpressionEventType = require(script.SduiImpressionEventType),
	SduiBuilder = require(script.SduiBuilder),
	SduiBuilderTypes = require(script.SduiBuilderTypes),
	SduiCollectionAnalyticsBuilder = require(script.Analytics.SduiCollectionAnalyticsBuilder),
	SduiComponent = require(script.SduiComponent),
	SduiComponentType = require(script.SduiComponentType),
	SduiConfigTypes = require(script.SduiConfigTypes),
	SduiContentTypes = require(script.SduiContentTypes),
	SduiErrors = require(script.SduiErrors),
	SduiInstrumentation = require(script.SduiInstrumentation),
	SduiLogger = require(script.SduiLogger),
	SduiMockUtils = require(script.ClientBinding.SduiMockUtils),
	SduiParseHelpers = require(script.SduiParseHelpers),
	SduiPoolStore = require(script.ClientBinding.SduiPoolStore),
	SduiParsers = require(script.SduiParsers),
	SduiResponsiveHelpers = require(script.SduiResponsiveHelpers),
	SduiTemplateRegistry = require(script.SduiTemplateRegistry),
	SduiUsageRecorder = require(script.Analytics.SduiUsageRecorder),
	recordTemplateUsage = require(script.Analytics.recordTemplateUsage),
	recordV1ComponentUsage = require(script.Analytics.recordV1ComponentUsage),
	recordV1RegisteredTemplates = require(script.Analytics.recordV1RegisteredTemplates),
	useCurrentSignalState = require(script.useCurrentSignalState),
	useUidRefString = require(script.useUidRefString),
	validateInterface = require(script.validateInterface),
	validateSduiComponentConfig = require(script.validateSduiComponentConfig),
	getSduiClientBindingBuilder = function()
		return require(script.ClientBinding.SduiClientBindingBuilder)
	end,
	getSduiDataBinder = function()
		return require(script.ClientBinding.SduiDataBinder)
	end,
	getProtoVariableMapper = function()
		return require(script.ClientBinding.ProtoVariableMapper)
	end,
	getDefaultHydrationIdPaths = function()
		return require(script.ClientBinding.defaultHydrationIdPaths)
	end,
	createBuilderConfig = function(p1)
		return require(script.ClientBinding.createBuilderConfig)(p1)
	end,
	getSduiActionHandlerRegistry = function()
		return require(script.getSduiActionHandlerRegistry)()
	end,
	getSduiImpressionHandlerRegistry = function()
		return require(script.getSduiImpressionHandlerRegistry)()
	end,
	getSduiTelemetryHandlerNameRegistry = function()
		return require(script.getSduiTelemetryHandlerNameRegistry)()
	end,
	getSduiServiceDependenciesStore = function()
		return require(script.ClientBinding.getSduiServiceDependenciesStore)()
	end,
	getOneByTwoTileFlowIdsFromPools = function(p1)
		return require(script.ClientBinding.PropBuilder.SduiPoolEntryHelpers).getOneByTwoTileFlowIdsFromPools(p1)
	end,
	getSduiTokensStore = function()
		return require(script.ClientBinding.getSduiTokensStore)()
	end,
	getSduiPolicyStore = function()
		return require(script.ClientBinding.getSduiPolicyStore)()
	end,
	getSduiComponentRegistry = require(script.getSduiComponentRegistry),
	getComponentConfigProp = require(script.ClientBinding.getComponentConfigProp),
	PropResultCategory = require(script.ClientBinding.PropResultCategory),
	getSduiClientPageScope = require(script.ClientBinding.getSduiClientPageScope),
	usePageScopeRef = require(script.ClientBinding.usePageScopeRef),
	SduiCapabilities = require(script.ClientBinding.SduiCapabilities)
}