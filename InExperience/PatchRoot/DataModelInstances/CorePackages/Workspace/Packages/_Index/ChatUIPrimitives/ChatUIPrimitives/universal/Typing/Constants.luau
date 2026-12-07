local SharedFlagsModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.SharedFlags)
local config = { min = 0, max = 1000 }
local config1 = { min = 0, max = 1000 }
local config2 = { min = 0, max = 10000 }
local config3 = { min = 0, max = 2000 }
local config4 = { min = 1000, max = 40000 }

local function _(Value: number, p1): number
	return math.clamp(Value, p1.min, p1.max) / 1000
end

return {
	HEARTBEAT_SECONDS = 8,
	MAX_TYPING_SECONDS = 40,
	CLIENT_LEASE_SECONDS = 45,
	MAX_TYPERS = 4,
	IDLE_STOP_SECONDS = math.clamp(SharedFlagsModule.FIntExpChatTypingIdleStopMs, config4.min, config4.max) / 1000,
	HOLD_SECONDS = math.clamp(SharedFlagsModule.FIntExpChatTypingRowHoldMs, config2.min, config2.max) / 1000,
	COLLAPSE_SECONDS = math.clamp(SharedFlagsModule.FIntExpChatTypingRowCollapseMs, config1.min, config1.max) / 1000,
	EXPAND_SECONDS = math.clamp(SharedFlagsModule.FIntExpChatTypingRowExpandMs, config.min, config.max) / 1000,
	MIN_TRANSITION_SECONDS = math.clamp(SharedFlagsModule.FIntExpChatTypingRowMinTransitionMs, config3.min, config3.max) / 1000
}