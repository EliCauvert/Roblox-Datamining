local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetPostStatusCardStoreModule = require(Moments.Stores.GetPostStatusCardStore)
local _ = require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)
local PostLifecycleSubscriptionModule = require(Moments.Upload.postLifecycleSubscription)
local FindOutcomeMomentModule = require(script.Parent.findOutcomeMoment)
local _ = require(script.Parent.sendrPostOutcomeToast)
local MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = SharedFlagsModule.FFlagMomentsHidePostOutcomeToast
local FFlagMomentsPostFeedbackResultCards = SharedFlagsModule.FFlagMomentsPostFeedbackResultCards
local FFlagMomentsPostFeedbackFeedStatus = SharedFlagsModule.FFlagMomentsPostFeedbackFeedStatus or SharedFlagsModule.FFlagMomentsPostFeedbackProfilePill

local function _(p1, p2, p3)
	-- upvalues: MomentsUpload (copy)
	MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, p2, p3, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
end

local _ = function(p1, p2): boolean
	-- upvalues: MomentsUpload (copy)
	local HideToastResult, HideToastResult2 = p1.hideToast()
	
	if HideToastResult then
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", p2, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return true
	else
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", HideToastResult2 or "not_hidden", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return false
	end
end

local _ = function(p1)
	-- upvalues: SharedFlagsModule (copy), PostLifecycleSubscriptionModule (copy)
	if SharedFlagsModule.FFlagMomentsPostFeedbackListener and p1.matchedByCorrelationId then
		PostLifecycleSubscriptionModule.recordPostOutcome(p1.record.moment.momentId)
	end
end

local function getCurrentRecord(UserId, MomentId)
	-- upvalues: MomentsGetMomentsUserStoreModule (copy)
	local PendingUserMoment = MomentsGetMomentsUserStoreModule(false).getPendingUserMoments(false)[UserId] or {}
	for _, value in PendingUserMoment do
		if value.moment.momentId == MomentId then
			return value
		end
	end
	return nil
end

local function resolveFromOutcome(p1, p2)
	-- upvalues: FindOutcomeMomentModule (copy), getCurrentRecord (copy), MomentsGetMomentsUserStoreModule (copy), MomentsUpload (copy), FFlagMomentsPostFeedbackResultCards (copy), GetPostStatusCardStoreModule (copy), SharedFlagsModule (copy), PostLifecycleSubscriptionModule (copy)
	local UserId = p1.userId
	local MomentId = p1.record.moment.momentId
	local OutcomeMomentModule = FindOutcomeMomentModule(p2, UserId)
	local CurrentRecord = getCurrentRecord(UserId, MomentId)
	local ResolvePendingUserMomentResult = OutcomeMomentModule ~= nil and (CurrentRecord ~= nil and (CurrentRecord.publishedMoment == nil and MomentsGetMomentsUserStoreModule(false).resolvePendingUserMoment(UserId, MomentId, OutcomeMomentModule)))
	MomentsUpload:debug("event=post_outcome_resolve momentId={} feedItemId={} found={} resolved={}", MomentId, p2, tostring(OutcomeMomentModule ~= nil), (tostring(ResolvePendingUserMomentResult)))
	
	if ResolvePendingUserMomentResult and OutcomeMomentModule ~= nil then
		MomentsGetMomentsUserStoreModule(false).invalidateUser(UserId)
		
		if FFlagMomentsPostFeedbackResultCards then
			local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
			local CardFields = PostStatusCardStoreModule.getCardFields(MomentId)
			
			if CardFields ~= nil then
				local Copy = table.clone(CardFields)
				Copy.cardType = "Live"
				Copy.publishedMoment = OutcomeMomentModule
				PostStatusCardStoreModule.add(Copy)
			end
		end
	end
	if SharedFlagsModule.FFlagMomentsPostFeedbackListener and p1.matchedByCorrelationId then
		PostLifecycleSubscriptionModule.recordPostOutcome(p1.record.moment.momentId)
	end
	PostLifecycleSubscriptionModule.wake(UserId)
end

local _ = function(p1)
	-- upvalues: GetPostStatusCardStoreModule (copy)
	local Record = p1.record
	
	return if p1.matchedByCorrelationId then if Record.publishedMoment == nil then if Record.status == "Moderated" then "already_moderated" elseif GetPostStatusCardStoreModule(false).isUploading(Record.moment.momentId) then "still_uploading" else nil else "already_live" else "uncertain_match"
end

local function makeEndingCard(p1, CardType)
	-- upvalues: FFlagMomentsPostFeedbackResultCards (copy), GetPostStatusCardStoreModule (copy)
	if not FFlagMomentsPostFeedbackResultCards then
		return nil
	end
	local MomentId = p1.record.moment.momentId
	local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
	local CardFields = if PostStatusCardStoreModule.isAwaitingLiveCard(MomentId) then PostStatusCardStoreModule.getCardFields(MomentId) else nil
	
	if CardFields == nil then
		return nil
	else
		local Copy = table.clone(CardFields)
		Copy.cardType = CardType
		Copy.publishedMoment = nil
		
		return Copy
	end
end

local function finishEnding(p1, Moderated, p2)
	-- upvalues: GetPostStatusCardStoreModule (copy), MomentsUpload (copy), SharedFlagsModule (copy), PostLifecycleSubscriptionModule (copy)
	local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
	
	if Moderated == nil then
		PostStatusCardStoreModule.stopAwaitingLiveCard(p1.record.moment.momentId, nil)
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "ended_without_card", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
	else
		local HideToastResult, HideToastResult2 = p1.hideToast()
		
		if HideToastResult then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", p2, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		else
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", HideToastResult2 or "not_hidden", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		end
		PostStatusCardStoreModule.add(Moderated)
	end
	if SharedFlagsModule.FFlagMomentsPostFeedbackListener and p1.matchedByCorrelationId then
		PostLifecycleSubscriptionModule.recordPostOutcome(p1.record.moment.momentId)
	end
	PostLifecycleSubscriptionModule.wake(p1.userId)
end

local config = {
	Success = function(p1)
		-- upvalues: GetPostStatusCardStoreModule (copy), MomentsUpload (copy), FFlagMomentsHidePostOutcomeToast (copy), resolveFromOutcome (copy), SharedFlagsModule (copy), PostLifecycleSubscriptionModule (copy)
		local Record = p1.record
		local MomentId = Record.moment.momentId
		local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
		
		if PostStatusCardStoreModule.hasHadLiveCard(MomentId) then
			local HideToastResult, HideToastResult2 = p1.hideToast()
			
			if HideToastResult then
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "live_card_shown", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
				
				return
			else
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", HideToastResult2 or "not_hidden", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
				
				return
			end
		else
			local IsAwaitingLiveCard = PostStatusCardStoreModule.isAwaitingLiveCard(MomentId)
			
			if IsAwaitingLiveCard then
				local HideToastResult1, HideToastResult2_1 = p1.hideToast()
				local Flag = nil
				
				if HideToastResult1 then
					MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "live_card_coming", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
					Flag = true
				else
					MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", HideToastResult2_1 or "not_hidden", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
					Flag = false
				end
				if Flag and FFlagMomentsHidePostOutcomeToast and p1.matchedByCorrelationId then
					PostStatusCardStoreModule.markToastHiddenFor(MomentId)
				end
			else
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "no_live_card_coming", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			end
			local FeedItemId = p1.outcome.feedItemId
			
			if p1.matchedByCorrelationId and FeedItemId ~= nil and Record.publishedMoment == nil and Record.status ~= "Moderated" then
				task.spawn(resolveFromOutcome, p1, FeedItemId)
				
				return
			end
			if SharedFlagsModule.FFlagMomentsPostFeedbackListener and p1.matchedByCorrelationId then
				PostLifecycleSubscriptionModule.recordPostOutcome(p1.record.moment.momentId)
			end
			if IsAwaitingLiveCard or SharedFlagsModule.FFlagMomentsPostFeedbackListener and Record.publishedMoment == nil and Record.status ~= "Moderated" then
				PostLifecycleSubscriptionModule.wake(p1.userId)
			end
		end
	end,
	Moderated = function(p1)
		-- upvalues: GetPostStatusCardStoreModule (copy), MomentsUpload (copy), makeEndingCard (copy), MomentsGetMomentsUserStoreModule (copy), FFlagMomentsPostFeedbackFeedStatus (copy), finishEnding (copy)
		local Record = p1.record
		local AlreadyModerated = if p1.matchedByCorrelationId then if Record.publishedMoment == nil then if Record.status == "Moderated" then "already_moderated" elseif GetPostStatusCardStoreModule(false).isUploading(Record.moment.momentId) then "still_uploading" else nil else "already_live" else "uncertain_match"
		
		if AlreadyModerated ~= nil then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", AlreadyModerated, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		end
		local Moderated = makeEndingCard(p1, "Moderated")
		local MomentId = p1.record.moment.momentId
		local MomentsGetMomentsUserStoreModuleResult = MomentsGetMomentsUserStoreModule(false)
		
		if not FFlagMomentsPostFeedbackFeedStatus then
			MomentsGetMomentsUserStoreModuleResult.removePendingUserMoment(p1.userId, MomentId)
		elseif not MomentsGetMomentsUserStoreModuleResult.setPendingUserMomentStatus(p1.userId, MomentId, "Moderated") then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "record_final", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		end
		finishEnding(p1, Moderated, "moderated_card")
	end,
	Failed = function(p1)
		-- upvalues: GetPostStatusCardStoreModule (copy), MomentsUpload (copy), makeEndingCard (copy), MomentsGetMomentsUserStoreModule (copy), finishEnding (copy)
		local Record = p1.record
		local AlreadyModerated = if p1.matchedByCorrelationId then if Record.publishedMoment == nil then if Record.status == "Moderated" then "already_moderated" elseif GetPostStatusCardStoreModule(false).isUploading(Record.moment.momentId) then "still_uploading" else nil else "already_live" else "uncertain_match"
		
		if AlreadyModerated == nil then
			local UploadFailed = makeEndingCard(p1, "UploadFailed")
			MomentsGetMomentsUserStoreModule(false).removePendingUserMoment(p1.userId, p1.record.moment.momentId)
			finishEnding(p1, UploadFailed, "failed_card")
			
			return
		else
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", AlreadyModerated, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		end
	end
}

return function(p1)
	-- upvalues: config (copy), MomentsUpload (copy), SharedFlagsModule (copy), GetPostStatusCardStoreModule (copy)
	local Entry: (any) -> () = config[p1.outcome.status]
	
	if Entry == nil then
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "unhandled_status", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return
	end
	if SharedFlagsModule.FFlagMomentsPostFeedbackListener and p1.shownElsewhere and p1.matchedByCorrelationId then
		local MomentId = p1.record.moment.momentId
		MomentsUpload:debug("event=post_outcome_toast_seen_elsewhere card={} momentId={} correlationId={}", GetPostStatusCardStoreModule(false).markToastSeenFor(MomentId), MomentId, p1.outcome.correlationId)
	end
	Entry(p1)
end