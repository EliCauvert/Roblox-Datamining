-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local AvatarMomentContainerModule = require(script.AvatarMomentContainer)
local DeferredAvatarMomentContainerModule = require(script.DeferredAvatarMomentContainer)
local _ = require(Moments.Components.Feed.FeedTypes)
local MakeRecommendationAttributionModule = require(Moments.Analytics.makeRecommendationAttribution)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration

return {
	{
		kind = "avatarMoment",
		getKey = function(p1)
			local FeedItemId = p1.moment.recommendationMetadata.feedItemId
			
			return if FeedItemId == nil or FeedItemId == "" then p1.moment.momentId else FeedItemId
		end,
		getAttribution = function(p1)
			-- upvalues: MakeRecommendationAttributionModule (copy)
			local Moment = p1.moment
			
			return MakeRecommendationAttributionModule(Moment.recommendationMetadata, Moment, "Avatar")
		end,
		render = function(Item, Index)
			-- upvalues: FFlagMomentsDeferAvatarPostsHydration (copy), ReactModule (copy), DeferredAvatarMomentContainerModule (copy), AvatarMomentContainerModule (copy)
			if FFlagMomentsDeferAvatarPostsHydration and Item.deferred ~= nil then
				return ReactModule.createElement(DeferredAvatarMomentContainerModule, { index = Index, item = Item })
			else
				return ReactModule.createElement(AvatarMomentContainerModule, { index = Index, item = Item })
			end
		end
	}
}