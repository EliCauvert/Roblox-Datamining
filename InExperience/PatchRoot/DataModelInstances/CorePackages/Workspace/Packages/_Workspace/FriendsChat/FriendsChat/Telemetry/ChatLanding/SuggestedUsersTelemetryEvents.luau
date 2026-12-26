-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local TelemetryModule = require(Parent.AppChat.Telemetry)
local DefaultTelemetryEventsModule = require(Parent.AppChat.DefaultTelemetryEvents)

return {
	SuggestedUsersRendered = TelemetryModule.new({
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