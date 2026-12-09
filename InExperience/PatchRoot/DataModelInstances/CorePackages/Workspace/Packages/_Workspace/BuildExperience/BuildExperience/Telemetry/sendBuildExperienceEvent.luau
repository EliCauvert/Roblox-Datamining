local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperienceChatOpenIdModule = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildExperienceUnreadMetrics = require(BuildExperience.Parent.SharedFlags).FFlagBuildExperienceUnreadMetrics
local GetBuildExperienceEventFieldsModule = require(script.Parent.getBuildExperienceEventFields)
local config = {
	eventName = "buildExperienceEvent",
	backends = { "Points", "EventIngest" },
	throttlingPercentage = game:DefineFastInt("BuildExperienceEventThrottleHundredthsPercent", 0),
	lastUpdated = if FFlagBuildExperienceUnreadMetrics then { 2026, 12, 8 } elseif FFlagBuildExperienceComposerDictationModule then { 2026, 12, 4 } else { 2026, 12, 2 },
	description = (if FFlagBuildExperienceComposerDictationModule then "Client events for Build tab interactions, the Build tab dot shown after Coming Soon users get Build access and its clearing when they open Build, chat opens, prompt chips, Library browsing and contextual prompt submissions, prompt send lifecycle (start, stall, stop, failure), taps on a chat turn's step list, how long the turn ran in view and in the background, what its step titles came from, and how long its header and steps were open, how each photo attached to a chat prompt finished uploading (approved or why it failed) and how long it spent loading, uploading and in moderation, playtesting, private invites, private playtest preview taps, monetization, ad-upsell impressions and clicks, and Analytics page goal card and locked-action impressions and clicks, and voice dictation in the chat composer (mic taps, permission, recording, transcription, errors and sends)." else "Client events for Build tab interactions, the Build tab dot shown after Coming Soon users get Build access and its clearing when they open Build, chat opens, prompt chips, Library browsing and contextual prompt submissions, prompt send lifecycle (start, stall, stop, failure), taps on a chat turn's step list, how long the turn ran in view and in the background, what its step titles came from, and how long its header and steps were open, how each photo attached to a chat prompt finished uploading (approved or why it failed) and how long it spent loading, uploading and in moderation, playtesting, private invites, private playtest preview taps, monetization, ad-upsell impressions and clicks, and Analytics page goal card and locked-action impressions and clicks.") .. (if FFlagBuildExperienceUnreadMetrics then " Unread blue dots on the Build nav icon, tabs and rows: when a dot is shown (the first nav dot with how long after the nav icon first rendered), when a dotted surface is first opened, whether acknowledging it cleared it, left it unread for other reasons or failed, and how long after it showed, and how each unread summary and list read ended, what asked for it and how long it took." else "")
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