local Moments = script:FindFirstAncestor("Moments")
local ConstantsModule = require(Moments.Constants)
local _ = require(script.Parent.RecommendationContentType)
local RecommendationFeedTypeModule = require(script.Parent.RecommendationFeedType)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsSurfaceEngagementTelemetryModule = require(Moments.Flags.FFlagMomentsSurfaceEngagementTelemetry)
local config = {
	eventName = "RecommendationImpressionEvent",
	throttlingPercentage = 10000,
	description = "Fires when a moment becomes visible in the platform feed",
	backends = { "EventIngest" },
	lastUpdated = { 26, 10, 29 }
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
			item_id = p1.itemId,
			tracing_id = p1.tracingId,
			item_position = tostring(p1.position),
			duration_seconds = tostring(p1.durationSeconds or 0),
			impression_type = tostring(p1.impressionType or 1),
			weight = tostring(p1.weight or 1),
			departure_intent = p1.departureIntent,
			moments_session_id = p1.momentsSessionId,
			source_surface = ConstantsModule.SOURCE_SURFACE,
			content_type = p1.contentType,
			feed_type = if FFlagMomentsRecommendationFeedTypeModule then p1.feedType elseif FFlagMomentsSurfaceEngagementTelemetryModule then RecommendationFeedTypeModule.forSurface(p1.feedType) else nil
		}
	})
end