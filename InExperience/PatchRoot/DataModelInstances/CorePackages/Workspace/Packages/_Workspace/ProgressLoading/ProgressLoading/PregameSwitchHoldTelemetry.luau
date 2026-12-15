local TelemetryService = game:GetService("TelemetryService")
local PregameSwitchHoldTelemetryThrottleHundredthsPercent = game:DefineFastInt("PregameSwitchHoldTelemetryThrottleHundredthsPercent", 10000)
local config = {
	eventName = "pregame_switch_hold_started",
	description = "Counter for the pre-game loading screen starting to hold a deferred join's swap into the game",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}
local config1 = {
	eventName = "pregame_switch_hold_ended",
	description = "Counter for holds ending, by endReason (released, or screen_hidden while still blocked). Started minus ended counts holds the app closed during.",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}
local config2 = {
	eventName = "pregame_switch_hold_duration_ms",
	description = "Duration in ms that the pre-game loading screen held a deferred join's swap, by endReason",
	backends = { "RobloxTelemetryStat" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}

return {
	logHoldStarted = function()
		-- upvalues: TelemetryService (copy), config (copy)
		TelemetryService:LogCounter(config, {}, 1)
	end,
	logHoldEnded = function(EndReason, Value)
		-- upvalues: TelemetryService (copy), config1 (copy), config2 (copy)
		local config = { customFields = { endReason = EndReason } }
		TelemetryService:LogCounter(config1, config, 1)
		TelemetryService:LogStat(config2, config, Value)
	end
}