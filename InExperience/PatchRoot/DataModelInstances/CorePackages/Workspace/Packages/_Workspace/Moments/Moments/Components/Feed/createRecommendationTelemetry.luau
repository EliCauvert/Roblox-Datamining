local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.Signals)
local Analytics = require(Parent.MomentsCommon).Analytics
local ConstantsModule = require(Moments.Constants)
local _ = require(Moments.Enums.MomentsFeedType)
local RecommendationFeedTypeModule = require(Moments.Analytics.RecommendationFeedType)
local EmitRecommendationImpressionModule = require(Moments.Analytics.emitRecommendationImpression)
local EmitRecommendationActionModule = require(Moments.Analytics.emitRecommendationAction)
local EmitRecommendationPreferenceModule = require(Moments.Analytics.emitRecommendationPreference)
local _ = require(Moments.SignalTracker)
local _ = require(script.Parent.FeedTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCreatorFollowPreferenceModule = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsAvatarRecommendationActions = SharedFlagsModule.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsSurfaceEngagementTelemetryModule = require(Moments.Flags.FFlagMomentsSurfaceEngagementTelemetry)
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local FFlagMomentsNotInterestedModule = require(Moments.Flags.FFlagMomentsNotInterested)
local EmitFeedCommentImpressionModule = if FFlagMomentsCommentLevelEventsModule then require(Moments.Analytics.emitFeedCommentImpression) else nil
local EmitFeedCommentActionModule = if FFlagMomentsCommentLevelEventsModule then require(Moments.Analytics.emitFeedCommentAction) else nil
local config = {
	AddReaction = ConstantsModule.RecommendationActionType.AddReaction,
	RemoveReaction = ConstantsModule.RecommendationActionType.RemoveReaction,
	Share = ConstantsModule.RecommendationActionType.Share,
	Report = ConstantsModule.RecommendationActionType.Report,
	Join = ConstantsModule.RecommendationActionType.Play,
	Comment = if FFlagMomentsComments then ConstantsModule.RecommendationActionType.Comment else nil,
	CommentDelete = if FFlagMomentsComments then ConstantsModule.RecommendationActionType.CommentDelete else nil,
	CommentSectionOpen = if FFlagMomentsComments then ConstantsModule.RecommendationActionType.CommentSectionOpen else nil,
	AvatarOutfitTryOn = if FFlagMomentsAvatarRecommendationActions then ConstantsModule.RecommendationActionType.AvatarOutfitTryOn else nil,
	AvatarOutfitBuyScreenOpen = if FFlagMomentsAvatarRecommendationActions then ConstantsModule.RecommendationActionType.AvatarOutfitBuyScreenOpen else nil,
	Purchase = if FFlagMomentsAvatarRecommendationActions then ConstantsModule.RecommendationActionType.Purchase else nil,
	NotInterested = if FFlagMomentsNotInterestedModule then ConstantsModule.RecommendationActionType.NotInterested else nil
}
local config1 = { AddFollow = true, RemoveFollow = true }
local config2 = {
	AddFollow = ConstantsModule.RecommendationPreferenceType.AddFollow,
	RemoveFollow = ConstantsModule.RecommendationPreferenceType.RemoveFollow
}
local config3 = {
	AddReaction = "reaction_add",
	RemoveReaction = "reaction_remove",
	Share = "share",
	Report = "report",
	Join = "join"
}

local function _(p1, p2)
	return (p1 == "AddReaction" or p1 == "RemoveReaction") and p2.reactionType or ""
end

return function(p1)
	-- upvalues: FFlagMomentsSurfaceEngagementTelemetryModule (copy), RecommendationFeedTypeModule (copy), FFlagMomentsCommentLevelEventsModule (copy), EmitFeedCommentImpressionModule (copy), EmitFeedCommentActionModule (copy), EmitRecommendationImpressionModule (copy), config (copy), config1 (copy), config3 (copy), Analytics (copy), EmitRecommendationActionModule (copy), FFlagMomentsComments (copy), FFlagMomentsAvatarRecommendationActions (copy), FFlagMomentsNotInterestedModule (copy), FFlagMomentsCreatorFollowPreferenceModule (copy), EmitRecommendationPreferenceModule (copy), ConstantsModule (copy), config2 (copy), FFlagMomentsRecommendationFeedTypeModule (copy)
	local GetMomentsSessionIdFunction = p1.getMomentsSessionId
	local SignalTracker = p1.signalTracker
	local FeedType = p1.feedType
	local HasForSurfaceResult: boolean = FFlagMomentsSurfaceEngagementTelemetryModule and RecommendationFeedTypeModule.forSurface(FeedType) ~= nil
	local LogCommentImpression: ((any) -> ())? = nil
	local LogCommentAction: ((any) -> ())? = nil
	
	if FFlagMomentsCommentLevelEventsModule and FeedType ~= "profile" and FeedType ~= "search" then
		LogCommentImpression = function(p2)
			-- upvalues: EmitFeedCommentImpressionModule (upval), FeedType (copy)
			EmitFeedCommentImpressionModule(p2, FeedType)
		end
		
		LogCommentAction = function(p2)
			-- upvalues: EmitFeedCommentActionModule (upval), FeedType (copy)
			EmitFeedCommentActionModule(p2, FeedType)
		end
	end
	return {
		logView = function(p2, p3)
			-- upvalues: EmitRecommendationImpressionModule (upval), GetMomentsSessionIdFunction (copy), FeedType (copy), SignalTracker (copy)
			EmitRecommendationImpressionModule({
				itemId = p2.itemId,
				tracingId = p2.tracingId or "",
				momentsSessionId = GetMomentsSessionIdFunction(false),
				position = p3.itemPosition,
				durationSeconds = p3.durationSeconds,
				contentType = p2.contentType,
				feedType = FeedType
			})
			
			if SignalTracker then
				SignalTracker:recordSignal(p2.itemId, "View", string.format("%.1f", p3.durationSeconds))
			end
		end,
		logAction = function(p2, p3, p4)
			-- upvalues: config (upval), SignalTracker (copy), config1 (upval), config3 (upval), HasForSurfaceResult (copy), Analytics (upval), EmitRecommendationActionModule (upval), FFlagMomentsComments (upval), GetMomentsSessionIdFunction (copy), FFlagMomentsAvatarRecommendationActions (upval), FFlagMomentsNotInterestedModule (upval), FeedType (copy)
			local Entry = config[p2]
			
			if Entry == nil then
				if SignalTracker and config1[p2] then
					SignalTracker:recordSignal(p3.itemId, p2, (p2 == "AddReaction" or p2 == "RemoveReaction") and p4.reactionType or "")
				end
				return nil
			else
				local Entry1 = config3[p2]
				
				if Entry1 ~= nil and not HasForSurfaceResult then
					Analytics.reportMomentsEngagement(Entry1)
				end
				local EmitRecommendationActionModuleResult = EmitRecommendationActionModule({
					itemId = p3.itemId,
					tracingId = p3.tracingId or "",
					momentsSessionId = if FFlagMomentsComments and p4.momentsSessionId ~= nil then p4.momentsSessionId else GetMomentsSessionIdFunction(false),
					actionType = Entry,
					reactionType = p4.reactionType,
					destinationPlaceId = p4.destinationPlaceId,
					commentText = p4.commentText,
					actionWeight = p4.actionWeight,
					contentType = p3.contentType,
					commentSectionOpenDurationSeconds = if FFlagMomentsComments then p4.commentSectionOpenDurationSeconds else nil,
					avatarOutfitTryOnDurationSeconds = if FFlagMomentsAvatarRecommendationActions then p4.avatarOutfitTryOnDurationSeconds else nil,
					avatarOutfitBuyScreenOpenDurationSeconds = if FFlagMomentsAvatarRecommendationActions then p4.avatarOutfitBuyScreenOpenDurationSeconds else nil,
					robuxSpent = if FFlagMomentsAvatarRecommendationActions then p4.robuxSpent else nil,
					notInterestedCategory = if FFlagMomentsNotInterestedModule then p4.notInterestedCategory else nil,
					notInterestedComment = if FFlagMomentsNotInterestedModule then p4.notInterestedComment else nil,
					feedType = FeedType
				})
				
				if SignalTracker then
					SignalTracker:recordSignal(p3.itemId, p2, (p2 == "AddReaction" or p2 == "RemoveReaction") and p4.reactionType or "")
				end
				return EmitRecommendationActionModuleResult
			end
		end,
		logPreference = if FFlagMomentsCreatorFollowPreferenceModule then function(p2, p3)
			-- upvalues: EmitRecommendationPreferenceModule (upval), ConstantsModule (upval), config2 (upval), FFlagMomentsRecommendationFeedTypeModule (upval), HasForSurfaceResult (copy), FeedType (copy), SignalTracker (copy)
			local ItemId = p3.itemId
			EmitRecommendationPreferenceModule({
				targetType = ConstantsModule.RecommendationPreferenceTargetType.User,
				targetId = p3.targetId,
				preferenceType = config2[p2],
				tracingId = p3.tracingId or "",
				itemId = ItemId,
				feedType = if FFlagMomentsRecommendationFeedTypeModule or HasForSurfaceResult then FeedType else nil
			})
			
			if SignalTracker and not HasForSurfaceResult and ItemId ~= nil and ItemId ~= "" then
				SignalTracker:recordSignal(ItemId, p2)
			end
		end else nil,
		logCommentImpression = LogCommentImpression,
		logCommentAction = LogCommentAction
	}
end