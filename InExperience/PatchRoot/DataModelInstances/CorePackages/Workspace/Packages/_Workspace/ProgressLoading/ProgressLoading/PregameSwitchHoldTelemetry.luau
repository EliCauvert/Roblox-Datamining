-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local PregameSwitchHoldTelemetryThrottleHundredthsPercent = game:DefineFastInt("PregameSwitchHoldTelemetryThrottleHundredthsPercent", 10000)
local Data = {
	eventName = "pregame_switch_hold_started",
	description = "Counter for the pre-game loading screen starting to hold a deferred join's swap into the game",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}
local Data1 = {
	eventName = "pregame_switch_hold_ended",
	description = "Counter for holds ending, by endReason (released, or screen_hidden while still blocked). Started minus ended counts holds the app closed during.",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}
local Data2 = {
	eventName = "pregame_switch_hold_duration_ms",
	description = "Duration in ms that the pre-game loading screen held a deferred join's swap, by endReason",
	backends = { "RobloxTelemetryStat" },
	throttlingPercentage = PregameSwitchHoldTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 12, 7 }
}

return {
	logHoldStarted = function()
		-- upvalues: TelemetryService (copy), Data (copy)
		TelemetryService:LogCounter(Data, {}, 1)
	end,
	logHoldEnded = function(EndReason, Value)
		-- upvalues: TelemetryService (copy), Data1 (copy), Data2 (copy)
		local Data = { customFields = { endReason = EndReason } }
		TelemetryService:LogCounter(Data1, Data, 1)
		TelemetryService:LogStat(Data2, Data, Value)
	end
}