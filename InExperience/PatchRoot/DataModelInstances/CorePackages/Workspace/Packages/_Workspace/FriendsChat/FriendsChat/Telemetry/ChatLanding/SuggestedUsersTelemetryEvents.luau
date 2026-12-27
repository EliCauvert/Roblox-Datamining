local Parent = script:FindFirstAncestor("FriendsChat").Parent
local DefaultTelemetryEventsModule = require(Parent.AppChat.DefaultTelemetryEvents)

return {
	SuggestedUsersRendered = require(Parent.AppChat.Telemetry).new({
		name = "chatLandingSuggestedUsersRendered",
		description = "The suggested users section showed at least one real row. Once per chat landing mount, with the row count per source.",
		lastUpdated = { 2026, 12, 8 },
		backendsList = {
			DefaultTelemetryEventsModule.namedCounterConfigurationAndFormat("AppChat.ChatLanding.SuggestedUsers.Rendered", function(p1)
				return {
					hasFriendRequests = p1.friendRequestCount > 0,
					hasInServerUsers = p1.inServerCount > 0
				}
			end),
			DefaultTelemetryEventsModule.eventIngestWithFormatFunction(function(p1)
				return {
					friendRequestCount = p1.friendRequestCount,
					inServerCount = p1.inServerCount
				}
			end)
		}
	})
}