local Moments = script:FindFirstAncestor("Moments")
local ConstantsModule = require(Moments.Constants)
local SharedFlagsModule = require(Moments.Parent.SharedFlags)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsAvatarRecommendationActions = SharedFlagsModule.FFlagMomentsAvatarRecommendationActions
local _ = require(script.Parent.RecommendationContentType)
local RecommendationFeedTypeModule = require(script.Parent.RecommendationFeedType)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsSurfaceEngagementTelemetryModule = require(Moments.Flags.FFlagMomentsSurfaceEngagementTelemetry)
local FFlagMomentsNotInterestedModule = require(Moments.Flags.FFlagMomentsNotInterested)
local config = {
	eventName = "RecommendationActionEvent",
	throttlingPercentage = 10000,
	description = "Fires on user actions in the moments platform feed",
	backends = { "EventIngest" },
	lastUpdated = { 26, 10, 29 }
}

return function(p1)
	-- upvalues: ConstantsModule (copy), FFlagMomentsRecommendationFeedTypeModule (copy), FFlagMomentsSurfaceEngagementTelemetryModule (copy), RecommendationFeedTypeModule (copy), config (copy), FFlagMomentsComments (copy), FFlagMomentsAvatarRecommendationActions (copy), FFlagMomentsNotInterestedModule (copy)
	local HttpService = game:GetService("HttpService")
	local Guid = if p1.actionType == ConstantsModule.RecommendationActionType.Play then HttpService:GenerateGUID(false) else nil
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
			action_type = tostring(p1.actionType),
			moments_session_id = p1.momentsSessionId,
			source_surface = ConstantsModule.SOURCE_SURFACE,
			reaction_type = p1.reactionType,
			destination_placeid = if p1.destinationPlaceId then tostring(p1.destinationPlaceId) else nil,
			comment_text = p1.commentText,
			comment_section_open_duration_seconds = if FFlagMomentsComments and p1.commentSectionOpenDurationSeconds ~= nil then tostring(p1.commentSectionOpenDurationSeconds) else nil,
			avatar_outfit_try_on_duration_seconds = if FFlagMomentsAvatarRecommendationActions and p1.avatarOutfitTryOnDurationSeconds ~= nil then tostring(p1.avatarOutfitTryOnDurationSeconds) else nil,
			avatar_outfit_buy_screen_open_duration_seconds = if FFlagMomentsAvatarRecommendationActions and p1.avatarOutfitBuyScreenOpenDurationSeconds ~= nil then tostring(p1.avatarOutfitBuyScreenOpenDurationSeconds) else nil,
			robux_spent = if FFlagMomentsAvatarRecommendationActions and p1.robuxSpent ~= nil then tostring(p1.robuxSpent) else nil,
			not_interested_category = if FFlagMomentsNotInterestedModule then p1.notInterestedCategory else nil,
			not_interested_comment = if FFlagMomentsNotInterestedModule then p1.notInterestedComment else nil,
			action_weight = if p1.actionWeight then tostring(p1.actionWeight) else nil,
			moments_play_intent_id = Guid,
			content_type = p1.contentType,
			feed_type = if FFlagMomentsRecommendationFeedTypeModule then p1.feedType elseif FFlagMomentsSurfaceEngagementTelemetryModule then RecommendationFeedTypeModule.forSurface(p1.feedType) else nil
		}
	})
	
	return Guid
end