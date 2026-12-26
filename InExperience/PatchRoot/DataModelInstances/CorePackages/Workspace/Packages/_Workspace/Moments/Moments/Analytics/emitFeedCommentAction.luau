-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Moments = script:FindFirstAncestor("Moments")
local _ = require(Moments.Components.Feed.FeedTypes)
local _ = require(Moments.Enums.MomentsFeedType)
local Config = {
	eventName = "FeedCommentActionEvent",
	throttlingPercentage = 10000,
	description = "Fires after a Moments comment reaction write succeeds",
	backends = { "EventIngest" },
	lastUpdated = { 26, 12, 1 }
}

return function(p1, FeedType)
	-- upvalues: Config (copy)
	game:GetService("TelemetryService"):LogEvent(Config, {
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