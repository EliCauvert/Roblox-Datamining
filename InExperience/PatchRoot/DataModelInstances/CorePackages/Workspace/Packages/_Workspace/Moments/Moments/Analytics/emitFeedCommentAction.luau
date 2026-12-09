local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Components.Feed.FeedTypes)
local _ = require(Moments.Enums.MomentsFeedType)
local config = {
	eventName = "FeedCommentActionEvent",
	throttlingPercentage = 10000,
	description = "Fires after a Moments comment reaction write succeeds",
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
			actionType = p1.actionType,
			reactionType = p1.reactionType,
			isOwnComment = tostring(p1.isOwnComment),
			clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
			sourceSurface = p1.sourceSurface,
			tracingId = p1.tracingId,
			feedType = FeedType
		}
	})
end