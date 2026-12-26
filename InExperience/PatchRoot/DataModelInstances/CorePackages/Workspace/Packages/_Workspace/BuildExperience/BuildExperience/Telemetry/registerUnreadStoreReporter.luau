-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CreatorAgentChatModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)
local UnreadDotTelemetryModule = require(script.Parent.unreadDotTelemetry)
local Data = {
	ack = UnreadDotTelemetryModule.reportUnreadAck,
	refresh = UnreadDotTelemetryModule.reportUnreadRefresh
}

return function()
	-- upvalues: CreatorAgentChatModule (copy), Data (copy)
	CreatorAgentChatModule.setUnreadStoreReporter(Data)
end