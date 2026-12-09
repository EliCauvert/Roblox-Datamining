local CreatorAgentChatModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local UnreadDotTelemetryModule = require(script.Parent.unreadDotTelemetry)
local config = {
	ack = UnreadDotTelemetryModule.reportUnreadAck,
	refresh = UnreadDotTelemetryModule.reportUnreadRefresh
}

return function()
	-- upvalues: CreatorAgentChatModule (copy), config (copy)
	CreatorAgentChatModule.setUnreadStoreReporter(config)
end