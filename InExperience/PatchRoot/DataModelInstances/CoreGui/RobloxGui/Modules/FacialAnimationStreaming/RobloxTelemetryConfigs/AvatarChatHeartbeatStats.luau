-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LoggingProtocolModule = require(game:GetService("CorePackages").Workspace.Packages.LoggingProtocol)
game:DefineFastInt("AvatarChatHeartbeatStatsEventThrottleHundrethsPercent", 0)

return {
	eventName = "avatarChatHeartbeatStats",
	description = "Report Avatar Chat session heartbeat to EventIngest.",
	links = "https://roblox.atlassian.net/wiki/spaces/DA/pages/2025358355/Logging+Specs+Avatar+Chat+Heartbeat+Stats",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	throttlingPercentage = game:GetFastInt("AvatarChatHeartbeatStatsEventThrottleHundrethsPercent"),
	lastUpdated = { 23, 3, 15 }
}