-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	eventName = "experienceMenuResume",
	description = "Report when resume button in experience menu is activated",
	backends = {
		require(game:GetService("CorePackages").Workspace.Packages.LoggingProtocol).TelemetryBackends.Counter
	},
	throttlingPercentage = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Settings.Flags.FIntMenuButtonsThrottleHundredthsPercent),
	lastUpdated = { 25, 4, 23 }
}