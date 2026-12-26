-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.Signals)
local Analytics = require(Parent.MomentsCommon).Analytics
local ConstantsModule = require(Moments.Constants)
local _ = require(Moments.Enums.MomentsFeedType)
local EmitRecommendationImpressionModule = require(Moments.Analytics.emitRecommendationImpression)
local EmitRecommendationActionModule = require(Moments.Analytics.emitRecommendationAction)
local EmitRecommendationPreferenceModule = require(Moments.Analytics.emitRecommendationPreference)
local _ = require(Moments.SignalTracker)
local _ = require(script.Parent.FeedTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCreatorFollowPreferenceModule = require(Moments.Flags.FFlagMomentsCreatorFollowPreference)
local FFlagMomentsAvatarRecommendationActions = SharedFlagsModule.FFlagMomentsAvatarRecommendationActions
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local FFlagMomentsNotInterestedModule = require(Moments.Flags.FFlagMomentsNotInterested)
local EmitFeedCommentImpressionModule = if FFlagMomentsCommentLevelEventsModule then require(Moments.Analytics.emitFeedCommentImpression) else nil
local EmitFeedCommentActionModule = if FFlagMomentsCommentLevelEventsModule then require(Moments.Analytics.emitFeedCommentAction) else nil
local Data = {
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
local Set = { AddFollow = true, RemoveFollow = true }
local Data1 = {
	AddFollow = ConstantsModule.RecommendationPreferenceType.AddFollow,
	RemoveFollow = ConstantsModule.RecommendationPreferenceType.RemoveFollow
}
local Config = {
	AddReaction = "reaction_add",
	RemoveReaction = "reaction_remove",
	Share = "share",
	Report = "report",
	Join = "join"
}

local function getSignalValue(p1, p2) --[[ Line: 108 | Recovered 2 calls inlined by the compiler ]]
	return (p1 == "AddReaction" or p1 == "RemoveReaction") and p2.reactionType or ""
end

return function(p1)
	-- upvalues: EmitRecommendationImpressionModule (copy), Data (copy), Set (copy), Config (copy), Analytics (copy), EmitRecommendationActionModule (copy), FFlagMomentsComments (copy), FFlagMomentsAvatarRecommendationActions (copy), FFlagMomentsNotInterestedModule (copy), FFlagMomentsCreatorFollowPreferenceModule (copy), EmitRecommendationPreferenceModule (copy), ConstantsModule (copy), Data1 (copy), FFlagMomentsCommentLevelEventsModule (copy), EmitFeedCommentImpressionModule (copy), EmitFeedCommentActionModule (copy), getSignalValue (copy)
	local GetMomentsSessionIdFunction = p1.getMomentsSessionId
	local SignalTracker = p1.signalTracker
	local FeedType = p1.feedType
	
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
			-- upvalues: Data (upval), SignalTracker (copy), Set (upval), Config (upval), Analytics (upval), EmitRecommendationActionModule (upval), FFlagMomentsComments (upval), GetMomentsSessionIdFunction (copy), FFlagMomentsAvatarRecommendationActions (upval), FFlagMomentsNotInterestedModule (upval), FeedType (copy), getSignalValue (upval)
			local Entry = Data[p2]
			
			if Entry == nil then
				if SignalTracker and Set[p2] then
					SignalTracker:recordSignal(p3.itemId, p2, getSignalValue(p2, p4))
				end
				return nil
			else
				local Setting = Config[p2]
				
				if Setting ~= nil then
					Analytics.reportMomentsEngagement(Setting)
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
					SignalTracker:recordSignal(p3.itemId, p2, getSignalValue(p2, p4))
				end
				return EmitRecommendationActionModuleResult
			end
		end,
		logPreference = if FFlagMomentsCreatorFollowPreferenceModule then function(p2, p3)
			-- upvalues: EmitRecommendationPreferenceModule (upval), ConstantsModule (upval), Data1 (upval), SignalTracker (copy)
			EmitRecommendationPreferenceModule({
				targetType = ConstantsModule.RecommendationPreferenceTargetType.User,
				targetId = p3.targetId,
				preferenceType = Data1[p2],
				tracingId = p3.tracingId or "",
				itemId = p3.itemId
			})
			
			if SignalTracker and p3.itemId ~= nil and p3.itemId ~= "" then
				SignalTracker:recordSignal(p3.itemId, p2)
			end
		end else nil,
		logCommentImpression = if FFlagMomentsCommentLevelEventsModule then function(p2)
			-- upvalues: EmitFeedCommentImpressionModule (upval), FeedType (copy)
			EmitFeedCommentImpressionModule(p2, FeedType)
		end else nil,
		logCommentAction = if FFlagMomentsCommentLevelEventsModule then function(p2)
			-- upvalues: EmitFeedCommentActionModule (upval), FeedType (copy)
			EmitFeedCommentActionModule(p2, FeedType)
		end else nil
	}
end