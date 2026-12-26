-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	EventStream = {
		setRBXEventStream = require(script.Parent.setupSetRbxEventStream)((game:GetService("EventIngestService")))
	},
	Diag = require(script:FindFirstAncestor("DiscoverabilityModal").Parent.Analytics).Analytics.new(game:GetService("RbxAnalyticsService")).Diag
}