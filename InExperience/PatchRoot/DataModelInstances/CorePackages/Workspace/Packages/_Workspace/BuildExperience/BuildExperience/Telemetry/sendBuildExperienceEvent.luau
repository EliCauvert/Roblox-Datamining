local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local FFlagBuildExperienceChatOpenIdModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildExperienceChatOpenId)
local GetBuildExperienceEventFieldsModule = require(script.Parent.getBuildExperienceEventFields)
local config = {
	eventName = "buildExperienceEvent",
	description = "Client events for Build tab interactions, the Build tab dot shown after Coming Soon users get Build access and its clearing when they open Build, chat opens, prompt chips, Library browsing and contextual prompt submissions, prompt send lifecycle (start, stall, stop, failure), taps on a chat turn's step list, how long the turn ran in view and in the background, what its step titles came from, and how long its header and steps were open, how each photo attached to a chat prompt finished uploading (approved or why it failed) and how long it spent loading, uploading and in moderation, playtesting, private invites, private playtest preview taps, monetization, ad-upsell impressions and clicks, and Analytics page goal card and locked-action impressions and clicks.",
	backends = { "Points", "EventIngest" },
	throttlingPercentage = game:DefineFastInt("BuildExperienceEventThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 12, 2 }
}

return function(EventType, p1, Input)
	-- upvalues: HttpService (copy), TelemetryService (copy), config (copy), FFlagBuildExperienceChatOpenIdModule (copy), GetBuildExperienceEventFieldsModule (copy)
	local config1 = {
		eventType = EventType,
		universeId = p1.universeId,
		placeId = p1.placeId,
		conversationId = p1.conversationId,
		messageId = p1.messageId,
		turnId = p1.turnId,
		parameters = if Input then HttpService:JSONEncode(Input) else nil
	}
	TelemetryService:LogEvent(config, {
		customFields = if FFlagBuildExperienceChatOpenIdModule then GetBuildExperienceEventFieldsModule(EventType, p1, Input) else config1
	})
end