-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetFFlagExpChatTelemetryEventTriggerModule = require(script:FindFirstAncestor("ExpChat").Flags.getFFlagExpChatTelemetryEventTrigger)
game:DefineFastFlag("ExpChatSendWindowScrollEvent", false)

return function()
	-- upvalues: GetFFlagExpChatTelemetryEventTriggerModule (copy)
	return game:GetFastFlag("ExpChatSendWindowScrollEvent") and GetFFlagExpChatTelemetryEventTriggerModule()
end