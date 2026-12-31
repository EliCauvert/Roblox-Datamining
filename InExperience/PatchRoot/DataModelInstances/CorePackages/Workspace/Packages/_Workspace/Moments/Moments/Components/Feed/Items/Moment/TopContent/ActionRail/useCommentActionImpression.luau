local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentsCommonModule = require(Parent.MomentsCommon)
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGetMomentsCommentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlagsModule.FFlagMomentsCommentsIxpEnabled
local UseVerticalPagerFunction = require(Moments.Components.VerticalPager).useVerticalPager
local UsePagerItemFunction = require(Moments.Components.VerticalPager).usePagerItem
local UseFeedOptionalFunction = require(Moments.Components.Feed.FeedContext).useFeedOptional
local FStringMomentsCommentsIxpLayer = SharedFlagsModule.FStringMomentsCommentsIxpLayer
local FFlagMomentsCommentsCountAnalytics = SharedFlagsModule.FFlagMomentsCommentsCountAnalytics
local MakeCommentCountFieldsModule = require(Moments.Analytics.makeCommentCountFields)
local MomentImpressionMemoryModule = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)
local FFlagMomentsFixOverlayRemountImpressions = SharedFlagsModule.FFlagMomentsFixOverlayRemountImpressions

return function(p1)
	-- upvalues: UseVerticalPagerFunction (copy), UsePagerItemFunction (copy), UseFeedOptionalFunction (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy), FFlagMomentsFixOverlayRemountImpressions (copy), MomentImpressionMemoryModule (copy), FFlagMomentsComments (copy), FFlagMomentsCommentsCountAnalytics (copy), MakeCommentCountFieldsModule (copy), MomentsGetMomentsCommentsStoreModule (copy), MomentsCommonModule (copy), FFlagMomentsCommentsIxpEnabled (copy), FStringMomentsCommentsIxpLayer (copy)
	local UseVerticalPagerResult = UseVerticalPagerFunction()
	local UsePagerItemResult = UsePagerItemFunction()
	local UseFeedOptionalResult = UseFeedOptionalFunction()
	local Item = UsePagerItemResult.item
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Item (copy), UseVerticalPagerResult (copy)
		return SignalsModule.createComputed(function(p2): boolean
			-- upvalues: Item (upval), UseVerticalPagerResult (upval)
			return Item ~= nil and UseVerticalPagerResult.store.getCurrentItem(p2) == Item
		end)
	end, { UseVerticalPagerResult, Item })))
	local IsActiveFeed = p1 and (UseSignalStateResult and (UseFeedOptionalResult ~= nil and UseFeedOptionalResult.isActiveFeed))
	local CommentAction = if FFlagMomentsFixOverlayRemountImpressions then MomentImpressionMemoryModule.useImpressionRef("commentAction") else ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: CommentAction (copy), IsActiveFeed (copy), Item (copy), FFlagMomentsComments (upval), FFlagMomentsCommentsCountAnalytics (upval), MakeCommentCountFieldsModule (upval), MomentsGetMomentsCommentsStoreModule (upval), MomentsCommonModule (upval), FFlagMomentsCommentsIxpEnabled (upval), FStringMomentsCommentsIxpLayer (upval)
		local Current = CommentAction.current
		CommentAction.current = IsActiveFeed
		
		if not IsActiveFeed or Current or Item == nil or Item.kind ~= "moment" then return end
		local RecommendationMetadata = Item.moment.recommendationMetadata
		local FeedItemId = if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId
		
		if FFlagMomentsComments and FeedItemId ~= nil and FeedItemId ~= "" then
			local CommentCountFieldsModule = if FFlagMomentsCommentsCountAnalytics then MakeCommentCountFieldsModule(MomentsGetMomentsCommentsStoreModule(false).getCachedMomentComments(FeedItemId).data(false)) else {}
			CommentCountFieldsModule.feedItemId = FeedItemId
			MomentsCommonModule.Analytics.fireAnalyticsEvent(MomentsCommonModule.Analytics.EventNames.MomentCommentActionButtonImpression, CommentCountFieldsModule)
		end
		if FFlagMomentsCommentsIxpEnabled then
			MomentsCommonModule.Utils.logMomentsLayerExposure(FStringMomentsCommentsIxpLayer)
		end
	end, { IsActiveFeed, Item })
end