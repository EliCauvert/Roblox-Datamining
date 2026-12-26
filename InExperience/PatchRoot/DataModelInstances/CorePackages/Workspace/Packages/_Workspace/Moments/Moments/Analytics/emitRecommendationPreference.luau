-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ConstantsModule = require(script:FindFirstAncestor("Moments").Constants)
local Config = {
	eventName = "RecommendationPreferenceEvent",
	throttlingPercentage = 10000,
	description = "Fires when a user updates a recommendation relationship preference",
	backends = { "EventIngest" },
	lastUpdated = { 26, 11, 23 }
}

return function(p1)
	-- upvalues: Config (copy), ConstantsModule (copy)
	game:GetService("TelemetryService"):LogEvent(Config, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = {
			playsessionid = "",
			universeid = ConstantsModule.MOMENTS_UNIVERSE_ID,
			placeid = ConstantsModule.MOMENTS_PLACE_ID,
			client_event_timestamp_ms = DateTime.now().UnixTimestampMillis,
			target_type = tostring(p1.targetType),
			target_id = p1.targetId,
			preference_type = tostring(p1.preferenceType),
			tracing_id = p1.tracingId,
			item_id = p1.itemId
		}
	})
end