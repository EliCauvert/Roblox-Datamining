-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)

return function(p1, Entry)
	-- upvalues: MomentsCommonModule (copy)
	local RecommendationMetadata = p1.recommendationMetadata
	local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
	
	if FeedItemId == nil or FeedItemId == "" then
		MomentsCommonModule.Analytics.reportMomentSkip("join_impression", if FeedItemId == nil then "nil" else "empty", { entry = Entry })
		
		return nil
	end
	local Data = {
		surface = "feed_cta",
		feedItemId = FeedItemId,
		feedSessionId = RecommendationMetadata.tracingId or "",
		source = Entry
	}
	local UniverseId: number = p1.metadata.universeId
	
	if UniverseId ~= nil and UniverseId > 0 then
		Data.destinationUniverseId = tostring(UniverseId)
	end
	return Data
end