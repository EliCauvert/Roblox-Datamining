local FlagsModule = require(script:FindFirstAncestor("BuildUI").CASDataHydration.Flags)
local TypesModule = require(script.types)
local FFlagBuildExperienceManageSubscription = FlagsModule.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = FlagsModule.FFlagBuildExperienceManageMonetizationTool

return {
	FFlagBuildAgentAdCampaignCard = FlagsModule.FFlagBuildAgentAdCampaignCard,
	FFlagBuildExperienceThoughtStatus = FlagsModule.FFlagBuildExperienceThoughtStatus,
	FFlagBuildExperiencePromptQueue = FlagsModule.FFlagBuildExperiencePromptQueue,
	FFlagBuildExperienceGameListLiveHeader = FlagsModule.FFlagBuildExperienceGameListLiveHeader,
	FFlagBuildExperienceGameListSaveTitle = FlagsModule.FFlagBuildExperienceGameListSaveTitle,
	FFlagBuildExperienceSavePlaceTool = FlagsModule.FFlagBuildExperienceSavePlaceTool,
	getCreatorAgentChatStore = function()
		return require(script.getCreatorAgentChatStore)()
	end,
	createCreatorAgentChatStore = require(script.createCreatorAgentChatStore),
	createEventReceiver = require(script.Acp.createEventReceiver),
	wireCapDelivery = require(script.Acp.wireCapDelivery),
	CapRtnNamespace = require(script.Acp.AcpProtocol).CapRtnNamespace,
	QueueClientMarker = require(script.Acp.AcpProtocol).QueueClientMarker,
	loadConversationHistory = require(script.loadConversationHistory),
	formatConversationHistory = require(script.formatConversationHistory),
	createMockStore = require(script.createMockStore),
	TurnStateReducer = require(script.turnState),
	PublishToolUtils = require(script.publishToolUtils),
	StudioAskUserTool = require(script.StudioAskUserTool),
	StudioProposePlanTool = require(script.StudioProposePlanTool),
	SubagentTasks = require(script.SubagentTasks),
	SubagentTaskStatus = TypesModule.SubagentTaskStatus,
	SubagentTaskCategory = TypesModule.SubagentTaskCategory,
	RequestFailureKind = TypesModule.RequestFailureKind,
	StudioClientLogsTool = require(script.StudioClientLogsTool),
	StudioClientDataModelTools = require(script.StudioClientDataModelTools),
	StudioManageDevProductTool = require(script.StudioManageDevProductTool),
	StudioManageGamePassTool = if FlagsModule.FFlagBuildExperienceManageGamePass then require(script.StudioManageGamePassTool) else nil,
	StudioManageSubscriptionTool = if FFlagBuildExperienceManageSubscription then require(script.StudioManageSubscriptionTool) else nil,
	StudioManageMonetizationTool = if FFlagBuildExperienceManageMonetizationTool then require(script.StudioManageMonetizationTool) else nil,
	ClientToolItems = require(script.ClientToolItems),
	decodeAdCampaignEligibilityResult = require(script.decodeAdCampaignEligibilityResult),
	classifyAdCampaignFailure = require(script.classifyAdCampaignFailure),
	debug = require(script.debug),
	experimentOverride = require(script.experimentOverride),
	chatOpenTelemetry = require(script.chatOpenTelemetry),
	captureSendConfiguration = require(script.sendConfiguration).capture,
	ErrorCodes = require(script.Acp.AcpProtocol).ErrorCodes,
	resolveCreatorAgentAcp = require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp
}