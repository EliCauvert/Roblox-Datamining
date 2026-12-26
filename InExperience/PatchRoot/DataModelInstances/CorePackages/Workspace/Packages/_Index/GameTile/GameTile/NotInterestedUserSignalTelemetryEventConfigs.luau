-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("GameTile").Parent.LoggingProtocol)

return {
	NotInterestedMissingAppPage = {
		eventName = "Discovery_NotInterestedMissingAppPage",
		description = "Counter for Not Interested Missing App Page",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		lastUpdated = { 25, 8, 14 }
	},
	NotInterestedUserSignalFailed = {
		eventName = "Discovery_NotInterestedUserSignalFailed",
		description = "Counter for Not Interested User Signal Failed",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		lastUpdated = { 25, 8, 14 }
	}
}