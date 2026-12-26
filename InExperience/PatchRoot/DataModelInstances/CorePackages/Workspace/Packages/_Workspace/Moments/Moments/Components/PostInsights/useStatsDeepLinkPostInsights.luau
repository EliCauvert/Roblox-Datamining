-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local GetDeepLinkStoreModule = require(Moments.Stores.GetDeepLinkStore)
local VerticalPagerModule = require(Moments.Components.VerticalPager)
local _ = require(Moments.Components.Feed.Items.Moment.createMomentStore)
local GetPostInsightsPageStoreModule = require(Moments.Components.PostInsights.getPostInsightsPageStore)

return function(Moment, MomentStore, p1)
	-- upvalues: VerticalPagerModule (copy), ReactModule (copy), GetDeepLinkStoreModule (copy), SignalsModule (copy), GetPostInsightsPageStoreModule (copy)
	local GetIsActiveFunction = VerticalPagerModule.usePagerItem().getIsActive
	local RecommendationMetadata = Moment.recommendationMetadata
	local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), MomentStore (copy), FeedItemId (copy), GetDeepLinkStoreModule (upval), SignalsModule (upval), GetIsActiveFunction (copy), GetPostInsightsPageStoreModule (upval), Moment (copy)
		if p1 and MomentStore ~= nil and FeedItemId ~= nil and FeedItemId ~= "" then
			local DeepLinkStoreModule = GetDeepLinkStoreModule()
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: DeepLinkStoreModule (copy), FeedItemId (copy), GetIsActiveFunction (upval), GetPostInsightsPageStoreModule (upval), Moment (upval), MomentStore (copy)
				if DeepLinkStoreModule.getPendingStatsFeedItemId(p2) ~= FeedItemId or not GetIsActiveFunction(p2) then return end
				if DeepLinkStoreModule.takeStatsTarget(FeedItemId) then
					GetPostInsightsPageStoreModule(false).open({ moment = Moment, momentStore = MomentStore })
				end
			end)
		else
			return nil
		end
	end, {
		p1,
		MomentStore or false,
		FeedItemId or false,
		GetIsActiveFunction,
		Moment
	})
end