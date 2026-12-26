-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	eventName = "appChatKeyStrokes",
	throttlingPercentage = 10000,
	description = "Tracks keystroke data for the chat conversation screen",
	links = "https://docs.google.com/document/d/1CIP98uWhheThwiGBioCeXJ_WDmnym5D-zmUe5cNxOJ0/edit?tab=t.0#heading=h.q5oxzu9wbzz6",
	backends = {
		require(script:FindFirstAncestor("AppChat").Parent.LoggingProtocol).TelemetryBackends.EventIngest
	},
	lastUpdated = { 24, 5, 20 }
}