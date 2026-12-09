local Moments = script:FindFirstAncestor("Moments")
local MomentsTypesModule = require(Moments.Parent.MomentsTypes)
local CopyMomentShareLinkModule = require(script.Parent.copyMomentShareLink)
local FetchMomentsByIdsModule = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local GetShareCountsStoreModule = require(Moments.Stores.GetShareCountsStore)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local GetLocalUserIdModule = require(Moments.Utils.getLocalUserId)
local FFlagMomentsLinkCopiedOnceModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnce)
local FFlagMomentsLinkCopiedOnlyWhenCopiedModule = require(Moments.Flags.FFlagMomentsLinkCopiedOnlyWhenCopied)
local MomentStatus = MomentsTypesModule.Enums.MomentStatus
local ShareLinkTargetIdType = MomentsTypesModule.Enums.ShareLinkTargetIdType
local config = {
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
	for _, moment in Result.moments do
		local RecommendationMetadata = moment.recommendationMetadata
		
		if RecommendationMetadata ~= nil and type(RecommendationMetadata.feedItemId) == "string" and string.lower(RecommendationMetadata.feedItemId) == Lowered and moment.creatorId == LocalUserIdModule and moment.isModerated ~= true and moment.status ~= MomentStatus.Deleted then
			return moment
		end
	end
	return nil
end

local function dismissMomentsTabLinkCopied()
	-- upvalues: GetToastStoreModule (copy)
	local ToastStoreModule = GetToastStoreModule(false)
	
	for _, value in ToastStoreModule.getToasts(false) do
		if value.data.replaceKey == "MomentsLinkCopied" then
			ToastStoreModule.dismissToast(value.id)
		end
	end
end

return function(p1)
	-- upvalues: config (copy), findShareableMoment (copy), CopyMomentShareLinkModule (copy), GetShareCountsStoreModule (copy), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (copy), FFlagMomentsLinkCopiedOnceModule (copy), dismissMomentsTabLinkCopied (copy)
	task.spawn(function()
		-- upvalues: p1 (copy), config (upval), findShareableMoment (upval), CopyMomentShareLinkModule (upval), GetShareCountsStoreModule (upval), FFlagMomentsLinkCopiedOnlyWhenCopiedModule (upval), FFlagMomentsLinkCopiedOnceModule (upval), dismissMomentsTabLinkCopied (upval)
		local function _()
			-- upvalues: p1 (upval)
			p1.showAppToast(p1.localize("Feature.Moments.Label.LinkCopyFailed"), false)
		end
		
		local FeedItemId: string = p1.feedItemId
		
		if FeedItemId == nil or FeedItemId == "" then
			p1.showAppToast(p1.localize(config.linkCopyFailed), false)
			
			return
		end
		local Lowered = string.lower(FeedItemId)
		local ShareableMoment = findShareableMoment(Lowered)
		
		if ShareableMoment == nil then
			p1.showAppToast(p1.localize(config.linkCopyFailed), false)
			
			return
		end
		local CopyMomentShareLinkModuleResult = CopyMomentShareLinkModule({
			momentId = ShareableMoment.momentId,
			feedItemId = Lowered,
			description = ShareableMoment.metadata.description,
			title = p1.localize("Feature.Moments.Label.ShareLinkTitle")
		})
		
		if CopyMomentShareLinkModuleResult == "Failed" then
			p1.showAppToast(p1.localize(config.linkCopyFailed), false)
			
			return
		end
		GetShareCountsStoreModule(false).markShared(ShareableMoment.momentId)
		
		if not FFlagMomentsLinkCopiedOnlyWhenCopiedModule or CopyMomentShareLinkModuleResult == "Copied" then
			if FFlagMomentsLinkCopiedOnceModule then
				dismissMomentsTabLinkCopied()
			end
			p1.showAppToast(p1.localize("Feature.Moments.Label.LinkCopied"), FFlagMomentsLinkCopiedOnceModule)
		end
	end)
end