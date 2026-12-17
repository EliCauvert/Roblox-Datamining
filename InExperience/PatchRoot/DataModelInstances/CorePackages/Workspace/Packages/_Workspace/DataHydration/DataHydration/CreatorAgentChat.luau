local SharedFlagsModule = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags)
local TypesModule = require(script.types)
local FFlagBuildMegaCookBonus = SharedFlagsModule.FFlagBuildMegaCookBonus
local FFlagBuildExperienceManageGamePass = SharedFlagsModule.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlagsModule.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = SharedFlagsModule.FFlagBuildExperienceManageMonetizationTool
local _ = require(script.Queue.serverQueueStoreTypes)
local _ = require(script.Queue.mockQueueServerTypes)

return {
	FFlagBuildAgentAdCampaignCard = require(script.FFlagBuildAgentAdCampaignCard),
	FFlagBuildExperienceThoughtStatus = require(script.FFlagBuildExperienceThoughtStatus),
	FFlagBuildExperiencePromptQueue = require(script.FFlagBuildExperiencePromptQueue),
	FFlagBuildExperienceGameListLiveHeader = require(script.FFlagBuildExperienceGameListLiveHeader),
	FFlagBuildExperienceGameListSaveTitle = require(script.FFlagBuildExperienceGameListSaveTitle),
	FFlagBuildExperienceSavePlaceTool = require(script.FFlagBuildExperienceSavePlaceTool),
	getCreatorAgentChatStore = require(script.getCreatorAgentChatStore),
	getUnreadStore = require(script.getUnreadStore),
	unreadGameDots = require(script.unreadGameDots),
	setUnreadStoreReporter = function(p1)
		require(script.unreadStoreTelemetry).setReporter(p1)
	end,
	createUnreadStore = require(script.createUnreadStore),
	getPromoStore = if FFlagBuildMegaCookBonus then require(script.getPromoStore) else nil,
	createPromoStore = if FFlagBuildMegaCookBonus then require(script.createPromoStore) else nil,
	promoTiming = if FFlagBuildMegaCookBonus then require(script.promoTiming) else nil,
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
	ServerQueue = {
		createServerQueueStore = function(p1)
			return require(script.Queue.createServerQueueStore)(p1)
		end,
		createQueueTransport = function(p1, p2)
			return require(script.Queue.createQueueTransport)(p1, p2)
		end,
		createMockQueueServer = function(p1)
			return require(script.Queue.createMockQueueServer)(p1)
		end,
		serverQueueMode = require(script.Queue.serverQueueMode),
		QUEUE_CLIENT_MARKER = require(script.Acp.AcpProtocol).QueueClientMarker
	},
	ErrorCodes = require(script.Acp.AcpProtocol).ErrorCodes,
	resolveCreatorAgentAcp = require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp
}