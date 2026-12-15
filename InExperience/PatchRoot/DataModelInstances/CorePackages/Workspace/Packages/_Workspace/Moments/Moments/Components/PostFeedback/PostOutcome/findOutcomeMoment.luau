local Moments = script:FindFirstAncestor("Moments")
local FetchMomentsByIdsModule = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local ShouldShowMomentInFeedModule = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local ShareLinkTargetIdType = require(Moments.Parent.MomentsTypes).Enums.ShareLinkTargetIdType

local function fetchOnce(Text: string, CreatorId)
	-- upvalues: FetchMomentsByIdsModule (copy), ShareLinkTargetIdType (copy), ShouldShowMomentInFeedModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: FetchMomentsByIdsModule (upval), Text (copy), ShareLinkTargetIdType (upval)
		return FetchMomentsByIdsModule({ Text }, ShareLinkTargetIdType.FeedItemId):expect()
	end)
	
	if not Success or type(Result) ~= "table" or type(Result.moments) ~= "table" then
		return nil
	end
	local Lowered = string.lower(Text)
	
	for _, moment in Result.moments do
		local RecommendationMetadata = moment.recommendationMetadata
		
		if RecommendationMetadata ~= nil and type(RecommendationMetadata.feedItemId) == "string" and string.lower(RecommendationMetadata.feedItemId) == Lowered and moment.creatorId == CreatorId and ShouldShowMomentInFeedModule(moment) then
			return moment
		end
	end
	return nil
end

return function(p1, p2)
	-- upvalues: fetchOnce (copy)
	local Once = nil
	for i = 1, 3 do
		if i > 1 then
			task.wait(2)
		end
		Once = fetchOnce(p1, p2)
		
		if Once ~= nil then
			return Once
		end
	end
	return nil
end