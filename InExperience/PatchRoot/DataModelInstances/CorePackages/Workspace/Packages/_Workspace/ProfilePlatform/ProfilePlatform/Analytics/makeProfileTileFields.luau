-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.DataHydration.MomentsStoreTypes)

local function buildTileFields(p1, SurfaceId, ParentEntity, p2, InteractionType)
	-- upvalues: MomentsCommonModule (copy)
	local RecommendationMetadata = p1.recommendationMetadata
	local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
	
	if FeedItemId == nil or FeedItemId == "" then
		MomentsCommonModule.Analytics.reportMomentSkip("tile", if FeedItemId == nil then "nil" else "empty", { entry = "profile", parentEntity = ParentEntity })
		
		return nil
	end
	local Data = {
		surface = "profile",
		parentEntity = ParentEntity,
		surfaceId = SurfaceId,
		feedItemId = FeedItemId,
		tileIndex = tostring(p2)
	}
	
	if InteractionType ~= nil then
		Data.interactionType = InteractionType
	end
	return Data
end

return {
	INTERACTION_OPEN = "open",
	makeProfileTileImpressionFields = function(p1, SurfaceId, ParentEntity, p2)
		-- upvalues: buildTileFields (copy)
		return (buildTileFields(p1, SurfaceId, ParentEntity, p2, nil))
	end,
	makeProfileTileInteractionFields = function(p1, SurfaceId, ParentEntity, p2)
		-- upvalues: buildTileFields (copy)
		return (buildTileFields(p1, SurfaceId, ParentEntity, p2, "open"))
	end
}