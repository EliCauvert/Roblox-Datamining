-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsTypesModule = require(Parent.MomentsTypes)
local CopyMomentShareLinkModule = require(script.Parent.copyMomentShareLink)
local FetchMomentsByIdsModule = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local FFlagMomentsLinkCopiedOnceModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopiedModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)
local FFlagMomentsPostOutcomeShareAnalyticsModule = require(Moments.Flags.FFlagMomentsPostOutcomeShareAnalytics)
local MomentStatus = MomentsTypesModule.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType
local Config = {
	shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
	linkCopied = "Feature.Moments.Label.LinkCopied",
	linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed"
}

local function findShareableMoment(Lowered)
	-- upvalues: GetLocalUserIdModule (copy), FetchMomentsByIdsModule (copy), ShareLinkTargetIdType (copy), MomentStatus (copy)
	local LocalUserIdModule = GetLocalUserIdModule()
	
	if LocalUserIdModule == nil then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: FetchMomentsByIdsModule (upval), Lowered (copy), ShareLinkTargetIdType (upval)
		return FetchMomentsByIdsModule({ Lowered }, ShareLinkTargetIdType.FeedItemId):expect()
	end)
	
	if not Success or type(Result) ~= "table" or type(Result.moments) ~= "table" then
		return nil
	end
	for _, Moment in Result.moments do
		local RecommendationMetadata = Moment.recommendationMetadata
		
		if RecommendationMetadata ~= nil and type(RecommendationMetadata.feedItemId) == "string" and string.lower(RecommendationMetadata.feedItemId) == Lowered and Moment.creatorId == LocalUserIdModule and Moment.isModerated ~= true and Moment.status ~= MomentStatus.Deleted then
			return Moment
		end
	end
	return nil
end

local function findShareableMomentWithReason(Lowered)
	-- upvalues: GetLocalUserIdModule (copy), FetchMomentsByIdsModule (copy), ShareLinkTargetIdType (copy), MomentStatus (copy)
	local LocalUserIdModule = GetLocalUserIdModule()
	
	if LocalUserIdModule == nil then
		return nil, "signed_out"
	end
	local Success, Result = pcall(function()
		-- upvalues: FetchMomentsByIdsModule (upval), Lowered (copy), ShareLinkTargetIdType (upval)
		return FetchMomentsByIdsModule({ Lowered }, ShareLinkTargetIdType.FeedItemId):expect()
	end)
	
	if not Success or type(Result) ~= "table" or type(Result.moments) ~= "table" then
		return nil, "moment_fetch_failed"
	end
	local v1 = nil
	
	for _, Moment in Result.moments do
		local RecommendationMetadata = Moment.recommendationMetadata
		
		if RecommendationMetadata ~= nil and type(RecommendationMetadata.feedItemId) == "string" and string.lower(RecommendationMetadata.feedItemId) == Lowered then
			local Moderated = if Moment.creatorId == LocalUserIdModule then if Moment.isModerated == true then "moderated" elseif Moment.status == MomentStatus.Deleted then "deleted" else nil else "not_own"
			
			if Moderated == nil then
				return Moment, nil
			end
			v1 = v1 or Moderated
		end
	end
	return nil, v1 or "not_found"
end

local function logShareResult(p1, Status, p2, Lowered, MomentId)
	-- upvalues: Parent (copy)
	local Analytics = require(Parent.MomentsCommon).Analytics
	Analytics.fireAnalyticsEvent(Analytics.EventNames.MomentPostOutcomeShareResult, {
		status = Status,
		error = p2,
		feedItemId = Lowered,
		momentId = MomentId,
		notificationSurface = p1.surface,
		notificationId = p1.notificationId,
		correlationId = p1.correlationId,
		shareUniverseId = p1.universeId
	})
end

local function dismissMomentsTabLinkCopied()
	-- upvalues: GetToastStoreModule (copy)
	local ToastStoreModule = GetToastStoreModule(false)
	
	for _, Value in ToastStoreModule.getToasts(false) do
		if Value.data.replaceKey == "MomentsLinkCopied" then
			ToastStoreModule.dismissToast(Value.id)
		end
	end
end

return function(p1)
	-- upvalues: Config (copy), FFlagMomentsPostOutcomeShareAnalyticsModule (copy), logShareResult (copy), findShareableMomentWithReason (copy), findShareableMoment (copy), CopyMomentShareLinkModule (copy), GetShareCountsStoreModule (copy), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (copy), FFlagMomentsLinkCopiedOnceModule (copy), dismissMomentsTabLinkCopied (copy)
	task.spawn(function()
		-- upvalues: p1 (copy), Config (upval), FFlagMomentsPostOutcomeShareAnalyticsModule (upval), logShareResult (upval), findShareableMomentWithReason (upval), findShareableMoment (upval), CopyMomentShareLinkModule (upval), GetShareCountsStoreModule (upval), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (upval), FFlagMomentsLinkCopiedOnceModule (upval), dismissMomentsTabLinkCopied (upval)
		local function notifyFailure()
			-- upvalues: p1 (upval)
			p1.showAppToast(p1.localize("Feature.Moments.Label.LinkCopyFailed"), false)
		end
		
		local FeedItemId: string = p1.feedItemId
		
		if FeedItemId == nil or FeedItemId == "" then
			p1.showAppToast(p1.localize(Config.linkCopyFailed), false)
			
			if FFlagMomentsPostOutcomeShareAnalyticsModule then
				logShareResult(p1, "Failed", "missing_feed_item_id")
			end
		else
			local Lowered = string.lower(FeedItemId)
			local v2 = nil
			local ShareableMomentWithReason = nil
			
			if FFlagMomentsPostOutcomeShareAnalyticsModule then
				ShareableMomentWithReason, v33 = findShareableMomentWithReason(Lowered)
			else
				ShareableMomentWithReason = findShareableMoment(Lowered)
			end
			if ShareableMomentWithReason == nil then
				p1.showAppToast(p1.localize(Config.linkCopyFailed), false)
				
				if FFlagMomentsPostOutcomeShareAnalyticsModule then
					logShareResult(p1, if v2 == "signed_out" or v2 == "moment_fetch_failed" then "Failed" else "NotShareable", v2)
				end
			else
				local CopyMomentShareLinkModuleResult = CopyMomentShareLinkModule({
					momentId = ShareableMomentWithReason.momentId,
					feedItemId = Lowered,
					description = ShareableMomentWithReason.metadata.description,
					title = p1.localize("Feature.Moments.Label.ShareLinkTitle")
				})
				
				if CopyMomentShareLinkModuleResult == "Failed" then
					p1.showAppToast(p1.localize(Config.linkCopyFailed), false)
					
					if FFlagMomentsPostOutcomeShareAnalyticsModule then
						logShareResult(p1, "Failed", "share_link_failed", Lowered, ShareableMomentWithReason.momentId)
					end
				else
					GetShareCountsStoreModule(false).markShared(ShareableMomentWithReason.momentId)
					
					if not FFlagMomentsLinkCopiedOnlyWhenCopiedModule or CopyMomentShareLinkModuleResult == "Copied" then
						if FFlagMomentsLinkCopiedOnceModule then
							dismissMomentsTabLinkCopied()
						end
						p1.showAppToast(p1.localize("Feature.Moments.Label.LinkCopied"), FFlagMomentsLinkCopiedOnceModule)
					end
					if FFlagMomentsPostOutcomeShareAnalyticsModule then
						logShareResult(p1, if CopyMomentShareLinkModuleResult == "Copied" then "CopyRequested" else "ShareSheetRequested", nil, Lowered, ShareableMomentWithReason.momentId)
					end
				end
			end
		end
	end)
end