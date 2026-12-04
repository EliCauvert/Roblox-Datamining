local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Components.Feed.FeedTypes)
local _ = require(Moments.Enums.MomentsFeedType)
local config = {
	eventName = "FeedCommentImpressionEvent",
	throttlingPercentage = 10000,
	description = "Fires when a comment stops being visible in the Moments comments list",
	backends = { "EventIngest" },
	lastUpdated = { 26, 12, 1 }
}

return function(p1, FeedType)
	-- upvalues: config (copy)
	game:GetService("TelemetryService"):LogEvent(config, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = {
			eventId = p1.eventId,
			commentId = p1.commentId,
			feedItemId = p1.feedItemId,
			commentPosition = if p1.commentPosition == nil then nil else tostring(p1.commentPosition),
			durationSeconds = if p1.durationSeconds == nil then nil else tostring(p1.durationSeconds),
			clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
			sourceSurface = p1.sourceSurface,
			tracingId = p1.tracingId,
			feedType = FeedType
		}
	})
end