local Moments = script:FindFirstAncestor("Moments")
local ConstantsModule = require(Moments.Constants)
local RecommendationFeedTypeModule = require(script.Parent.RecommendationFeedType)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsSurfaceEngagementTelemetryModule = require(Moments.Flags.FFlagMomentsSurfaceEngagementTelemetry)
local config = {
	eventName = "RecommendationPreferenceEvent",
	throttlingPercentage = 10000,
	description = "Fires when a user updates a recommendation relationship preference",
	backends = { "EventIngest" },
	lastUpdated = { 26, 12, 10 }
}

return function(p1)
	-- upvalues: FFlagMomentsRecommendationFeedTypeModule (copy), FFlagMomentsSurfaceEngagementTelemetryModule (copy), RecommendationFeedTypeModule (copy), config (copy), ConstantsModule (copy)
	game:GetService("TelemetryService"):LogEvent(config, {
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
			item_id = p1.itemId,
			source_surface = if FFlagMomentsRecommendationFeedTypeModule or FFlagMomentsSurfaceEngagementTelemetryModule then ConstantsModule.SOURCE_SURFACE else nil,
			feed_type = if FFlagMomentsRecommendationFeedTypeModule then p1.feedType elseif FFlagMomentsSurfaceEngagementTelemetryModule then RecommendationFeedTypeModule.forSurface(p1.feedType) else nil
		}
	})
end