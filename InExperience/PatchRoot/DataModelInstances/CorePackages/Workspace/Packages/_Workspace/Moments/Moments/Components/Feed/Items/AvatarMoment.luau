local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local AvatarMomentContainerModule = require(script.AvatarMomentContainer)
local DeferredAvatarMomentContainerModule = require(script.DeferredAvatarMomentContainer)
local _ = require(Moments.Components.Feed.FeedTypes)
local MakeRecommendationAttributionModule = require(Moments.Analytics.makeRecommendationAttribution)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsRecommendationContentTypeModule = require(Moments.Flags.FFlagMomentsRecommendationContentType)

return {
	{
		kind = "avatarMoment",
		getKey = function(p1)
			local FeedItemId = p1.moment.recommendationMetadata.feedItemId
			
			return if FeedItemId == nil or FeedItemId == "" then p1.moment.momentId else FeedItemId
		end,
		getAttribution = function(p1)
			-- upvalues: FFlagMomentsRecommendationContentTypeModule (copy), MakeRecommendationAttributionModule (copy)
			local Moment = p1.moment
			
			if FFlagMomentsRecommendationContentTypeModule then
				return MakeRecommendationAttributionModule(Moment.recommendationMetadata, Moment, "Avatar")
			else
				local RecommendationMetadata = Moment.recommendationMetadata
				local FeedItemId = RecommendationMetadata.feedItemId
				
				return if FeedItemId == nil or FeedItemId == "" then nil else {
					itemId = FeedItemId,
					tracingId = RecommendationMetadata.tracingId
				}
			end
		end,
		render = function(Item, Index)
			-- upvalues: FFlagMomentsDeferAvatarPostsHydration (copy), ReactModule (copy), DeferredAvatarMomentContainerModule (copy), AvatarMomentContainerModule (copy)
			return if FFlagMomentsDeferAvatarPostsHydration and Item.deferred ~= nil then ReactModule.createElement(DeferredAvatarMomentContainerModule, { index = Index, item = Item }) else ReactModule.createElement(AvatarMomentContainerModule, { index = Index, item = Item })
		end
	}
}