-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local TextChatService = game:GetService("TextChatService")
local ExpChatShared = script:FindFirstAncestor("ExpChatShared")
local Dictionary = require(ExpChatShared.Parent.llama).Dictionary
local NewResult = require(ExpChatShared.Logger):new("ExpChat/" .. script.Name)
local RbxAnalyticsService1 = RbxAnalyticsService

local function withDefaultArgs(p1)
	-- upvalues: Dictionary (copy)
	return Dictionary.join(p1, {
		gameId = tostring(game.GameId),
		placeId = tostring(game.PlaceId)
	})
end

local function setRbxEventStream(Target, EventContext, EventName, p1)
	-- upvalues: RbxAnalyticsService1 (ref), NewResult (copy), withDefaultArgs (copy)
	if RbxAnalyticsService1 then
		NewResult:debug("Event: {}", EventName)
		RbxAnalyticsService1:SetRBXEventStream(Target, EventContext, EventName, withDefaultArgs(p1 or {}))
	end
end

local function sendEventDeferred(Target, EventContext, EventName, p1)
	-- upvalues: RbxAnalyticsService1 (ref), NewResult (copy), withDefaultArgs (copy)
	if RbxAnalyticsService1 then
		NewResult:debug("SendEventDeferred: {}", EventName)
		RbxAnalyticsService1:SendEventDeferred(Target, EventContext, EventName, withDefaultArgs(p1 or {}))
	end
end

local Module = {
	with = function(p1)
		-- upvalues: RbxAnalyticsService1 (ref), RbxAnalyticsService (copy)
		RbxAnalyticsService1 = p1 or RbxAnalyticsService
	end,
	FireRccAnalyticsWithEventName = function(p1, p2)
		-- upvalues: setRbxEventStream (copy)
		setRbxEventStream("rcc", "experienceChat", p1, p2)
	end,
	FireClientAnalyticsWithEventName = function(p1, p2)
		-- upvalues: setRbxEventStream (copy)
		setRbxEventStream("client", "experienceChat", p1, p2)
	end
}

function Module.reportHistoryReplayed(ReceivedCount, KeptCount, LatencyMs)
	-- upvalues: Module (copy)
	Module.FireClientAnalyticsWithEventName("HistoryReplayed", {
		receivedCount = ReceivedCount,
		keptCount = KeptCount,
		latencyMs = LatencyMs
	})
end

function Module.reportCounter(CounterName, p1)
	-- upvalues: RbxAnalyticsService1 (ref), NewResult (copy)
	if RbxAnalyticsService1 then
		NewResult:debug("Counter: {}", CounterName)
		RbxAnalyticsService1:ReportCounter(CounterName, p1 or 1)
	end
end

Module.ExpChatChatEnabledUserCountFetchConfig = {
	eventName = "ExpChatChatEnabledUserCountFetch",
	description = "Counts successful and failed attempts to fetch the local chat-enabled system message user count.",
	links = "",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 2026, 7, 22 }
}

function Module.reportChatEnabledUserCountFetchResult(p1)
	-- upvalues: TelemetryService (copy), Module (copy)
	TelemetryService:LogCounter(Module.ExpChatChatEnabledUserCountFetchConfig, {
		customFields = { result = if p1 then "success" else "failure" }
	}, 1)
end

function Module.FireRccAnalyticsDeferred(p1, p2)
	-- upvalues: sendEventDeferred (copy)
	sendEventDeferred("RCC", "experienceChat", p1, p2)
end

function Module:TelemetryLogEvent(Config, CustomFields, StandardizedFields)
	-- upvalues: TelemetryService (copy)
	TelemetryService:LogEvent(Config, {
		customFields = CustomFields,
		standardizedFields = StandardizedFields
	})
end

Module.DefaultStandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddPlaceId
}

function Module.reportTextChatCommandClientSent(p1, CommandName)
	-- upvalues: TextChatService (copy)
	TextChatService:SendTextChatCommandClientSent(CommandName)
	p1.FireClientAnalyticsWithEventName("CommandSent", { commandName = CommandName })
end

Module.RewriteDropdownToggledConfig = {
	eventName = "RewriteDropdownToggled",
	description = "When a user activates the AI rewrite dropdown toggle on a rewritten chat message.",
	links = "",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatRewriteDropdownToggledThrottlePerMyriad", 10000),
	lastUpdated = { 26, 4, 21 }
}
Module.ExpChatGlobalChatTabClickedConfig = {
	eventName = "ExpChatGlobalChatTabClicked",
	description = "When a user selects the Global channel tab in the experience chat channel bar.",
	links = "",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatGlobalChatTabClickedThrottlePerMyriad", 0),
	lastUpdated = { 26, 5, 13 }
}
Module.ExpChatTabClickedConfig = {
	eventName = "ExpChatTabClicked",
	description = "When a user clicks any tab in the experience chat channel bar.",
	links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4777640083/Friends+Chat+In+Exp+Tech+Spec#Experience-Chat-Tab-Events-Proposal",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatTabClickedThrottlePerMyriad", 10000),
	lastUpdated = { 26, 8, 12 }
}
Module.ExpChatTabImpressionConfig = {
	eventName = "ExpChatTabImpression",
	description = "When an experience chat tab is rendered or a tracked field (index, overflow, visibility, badge count) changes.",
	links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4777640083/Friends+Chat+In+Exp+Tech+Spec#Experience-Chat-Tab-Events-Proposal",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatTabImpressionThrottlePerMyriad", 10000),
	lastUpdated = { 26, 7, 27 }
}
Module.ExpChatPresetActionConfig = {
	eventName = "ExpChatPresetAction",
	description = "When a user interacts with the preset chat UI.",
	links = "https://roblox.atlassian.net/browse/EXPCHAT-1243",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatPresetActionThrottlePerMyriad", 10000),
	lastUpdated = { 26, 6, 1 }
}
Module.ExpChatTabStabilizedConfig = {
	eventName = "ExpChatTabStabilized",
	description = "Once per play session, when the selected chat tab stabilizes after join or the sticky tab time limit runs out. Logs the intended tab and the stabilized tab.",
	links = "https://docs.google.com/document/d/1cme2Fmmf7CM1A8MuOnsnsErn_MSlWCuGy8-1RgZYmds/edit?tab=t.ctakky1uch8n#heading=h.lkwbj74uj15v",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("ExpChatTabStabilizedThrottlePerMyriad", 10000),
	lastUpdated = { 26, 11, 13 }
}

return Module