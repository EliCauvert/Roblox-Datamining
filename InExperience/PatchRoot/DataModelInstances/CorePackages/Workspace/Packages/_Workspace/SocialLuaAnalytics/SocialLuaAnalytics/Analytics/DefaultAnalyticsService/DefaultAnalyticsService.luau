-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("SocialLuaAnalytics").Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local EventIngestService = game:GetService("EventIngestService")

return {
	EventStream = {
		setRBXEventStream = require(script.Parent.setupSetRbxEventStream)(EventIngestService),
		sendEventDeferred = require(script.Parent.setupSendEventDeferred)(EventIngestService)
	},
	Diag = require(Parent.Analytics).Analytics.new(game:GetService("RbxAnalyticsService")).Diag,
	Telemetry = LoggingProtocolModule.default
}