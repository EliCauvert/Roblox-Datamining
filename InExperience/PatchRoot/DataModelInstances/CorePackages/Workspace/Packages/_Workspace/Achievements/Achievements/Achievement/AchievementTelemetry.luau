-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("Achievements").Parent.LoggingProtocol)
game:DefineFastInt("AchievementGrantedThrottleHundrethsPercent", 0)

return {
	eventName = "AchievementGranted",
	description = "Report whenever an achievement is granted to Points with document name \"achievementgranted\"",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	throttlingPercentage = game:GetFastInt("AchievementGrantedThrottleHundrethsPercent"),
	lastUpdated = { 24, 7, 3 }
}