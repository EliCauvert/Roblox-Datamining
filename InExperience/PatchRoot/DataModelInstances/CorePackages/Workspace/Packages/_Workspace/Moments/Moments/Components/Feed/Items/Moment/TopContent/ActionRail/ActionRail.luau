local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local SignalsReactModule = require(Parent.SignalsReact)
local BuilderIconsModule = require(Parent.BuilderIcons)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local View = require(Parent.Foundation).View
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
local UseSignalStateFunction = SignalsReactModule.useSignalState
local MomentContextModule = require(script.Parent.Parent.Parent.MomentContext)
local RailItemModule = require(script.Parent.RailItem)
local ReactionButtonModule = require(script.Parent.ReactionButton)
local ContextualMenuModule = require(Moments.Components.Feed.ContextualMenu)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local UseCommentCapabilitiesModule = require(Moments.Components.Comments.useCommentCapabilities)
local FFlagMomentsActionRailNarrowWidthModule = require(Moments.Flags.FFlagMomentsActionRailNarrowWidth)
local FFlagMomentsActionRailSpacingModule = require(Moments.Flags.FFlagMomentsActionRailSpacing)
local FFlagMomentsCreatorAnalyticsModule = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsRecommendationContentTypeModule = require(Moments.Flags.FFlagMomentsRecommendationContentType)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentsListCountRefresh = SharedFlagsModule.FFlagMomentsCommentsListCountRefresh
local FFlagMomentsCommentsIxpEnabled = SharedFlagsModule.FFlagMomentsCommentsIxpEnabled
local FFlagMomentsServeEDPVideos = SharedFlagsModule.FFlagMomentsServeEDPVideos
local UseConfigurationModule = require(Moments.Hooks.useConfiguration)
local FeedMuteToggleContainerModule = require(Moments.Components.FeedMuteToggle.FeedMuteToggleContainer)
local GetFeedMuteVariantModule = require(Moments.Components.FeedMuteToggle.getFeedMuteVariant)
local UseShareMomentModule = require(Moments.Share.useShareMoment)
local UseCommentActionImpressionModule = require(script.Parent.useCommentActionImpression)
local ArrowThickToRight = BuilderIconsModule.Icon.ArrowThickToRight
local SpeechBubbleAlignLeft = BuilderIconsModule.Icon.SpeechBubbleAlignLeft

return ReactModule.memo(function(Frame)
	-- upvalues: ReactUtilsModule (copy), MomentContextModule (copy), UseSignalStateFunction (copy), GetMomentsCapabilitiesFunction (copy), UseShareMomentModule (copy), UseSignalBindingFunction (copy), FFlagMomentsComments (copy), FFlagMomentsCommentsListCountRefresh (copy), FFlagMomentsOptimisticProfilePending (copy), GetFeedMuteVariantModule (copy), UseConfigurationModule (copy), UseMomentsSessionFunction (copy), GetMomentsPreferencesStoreModule (copy), UseCommentCapabilitiesModule (copy), FFlagMomentsServeEDPVideos (copy), FFlagMomentsCommentsIxpEnabled (copy), UseCommentActionImpressionModule (copy), ReactModule (copy), ReactionButtonModule (copy), RailItemModule (copy), SpeechBubbleAlignLeft (copy), ArrowThickToRight (copy), ContextualMenuModule (copy), FFlagMomentsRecommendationContentTypeModule (copy), FFlagMomentsCreatorAnalyticsModule (copy), View (copy), FeedMuteToggleContainerModule (copy), FFlagMomentsActionRailSpacingModule (copy), FFlagMomentsActionRailNarrowWidthModule (copy)
	local NextOrder = ReactUtilsModule.createNextOrder()
	local UseMomentResult = MomentContextModule.useMoment()
	local Store = UseMomentResult.store
	local Data = Store.getData(false)
	local IsAd = Data.kind == "ad"
	local UseSignalStateResult = UseSignalStateFunction(GetMomentsCapabilitiesFunction(false).getIsEngagementMetricsEnabled)
	local UseSignalStateResult1 = UseSignalStateFunction(GetMomentsCapabilitiesFunction(false).getCanReactToMoments)
	local UseShareMomentModuleResult = UseShareMomentModule(Frame.moment)
	local AnimationRatio = UseMomentResult.animationRatio
	local UseSignalBindingResult = UseSignalBindingFunction(Store.getShareCount)
	local UseSignalBindingResult1 = if FFlagMomentsComments then UseSignalBindingFunction(Store.getCommentCount) else nil
	local v1 = nil
	local GetCommentCountIsCapped = Store.getCommentCountIsCapped
	
	if FFlagMomentsComments and FFlagMomentsCommentsListCountRefresh and GetCommentCountIsCapped ~= nil then
		v1 = UseSignalStateFunction(GetCommentCountIsCapped)
	end
	local UseSignalStateResult2 = UseSignalStateFunction(Store.getIsModerated)
	local IsIsPending: boolean = FFlagMomentsOptimisticProfilePending and Data.isPending == true
	local UseSignalStateResult2_1 = UseSignalStateResult2 or IsIsPending
	local FeedItemId = if Frame.moment == nil or Frame.moment.recommendationMetadata == nil then nil else Frame.moment.recommendationMetadata.feedItemId
	local UseSignalStateResult2_1_1 = UseSignalStateResult2_1 or (FeedItemId == nil or FeedItemId == "")
	local FeedMuteVariantModule = GetFeedMuteVariantModule()
	local NoFeedMuteVariantModule: boolean = UseConfigurationModule("feed_mute_enabled", false) and FeedMuteVariantModule == nil
	local FeedMuteButtonAnalyticsEnabled = UseConfigurationModule("feed_mute_button_analytics_enabled", false)
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
	local UseSignalStateResult3 = UseSignalStateFunction(UseMomentsSessionResult.getHideDetails)
	local Comments = if Frame.moment == nil then nil else Frame.moment.comments
	local IsEdpVideo: boolean = FFlagMomentsServeEDPVideos and (Frame.moment ~= nil and Frame.moment.entityType == "edpVideo")
	local NoComments = UseCommentCapabilitiesModule().canRead and (not UseSignalStateResult3 and (not IsAd and (not IsEdpVideo and (Comments == nil or Comments.viewerCanRead))))
	
	if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then
		UseCommentActionImpressionModule(NoComments and Frame.moment ~= nil)
	end
	local UseSignalStateResult4 = UseSignalStateFunction(MomentsPreferencesStoreModule.getFeedGlobalMute)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult4 (copy), MomentsPreferencesStoreModule (copy)
		return {
			isMuted = UseSignalStateResult4,
			toggle = MomentsPreferencesStoreModule.toggleFeedGlobalMute
		}
	end, {
		UseSignalStateResult4,
		MomentsPreferencesStoreModule.toggleFeedGlobalMute
	})
	local t = {}
	
	if UseSignalStateResult1 and not UseSignalStateResult3 and not IsAd then
		t.React = ReactModule.createElement(ReactionButtonModule, {
			animationRatio = AnimationRatio,
			isDisabled = UseSignalStateResult2_1,
			LayoutOrder = NextOrder()
		})
	end
	if FFlagMomentsComments and NoComments then
		t.Comment = ReactModule.createElement(RailItemModule, {
			testId = "moments-comment-button",
			LayoutOrder = NextOrder(),
			slot = SpeechBubbleAlignLeft,
			count = if UseSignalStateResult then UseSignalBindingResult1 else nil,
			countIsCapped = if FFlagMomentsCommentsListCountRefresh and v1 ~= nil then v1 else Comments ~= nil and Comments.countIsCapped == true,
			animationRatio = AnimationRatio,
			isDisabled = UseSignalStateResult2_1,
			onActivated = function()
				-- upvalues: UseSignalStateResult2_1 (copy), FeedItemId (copy), Frame (copy)
				if not UseSignalStateResult2_1 and FeedItemId ~= nil and FeedItemId ~= "" and Frame.onOpenComments ~= nil then
					Frame.onOpenComments()
				end
			end
		})
	end
	if not UseSignalStateResult3 then
		t.Share = ReactModule.createElement(RailItemModule, {
			LayoutOrder = NextOrder(),
			slot = ArrowThickToRight,
			count = if UseSignalStateResult then UseSignalBindingResult else nil,
			animationRatio = AnimationRatio,
			isDisabled = UseSignalStateResult2_1_1,
			onActivated = UseShareMomentModuleResult.onShareActivated
		})
		t.Music = ReactModule.createElement(require(script.Parent.MusicButton), {
			LayoutOrder = NextOrder(),
			moment = Frame.moment,
			animationRatio = AnimationRatio,
			isDisabled = UseSignalStateResult2
		})
	end
	if Frame.moment ~= nil then
		t.ContextualMenu = ReactModule.createElement(ContextualMenuModule, {
			isFeedMuteEnabled = NoFeedMuteVariantModule,
			isFeedMuteButtonAnalyticsEnabled = FeedMuteButtonAnalyticsEnabled,
			isDisabled = UseSignalStateResult2,
			layoutOrder = NextOrder(),
			moment = Frame.moment,
			contentType = if FFlagMomentsRecommendationContentTypeModule then Data.contentType else nil,
			momentStore = if FFlagMomentsCreatorAnalyticsModule then Store else nil,
			playbackVolume = UseMemoResult
		})
	end
	if FeedMuteVariantModule == "UnderMore" then
		t.ContextualMenu = ReactModule.createElement(View, {
			tag = "col align-x-center gap-xsmall auto-xy",
			LayoutOrder = NextOrder()
		}, {
			ContextualMenu = t.ContextualMenu,
			FeedMuteToggle = ReactModule.createElement(FeedMuteToggleContainerModule, { placement = "UnderMore", LayoutOrder = NextOrder() })
		})
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = if FFlagMomentsActionRailNarrowWidthModule then if FFlagMomentsActionRailSpacingModule then "col align-x-center gap-large size-1000-0 auto-y" else "col align-x-center size-1000-0 auto-y" elseif FFlagMomentsActionRailSpacingModule then "col align-x-center gap-large size-1200-0 auto-y" else "col size-1200-0 auto-y",
		testId = if FFlagMomentsActionRailSpacingModule or FFlagMomentsActionRailNarrowWidthModule then "moments-action-rail" else nil
	}, t)
end)