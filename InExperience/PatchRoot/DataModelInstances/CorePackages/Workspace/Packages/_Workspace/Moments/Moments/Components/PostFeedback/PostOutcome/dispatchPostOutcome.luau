local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local GetPostStatusCardStoreModule = require(Moments.Stores.GetPostStatusCardStore)
local _ = require(Moments.Stores.GetPostStatusCardStore.createPostStatusCardStore)
local PostLifecycleSubscriptionModule = require(Moments.Upload.postLifecycleSubscription)
local _ = require(script.Parent.sendrPostOutcomeToast)
local MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
local FFlagMomentsHidePostOutcomeToast = require(Parent.SharedFlags).FFlagMomentsHidePostOutcomeToast

local function _(p1, p2, p3)
	-- upvalues: MomentsUpload (copy)
	MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, p2, p3, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
end

local _ = function(p1, p2): boolean
	-- upvalues: MomentsUpload (copy)
	if p1.hideToast() then
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", p2, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return true
	else
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "hide_flag_off", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return false
	end
end

local function makeEndingCard(p1, CardType)
	-- upvalues: GetPostStatusCardStoreModule (copy)
	local Record = p1.record
	local MomentId = Record.moment.momentId
	local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
	
	if not p1.matchedByCorrelationId then
		return nil, "uncertain_match"
	elseif Record.publishedMoment ~= nil then
		return nil, "already_live"
	elseif Record.status == "Moderated" then
		return nil, "already_moderated"
	elseif PostStatusCardStoreModule.isUploading(MomentId) then
		return nil, "still_uploading"
	elseif not PostStatusCardStoreModule.isAwaitingLiveCard(MomentId) then
		return nil, "no_card_coming"
	else
		local CardFields = PostStatusCardStoreModule.getCardFields(MomentId)
		
		if CardFields == nil then
			return nil, "no_card_fields"
		else
			local Copy = table.clone(CardFields)
			Copy.cardType = CardType
			Copy.publishedMoment = nil
			
			return Copy, ""
		end
	end
end

local config = {
	Success = function(p1)
		-- upvalues: GetPostStatusCardStoreModule (copy), MomentsUpload (copy), FFlagMomentsHidePostOutcomeToast (copy), PostLifecycleSubscriptionModule (copy)
		local MomentId = p1.record.moment.momentId
		local PostStatusCardStoreModule = GetPostStatusCardStoreModule(false)
		
		if not PostStatusCardStoreModule.hasHadLiveCard(MomentId) then
			if not PostStatusCardStoreModule.isAwaitingLiveCard(MomentId) then
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "no_live_card_coming", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
				
				return
			end
			local Flag = nil
			if p1.hideToast() then
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "live_card_coming", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
				Flag = true
			else
				MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "hide_flag_off", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
				Flag = false
			end
			if FFlagMomentsHidePostOutcomeToast and Flag and p1.matchedByCorrelationId then
				PostStatusCardStoreModule.markToastHiddenFor(MomentId)
			end
			PostLifecycleSubscriptionModule.wake(p1.userId)
			
			return
		elseif p1.hideToast() then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "live_card_shown", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		else
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "hide_flag_off", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		end
	end,
	Moderated = function(p1)
		-- upvalues: makeEndingCard (copy), MomentsUpload (copy), MomentsGetMomentsUserStoreModule (copy), GetPostStatusCardStoreModule (copy), PostLifecycleSubscriptionModule (copy)
		local Moderated, Moderated2 = makeEndingCard(p1, "Moderated")
		
		if Moderated == nil then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", Moderated2, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		end
		if not MomentsGetMomentsUserStoreModule(false).setPendingUserMomentStatus(p1.userId, p1.record.moment.momentId, "Moderated") then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "record_final", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		end
		if p1.hideToast() then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "moderated_card", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		else
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "hide_flag_off", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		end
		GetPostStatusCardStoreModule(false).add(Moderated)
		PostLifecycleSubscriptionModule.wake(p1.userId)
	end,
	Failed = function(p1)
		-- upvalues: makeEndingCard (copy), MomentsUpload (copy), MomentsGetMomentsUserStoreModule (copy), GetPostStatusCardStoreModule (copy), PostLifecycleSubscriptionModule (copy)
		local UploadFailed, UploadFailed2 = makeEndingCard(p1, "UploadFailed")
		
		if UploadFailed == nil then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", UploadFailed2, p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
			
			return
		end
		if p1.hideToast() then
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "hidden", "failed_card", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		else
			MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "hide_flag_off", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		end
		MomentsGetMomentsUserStoreModule(false).removePendingUserMoment(p1.userId, p1.record.moment.momentId)
		GetPostStatusCardStoreModule(false).add(UploadFailed)
		PostLifecycleSubscriptionModule.wake(p1.userId)
	end
}

return function(p1)
	-- upvalues: config (copy), MomentsUpload (copy)
	local Entry: (any) -> () = config[p1.outcome.status]
	
	if Entry == nil then
		MomentsUpload:debug("event=post_outcome_toast status={} decision={} reason={} momentId={} correlationId={} matchedByCorrelationId={}", p1.outcome.status, "shown", "unhandled_status", p1.record.moment.momentId, p1.outcome.correlationId, (tostring(p1.matchedByCorrelationId)))
		
		return
	else
		Entry(p1)
	end
end