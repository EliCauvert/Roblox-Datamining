local SharedFlagsModule = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags)
local TypesModule = require(script.types)
local FFlagBuildExperienceManageGamePass = SharedFlagsModule.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlagsModule.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = SharedFlagsModule.FFlagBuildExperienceManageMonetizationTool

return {
	FFlagBuildAgentAdCampaignCard = require(script.FFlagBuildAgentAdCampaignCard),
	FFlagBuildExperienceThoughtStatus = require(script.FFlagBuildExperienceThoughtStatus),
	FFlagBuildExperienceGameListLiveHeader = require(script.FFlagBuildExperienceGameListLiveHeader),
	FFlagBuildExperienceGameListSaveTitle = require(script.FFlagBuildExperienceGameListSaveTitle),
	getCreatorAgentChatStore = require(script.getCreatorAgentChatStore),
	getUnreadStore = require(script.getUnreadStore),
	unreadGameDots = require(script.unreadGameDots),
	setUnreadStoreReporter = function(p1)
		require(script.unreadStoreTelemetry).setReporter(p1)
	end,
	createUnreadStore = require(script.createUnreadStore),
	createCreatorAgentChatStore = require(script.createCreatorAgentChatStore),
	createMockStore = require(script.createMockStore),
	TurnStateReducer = require(script.turnState),
	PublishToolUtils = require(script.publishToolUtils),
	ResumeNotification = require(script.ResumeNotification),
	StudioAskUserTool = require(script.StudioAskUserTool),
	StudioProposePlanTool = require(script.StudioProposePlanTool),
	SubagentTasks = require(script.SubagentTasks),
	SubagentTaskStatus = TypesModule.SubagentTaskStatus,
	SubagentTaskCategory = TypesModule.SubagentTaskCategory,
	RequestFailureKind = TypesModule.RequestFailureKind,
	StudioClientLogsTool = require(script.StudioClientLogsTool),
	StudioClientDataModelTools = require(script.StudioClientDataModelTools),
	StudioManageDevProductTool = require(script.StudioManageDevProductTool),
	StudioManageGamePassTool = if FFlagBuildExperienceManageGamePass then require(script.StudioManageGamePassTool) else nil,
	StudioManageSubscriptionTool = if FFlagBuildExperienceManageSubscription then require(script.StudioManageSubscriptionTool) else nil,
	StudioManageMonetizationTool = if FFlagBuildExperienceManageMonetizationTool then require(script.StudioManageMonetizationTool) else nil,
	ClientToolItems = require(script.ClientToolItems),
	decodeAdCampaignEligibilityResult = require(script.decodeAdCampaignEligibilityResult),
	classifyAdCampaignFailure = require(script.classifyAdCampaignFailure),
	requestBuildSuggestions = require(script.BuildSuggestions.requestBuildSuggestions),
	debug = require(script.debug),
	experimentOverride = require(script.experimentOverride),
	chatOpenTelemetry = require(script.chatOpenTelemetry),
	captureSendConfiguration = require(script.sendConfiguration).capture,
	PreviewSpecs = require(script.PreviewSpecs),
	ErrorCodes = require(script.Acp.AcpProtocol).ErrorCodes,
	resolveCreatorAgentAcp = require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp
}