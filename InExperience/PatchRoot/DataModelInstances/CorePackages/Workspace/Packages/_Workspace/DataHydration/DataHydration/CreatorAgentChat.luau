local Parent = script:FindFirstAncestor("DataHydration").Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local TypesModule = require(script.types)
local FFlagBuildMegaCookBonus = SharedFlagsModule.FFlagBuildMegaCookBonus
local RequestBuildSuggestionsModule = require(script.BuildSuggestions.requestBuildSuggestions)
local StudioAskUserToolModule = require(script.StudioAskUserTool)
local FFlagBuildExperienceUseBuildUIModule = require(script.FFlagBuildExperienceUseBuildUI)

local function lazyBuildUIModule(Callback, p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), Parent (copy)
	if FFlagBuildExperienceUseBuildUIModule then
		local CASDataHydrationEntry = nil
		
		return (setmetatable({}, {
			__index = function(_, p2)
				-- upvalues: CASDataHydrationEntry (ref), Parent (upval), p1 (copy)
				if CASDataHydrationEntry == nil then
					CASDataHydrationEntry = require(Parent.BuildUI).CASDataHydration[p1]
				end
				return CASDataHydrationEntry[p2]
			end
		}))
	else
		return Callback()
	end
end

local function _(Callback, p1)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), Parent (copy)
	if FFlagBuildExperienceUseBuildUIModule then
		local CASDataHydrationEntry = nil
		
		return function(...)
			-- upvalues: CASDataHydrationEntry (ref), Parent (upval), p1 (copy)
			if CASDataHydrationEntry == nil then
				CASDataHydrationEntry = require(Parent.BuildUI).CASDataHydration[p1]
			end
			return CASDataHydrationEntry(...)
		end
	else
		return Callback()
	end
end

local StudioProposePlanTool = lazyBuildUIModule(function()
	return require(script.StudioProposePlanTool)
end, "StudioProposePlanTool")
local SubagentTasks = lazyBuildUIModule(function()
	return require(script.SubagentTasks)
end, "SubagentTasks")
local StudioClientLogsTool = lazyBuildUIModule(function()
	return require(script.StudioClientLogsTool)
end, "StudioClientLogsTool")
local StudioClientDataModelTools = lazyBuildUIModule(function()
	return require(script.StudioClientDataModelTools)
end, "StudioClientDataModelTools")
local StudioManageDevProductTool = lazyBuildUIModule(function()
	return require(script.StudioManageDevProductTool)
end, "StudioManageDevProductTool")
local FFlagBuildExperienceManageGamePass = SharedFlagsModule.FFlagBuildExperienceManageGamePass
local FFlagBuildExperienceManageSubscription = SharedFlagsModule.FFlagBuildExperienceManageSubscription
local FFlagBuildExperienceManageMonetizationTool = SharedFlagsModule.FFlagBuildExperienceManageMonetizationTool
local PreviewSpecsModule = require(script.PreviewSpecs)
local _ = require(script.Queue.serverQueueStoreTypes)
local _ = require(script.Queue.mockQueueServerTypes)
local CreatorAgentChatModule = {
	FFlagBuildAgentAdCampaignCard = require(script.FFlagBuildAgentAdCampaignCard),
	FFlagBuildExperienceThoughtStatus = require(script.FFlagBuildExperienceThoughtStatus),
	FFlagBuildExperiencePromptQueue = require(script.FFlagBuildExperiencePromptQueue),
	FFlagBuildExperienceGameListLiveHeader = require(script.FFlagBuildExperienceGameListLiveHeader),
	FFlagBuildExperienceGameListSaveTitle = require(script.FFlagBuildExperienceGameListSaveTitle),
	FFlagBuildExperienceSavePlaceTool = require(script.FFlagBuildExperienceSavePlaceTool),
	FFlagBuildExperienceUseBuildUI = FFlagBuildExperienceUseBuildUIModule,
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
	createCreatorAgentChatStore = require(script.createCreatorAgentChatStore)
}

if FFlagBuildMegaCookBonus then
	local CreateMockStoreModule = require(script.createMockStore)
else
	local _ = function()
		return require(script.createMockStore)
	end
	
	if FFlagBuildExperienceUseBuildUIModule then
		local CASDataHydrationEntry = nil
		local v1 = "createMockStore"
		
		local function CreateMockStoreModule(...)
			-- upvalues: CASDataHydrationEntry (ref), Parent (copy), v1 (copy)
			if CASDataHydrationEntry == nil then
				CASDataHydrationEntry = require(Parent.BuildUI).CASDataHydration[v1]
			end
			return CASDataHydrationEntry(...)
		end
	else
		local CreateMockStoreModule = require(script.createMockStore)
	end
end
CreatorAgentChatModule.createMockStore = CreateMockStoreModule
CreatorAgentChatModule.TurnStateReducer = lazyBuildUIModule(function()
	return require(script.turnState)
end, "TurnStateReducer")
CreatorAgentChatModule.PublishToolUtils = lazyBuildUIModule(function()
	return require(script.publishToolUtils)
end, "PublishToolUtils")
CreatorAgentChatModule.ResumeNotification = require(script.ResumeNotification)
CreatorAgentChatModule.StudioAskUserTool = lazyBuildUIModule(function()
	-- upvalues: StudioAskUserToolModule (copy)
	return StudioAskUserToolModule
end, "StudioAskUserTool")
CreatorAgentChatModule.StudioProposePlanTool = StudioProposePlanTool
CreatorAgentChatModule.SubagentTasks = SubagentTasks
CreatorAgentChatModule.SubagentTaskStatus = TypesModule.SubagentTaskStatus
CreatorAgentChatModule.SubagentTaskCategory = TypesModule.SubagentTaskCategory
CreatorAgentChatModule.RequestFailureKind = TypesModule.RequestFailureKind
CreatorAgentChatModule.StudioClientLogsTool = StudioClientLogsTool
CreatorAgentChatModule.StudioClientDataModelTools = StudioClientDataModelTools
CreatorAgentChatModule.StudioManageDevProductTool = StudioManageDevProductTool
CreatorAgentChatModule.StudioManageGamePassTool = if FFlagBuildExperienceManageGamePass then lazyBuildUIModule(function()
	return require(script.StudioManageGamePassTool)
end, "StudioManageGamePassTool") else nil
CreatorAgentChatModule.StudioManageSubscriptionTool = if FFlagBuildExperienceManageSubscription then lazyBuildUIModule(function()
	return require(script.StudioManageSubscriptionTool)
end, "StudioManageSubscriptionTool") else nil
CreatorAgentChatModule.StudioManageMonetizationTool = if FFlagBuildExperienceManageMonetizationTool then lazyBuildUIModule(function()
	return require(script.StudioManageMonetizationTool)
end, "StudioManageMonetizationTool") else nil
CreatorAgentChatModule.ClientToolItems = lazyBuildUIModule(function()
	return require(script.ClientToolItems)
end, "ClientToolItems")

local _ = function()
	return require(script.decodeAdCampaignEligibilityResult)
end

if FFlagBuildExperienceUseBuildUIModule then
	local CASDataHydrationEntry1 = nil
	local v2 = "decodeAdCampaignEligibilityResult"
	
	local function DecodeAdCampaignEligibilityResultModule(...)
		-- upvalues: CASDataHydrationEntry1 (ref), Parent (copy), v2 (copy)
		if CASDataHydrationEntry1 == nil then
			CASDataHydrationEntry1 = require(Parent.BuildUI).CASDataHydration[v2]
		end
		return CASDataHydrationEntry1(...)
	end
else
	local DecodeAdCampaignEligibilityResultModule = require(script.decodeAdCampaignEligibilityResult)
end
CreatorAgentChatModule.decodeAdCampaignEligibilityResult = DecodeAdCampaignEligibilityResultModule

local _ = function()
	return require(script.classifyAdCampaignFailure)
end

if FFlagBuildExperienceUseBuildUIModule then
	local CASDataHydrationEntry2 = nil
	local v3 = "classifyAdCampaignFailure"
	
	local function ClassifyAdCampaignFailureModule(...)
		-- upvalues: CASDataHydrationEntry2 (ref), Parent (copy), v3 (copy)
		if CASDataHydrationEntry2 == nil then
			CASDataHydrationEntry2 = require(Parent.BuildUI).CASDataHydration[v3]
		end
		return CASDataHydrationEntry2(...)
	end
else
	local ClassifyAdCampaignFailureModule = require(script.classifyAdCampaignFailure)
end
CreatorAgentChatModule.classifyAdCampaignFailure = ClassifyAdCampaignFailureModule
CreatorAgentChatModule.requestBuildSuggestions = RequestBuildSuggestionsModule
CreatorAgentChatModule.debug = lazyBuildUIModule(function()
	return require(script.debug)
end, "debug")
CreatorAgentChatModule.experimentOverride = lazyBuildUIModule(function()
	return require(script.experimentOverride)
end, "experimentOverride")
CreatorAgentChatModule.chatOpenTelemetry = lazyBuildUIModule(function()
	return require(script.chatOpenTelemetry)
end, "chatOpenTelemetry")

local _ = function()
	return require(script.sendConfiguration).capture
end

if FFlagBuildExperienceUseBuildUIModule then
	local CASDataHydrationEntry3 = nil
	local v4 = "captureSendConfiguration"
	
	local function Capture(...)
		-- upvalues: CASDataHydrationEntry3 (ref), Parent (copy), v4 (copy)
		if CASDataHydrationEntry3 == nil then
			CASDataHydrationEntry3 = require(Parent.BuildUI).CASDataHydration[v4]
		end
		return CASDataHydrationEntry3(...)
	end
else
	local Capture = require(script.sendConfiguration).capture
end
CreatorAgentChatModule.captureSendConfiguration = Capture
CreatorAgentChatModule.PreviewSpecs = PreviewSpecsModule
CreatorAgentChatModule.ServerQueue = {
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
}
CreatorAgentChatModule.ErrorCodes = require(script.Acp.AcpProtocol).ErrorCodes

local _ = function()
	return require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp
end

if FFlagBuildExperienceUseBuildUIModule then
	local CASDataHydrationEntry4 = nil
	local v5 = "resolveCreatorAgentAcp"
	
	local function ResolveCreatorAgentAcp(...)
		-- upvalues: CASDataHydrationEntry4 (ref), Parent (copy), v5 (copy)
		if CASDataHydrationEntry4 == nil then
			CASDataHydrationEntry4 = require(Parent.BuildUI).CASDataHydration[v5]
		end
		return CASDataHydrationEntry4(...)
	end
else
	local ResolveCreatorAgentAcp = require(script.Env.resolveAcpUrl).resolveCreatorAgentAcp
end
CreatorAgentChatModule.resolveCreatorAgentAcp = ResolveCreatorAgentAcp

return CreatorAgentChatModule