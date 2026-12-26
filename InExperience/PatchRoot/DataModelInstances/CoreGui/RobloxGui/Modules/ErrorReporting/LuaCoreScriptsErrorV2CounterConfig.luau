-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	eventName = "LuaCoreScriptsError",
	description = "V2 Counter to for Lua CoreScripts Error.",
	backends = {
		require(game:GetService("CorePackages").Workspace.Packages.LoggingProtocol).TelemetryBackends.Counter
	},
	throttlingPercentage = game:DefineFastInt("LuaCoreScriptsErrorV2ThrottleHundredthPercentage", 0),
	lastUpdated = { 25, 1, 29 }
}