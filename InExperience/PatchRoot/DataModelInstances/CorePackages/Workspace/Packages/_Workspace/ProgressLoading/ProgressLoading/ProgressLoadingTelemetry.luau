-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Default = require(script:FindFirstAncestor("ProgressLoading").Parent.LoggingProtocol).default
local ProgressLoadingTelemetryThrottleHundredthsPercent = game:DefineFastInt("ProgressLoadingTelemetryThrottleHundredthsPercent", 10000)
local Data = {
	eventName = "progress_loading_assets_activated",
	description = "Counter for deferred asset loading screen activations",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = ProgressLoadingTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 4, 8 }
}
local Data1 = {
	eventName = "progress_loading_assets_deactivated",
	description = "Counter for deferred asset loading screen deactivations",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = ProgressLoadingTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 4, 8 }
}
local Data2 = {
	eventName = "progress_loading_assets_duration_ms",
	description = "Duration in ms that the deferred asset loading screen was shown",
	backends = { "RobloxTelemetryStat" },
	throttlingPercentage = ProgressLoadingTelemetryThrottleHundredthsPercent,
	lastUpdated = { 2026, 4, 8 }
}
local ClockTime = nil

return {
	logLoadingAssetsActivated = function()
		-- upvalues: ClockTime (ref), TelemetryService (copy), Data (copy), Default (copy)
		ClockTime = os.clock()
		TelemetryService:LogCounter(Data, {}, 1)
		Default:logEvent("progress_loading_assets_activated")
	end,
	logLoadingAssetsDeactivated = function()
		-- upvalues: ClockTime (ref), TelemetryService (copy), Data1 (copy), Data2 (copy), Default (copy)
		assert(ClockTime ~= nil, "logLoadingAssetsDeactivated called without a prior logLoadingAssetsActivated")
		local FlooredClockTime = math.floor((os.clock() - ClockTime) * 1000)
		ClockTime = nil
		TelemetryService:LogCounter(Data1, {}, 1)
		TelemetryService:LogStat(Data2, {}, FlooredClockTime)
		Default:logEvent("progress_loading_assets_deactivated")
	end
}