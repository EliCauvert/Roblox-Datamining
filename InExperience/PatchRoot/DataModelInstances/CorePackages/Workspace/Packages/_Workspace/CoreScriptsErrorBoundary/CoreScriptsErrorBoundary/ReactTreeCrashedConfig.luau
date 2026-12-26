-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	eventName = "LuaCoreScriptsReactTreeCrashed",
	description = "Report a CoreScripts React tree being torn down by an uncaught error, tagged by surface",
	backends = {
		require(script.Parent.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 26, 10, 8 }
}