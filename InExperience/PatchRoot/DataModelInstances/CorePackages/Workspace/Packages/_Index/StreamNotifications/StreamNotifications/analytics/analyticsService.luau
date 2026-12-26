-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	EventStream = {
		sendEventDeferred = require(script:FindFirstAncestor("StreamNotifications").analytics.sendEventDeferred)((game:GetService("EventIngestService")))
	}
}