local SafeFlagsModule = require(script:FindFirstAncestor("BuildUI").Parent.SafeFlags)

local function _(): boolean
	local Success, Result = pcall(function()
		return game:GetEngineFeature("IsTeamCreateViewerEnabled")
	end)
	
	return Success and Result == true
end

local config = {
	FFlagBuildAdsFundedNotCreatedError = SafeFlagsModule.createGetFFlag("BuildAdsFundedNotCreatedError")(),
	FFlagBuildAgentAdCampaignCard = SafeFlagsModule.createGetFFlag("BuildAgentAdCampaignCard4")(),
	FFlagBuildAgentAdCampaignToolCallStatusFallback = SafeFlagsModule.createGetFFlag("BuildAgentAdCampaignToolCallStatusFallback")(),
	FFlagBuildExperienceAdvancedPreviewSpecs = SafeFlagsModule.createGetFFlag("BuildExperienceAdvancedPreviewSpecs")(),
	FFlagBuildExperienceChatOpenId = SafeFlagsModule.createGetFFlag("BuildExperienceChatOpenId")(),
	FFlagBuildExperienceGameListLiveHeader = SafeFlagsModule.createGetFFlag("BuildExperienceGameListLiveHeader")(),
	FFlagBuildExperienceGameListSaveTitle = SafeFlagsModule.createGetFFlag("BuildExperienceGameListSaveTitle")(),
	FFlagBuildExperienceGamePassRemoveFromInventory = SafeFlagsModule.createGetFFlag("BuildExperienceGamePassRemoveFromInventory")(),
	FFlagBuildExperienceHistoryPollTelemetry = SafeFlagsModule.createGetFFlag("BuildExperienceHistoryPollTelemetry")()
}
local FFlagBuildExperienceLibrary = SafeFlagsModule.createGetFFlag("BuildExperienceLibrary5")()

if FFlagBuildExperienceLibrary then
	local Result
	FFlagBuildExperienceLibrary, Result = pcall(function()
		return game:GetEngineFeature("IsTeamCreateViewerEnabled")
	end)
	
	if FFlagBuildExperienceLibrary then
		FFlagBuildExperienceLibrary = Result == true
	end
end
config.FFlagBuildExperienceLibrary = FFlagBuildExperienceLibrary
config.FFlagBuildExperienceManageGamePass = SafeFlagsModule.createGetFFlag("BuildExperienceManageGamePass")()
config.FFlagBuildExperienceManageMonetizationTool = SafeFlagsModule.createGetFFlag("BuildExperienceManageMonetizationTool")()
config.FFlagBuildExperienceManageSubscription = SafeFlagsModule.createGetFFlag("BuildExperienceManageSubscription")()
config.FFlagBuildExperiencePromptFailureTelemetry = SafeFlagsModule.createGetFFlag("BuildExperiencePromptFailureTelemetry2")()
config.FFlagBuildExperiencePromptQueue = SafeFlagsModule.createGetFFlag("BuildExperiencePromptQueue")()
config.FFlagBuildExperienceRemoveDevProductPriceCap = SafeFlagsModule.createGetFFlag("BuildExperienceRemoveDevProductPriceCap")()
config.FFlagBuildExperienceSavePlaceTool = SafeFlagsModule.createGetFFlag("BuildExperienceSavePlaceTool")()
config.FFlagBuildExperienceThoughtStatus = SafeFlagsModule.createGetFFlag("BuildExperienceThoughtStatus")()
config.FFlagCreatorAgentChatMonetizationOneConsent = SafeFlagsModule.createGetFFlag("CreatorAgentChatMonetizationOneConsent")()
config.FFlagCreatorAgentChatMonetizationToolHelpers = SafeFlagsModule.createGetFFlag("CreatorAgentChatMonetizationToolHelpers")()
config.FFlagCreatorAgentChatUseSessionSync = SafeFlagsModule.createGetFFlag("CreatorAgentChatUseSessionSync")()
config.FFlagDataHydrationAccountReset = SafeFlagsModule.createGetFFlag("DataHydrationAccountReset3")()
config.FFlagBuildExperienceModelPickerData = config.FFlagDataHydrationAccountReset
config.FFlagDebugMyStatsExperienceAgentSpec = SafeFlagsModule.createGetFFlag("DebugMyStatsExperienceAgentSpec")()
config.FFlagDebugMyStatsExperienceStats = SafeFlagsModule.createGetFFlag("DebugMyStatsExperienceStats")()
config.FIntCreatorAgentChatMaxCachedSessionHistories = SafeFlagsModule.createGetFInt("CreatorAgentChatMaxCachedSessionHistories", 5)()
config.FIntCreatorAgentChatMaxReconciliationHistoryPages = SafeFlagsModule.createGetFInt("CreatorAgentChatMaxReconciliationHistoryPages", 3)()
config.FIntCreatorAgentChatPollBackoffMultiplier = SafeFlagsModule.createGetFInt("CreatorAgentChatPollBackoffMultiplier", 2)()
config.FIntCreatorAgentChatPollMaxIntervalSeconds = SafeFlagsModule.createGetFInt("CreatorAgentChatPollMaxIntervalSeconds", 30)()
config.FIntCreatorAgentChatPollMinIntervalSeconds = SafeFlagsModule.createGetFInt("CreatorAgentChatPollMinIntervalSeconds", 2)()
config.FIntCreatorAgentChatPrefetchHistoryPagesOnRefresh = SafeFlagsModule.createGetFInt("CreatorAgentChatPrefetchHistoryPagesOnRefresh", 1)()
config.FIntCreatorAgentChatRpcTimeoutSeconds = SafeFlagsModule.createGetFInt("CreatorAgentChatRpcTimeoutSeconds", 30)()
config.FIntCreatorAgentChatRtnIdleFallbackSeconds = SafeFlagsModule.createGetFInt("CreatorAgentChatRtnIdleFallbackSeconds", 10)()
config.FIntCreatorAgentChatRtnSequenceGapFallbackSeconds = SafeFlagsModule.createGetFInt("CreatorAgentChatRtnSequenceGapFallbackSeconds", 10)()
config.FStringMyStatsExperienceStatsBaseUrl = SafeFlagsModule.createGetFString("MyStatsExperienceStatsBaseUrl", "")()
config.FStringMyStatsExperienceStatsPath = SafeFlagsModule.createGetFString("MyStatsExperienceStatsPath", "/my-stats-service/v1")()

return config