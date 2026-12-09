local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local ReactUtilsModule = require(Parent.ReactUtils)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local Speaker = BuilderIconsModule.Icon.Speaker
local SpeakerSlash = BuilderIconsModule.Icon.SpeakerSlash
local ThreeDotsVertical = BuilderIconsModule.Icon.ThreeDotsVertical
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local View = FoundationModule.View
local UseFocusOnMountFunction = FocusNavigationUtilsModule.useFocusOnMount
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseToggleStateFunction = MomentsCommonModule.Hooks.useToggleState
local CheckDebugAccessModule = require(Moments.Utils.checkDebugAccess)
local GetPostFeedItemIdModule = require(Moments.Utils.getPostFeedItemId)
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent
local ReportMomentsEngagementFunction = MomentsCommonModule.Analytics.reportMomentsEngagement
local EventNames = MomentsCommonModule.Analytics.EventNames
local RecommendationSource = MomentsCommonModule.Analytics.RecommendationSource
local ReportModalCovering = MomentsCommonModule.Media.reportModalCovering
local AccountSettingsCoveringModule = require(Moments.Components.Feed.accountSettingsCovering)
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local MakeFeedActionFieldsModule = require(Moments.Analytics.makeFeedActionFields)
local MakeRecommendationAttributionModule = require(Moments.Analytics.makeRecommendationAttribution)
local _ = require(Moments.Analytics.RecommendationContentType)
local ReportMomentModule = require(Moments.Moderation.reportMoment)
local UseFeedFunction = require(Moments.Components.Feed.FeedContext).useFeed
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local GetModeratedItemsStoreModule = require(Moments.Stores.GetModeratedItemsStore)
local GetToastStoreModule = require(Moments.Stores.GetToastStore)
local SignalActionTypeModule = require(Moments.Enums.SignalActionType)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsServeEDPVideos = SharedFlagsModule.FFlagMomentsServeEDPVideos
local MomentsUseSmallOverflowMenu = game:DefineFastFlag("MomentsUseSmallOverflowMenu", false)
local MomentsReportButtonAnalytics = game:DefineFastFlag("MomentsReportButtonAnalytics", false)
local FFlagMomentsContextualMenuFocusNavigationModule = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local FFlagMomentsPersonalizedRecommendationsEntryPointModule = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local FFlagMomentsCreatorAnalyticsModule = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsStatsDeepLink = SharedFlagsModule.FFlagMomentsStatsDeepLink
local UseStatsDeepLinkPostInsightsModule = require(Moments.Components.PostInsights.useStatsDeepLinkPostInsights)
local FFlagMomentsRecommendationContentTypeModule = require(Moments.Flags.FFlagMomentsRecommendationContentType)
local GetPostInsightsPageStoreModule = require(Moments.Components.PostInsights.getPostInsightsPageStore)
local PostInsightsStringsModule = require(Moments.Components.PostInsights.postInsightsStrings)
local PostInsightsCoachmarkModule = require(Moments.Components.PostInsights.PostInsightsCoachmark)
local DismissPostInsightsCoachmarkModule = require(Moments.Components.PostInsights.dismissPostInsightsCoachmark)
local FFlagMomentsOverflowButtonAnalyticsModule = require(Moments.Flags.FFlagMomentsOverflowButtonAnalytics)
local GetFFlagMomentsCoachmarkPersistenceFunction = MomentsCommonModule.Flags.GetFFlagMomentsCoachmarkPersistence
local _ = require(Moments.Components.Feed.Items.Moment.createMomentStore)
local ReportMomentDialogModule = require(Moments.Components.Feed.ReportMomentDialog)
local IpReportConfirmationDialogModule = require(Moments.Components.Feed.IpReportConfirmationDialog)
local UseMomentsHostFunction = require(Moments.MomentsHostContext).useMomentsHost
local LocalPlayer = game:GetService("Players").LocalPlayer

local function _(p1): boolean
	-- upvalues: LocalPlayer (copy)
	return p1.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil)
end

local config = {
	showDetails = "Feature.Moments.Action.ShowDetails",
	hideDetails = "Feature.Moments.Action.Hide",
	expand = "Feature.Moments.Action.Expand",
	minimize = "Feature.Moments.Action.Minimize",
	report = "Feature.Moments.Action.Report",
	delete = "Feature.Moments.Action.Delete",
	reportSubmittedTitle = "Feature.Moments.Label.ReportSubmittedTitle",
	reportSubmittedBody = "Feature.Moments.Label.ReportSubmittedBody"
}
local Frozen = table.freeze({
	label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
})
local EventMap = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useContextualMenuFocusNavigation(IsFocusable, IsDisabled, Callback)
	-- upvalues: ReactFocusNavigationModule (copy), FocusNavigationUtilsModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), EventMap (copy), UseFocusOnMountFunction (copy), ReactUtilsModule (copy)
	local GuiService = game:GetService("GuiService")
	local UseFocusGuiObjectResult = ReactFocusNavigationModule.useFocusGuiObject()
	local UseRegistryEntryResult = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
	local UseRegistryEntryResult1 = FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local NoCurrent: boolean = UseRegistryEntryResult1 ~= nil and (UseRefResult.current == nil or not UseRefResult.current:IsDescendantOf(UseRegistryEntryResult1))
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: GuiService (copy), UseRefResult1 (copy), Callback (copy), UseRefResult (copy), IsDisabled (copy), UseFocusGuiObjectResult (copy)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		local Current = UseRefResult1.current
		local IsSelectedCoreObjectMatch = Current ~= nil and (SelectedCoreObject ~= nil and (SelectedCoreObject == Current or SelectedCoreObject:IsDescendantOf(Current)))
		Callback()
		
		if IsSelectedCoreObjectMatch and UseRefResult.current ~= nil and not IsDisabled then
			UseFocusGuiObjectResult(UseRefResult.current, false)
		end
	end, {
		GuiService,
		Callback,
		UseFocusGuiObjectResult,
		IsDisabled
	})
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useDefaultFocusBehavior((UseFocusRootFunction({
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = IsFocusable,
		isAutoFocusRoot = IsFocusable and (UseRegistryEntryResult == nil and not NoCurrent),
		eventMap = EventMap,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), UseResult (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p1)
						-- upvalues: UseResult (upval)
						UseResult()
						p1:cancel()
					end)
				}
			}
		end, { UseResult })
	})))
	
	return {
		menuRef = ReactUtilsModule.useComposedRef(UseDefaultFocusBehaviorResult2, UseRefResult1),
		defaultFocusRef = UseFocusOnMountFunction(UseDefaultFocusBehaviorResult),
		triggerRef = UseRefResult,
		closeMenu = UseResult
	}
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), config (copy), FFlagMomentsCreatorAnalyticsModule (copy), PostInsightsStringsModule (copy), FFlagMomentsPersonalizedRecommendationsEntryPointModule (copy), Frozen (copy), UseFeedFunction (copy), SignalsReactModule (copy), GetMomentsCapabilitiesFunction (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsServeEDPVideos (copy), UseMomentsHostFunction (copy), UseToggleStateFunction (copy), FFlagMomentsContextualMenuFocusNavigationModule (copy), useContextualMenuFocusNavigation (copy), ReactModule (copy), FFlagMomentsOverflowButtonAnalyticsModule (copy), MakeFeedActionFieldsModule (copy), LocalPlayer (copy), FireAnalyticsEventFunction (copy), EventNames (copy), UseMomentsSessionFunction (copy), GetMomentsPreferencesStoreModule (copy), GetModeratedItemsStoreModule (copy), GetToastStoreModule (copy), CheckDebugAccessModule (copy), ReportMomentModule (copy), MakeRecommendationAttributionModule (copy), FFlagMomentsRecommendationContentTypeModule (copy), SignalActionTypeModule (copy), MomentsReportButtonAnalytics (copy), ReportMomentsEngagementFunction (copy), GetPostFeedItemIdModule (copy), ReportModalCovering (copy), GetFFlagMomentsCoachmarkPersistenceFunction (copy), DismissPostInsightsCoachmarkModule (copy), GetPostInsightsPageStoreModule (copy), FFlagMomentsStatsDeepLink (copy), UseStatsDeepLinkPostInsightsModule (copy), RecommendationSource (copy), Parent (copy), AccountSettingsCoveringModule (copy), FoundationModule (copy), FFlagMomentsOptimisticProfilePending (copy), Menu (copy), MomentsUseSmallOverflowMenu (copy), IconButton (copy), ThreeDotsVertical (copy), PostInsightsCoachmarkModule (copy), ReportMomentDialogModule (copy), IpReportConfirmationDialogModule (copy), Moments (copy), View (copy), SpeakerSlash (copy), Speaker (copy)
	local UseLocalizationResult = UseLocalizationFunction(config)
	local Analytics = if FFlagMomentsCreatorAnalyticsModule then UseLocalizationFunction(PostInsightsStringsModule.MENU_KEYS).analytics else ""
	local Label = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then UseLocalizationFunction(Frozen).label else ""
	local UseFeedResult = UseFeedFunction()
	local UseSignalStateResult = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then SignalsReactModule.useSignalState(GetMomentsCapabilitiesFunction(false).getCanShowPersonalizedRecommendationsEntryPoint) else false
	local IsIsAvatar: boolean = FFlagMomentsRenderAvatarPostsInFeed and (p1.moment.postAsset ~= nil and p1.moment.postAsset.isAvatar == true)
	local IsEdpVideo: boolean = FFlagMomentsServeEDPVideos and p1.moment.entityType == "edpVideo"
	local OpenMomentsFeedReportFunction = UseMomentsHostFunction().openMomentsFeedReport
	local UseToggleStateResult = UseToggleStateFunction()
	local MenuRef = nil
	local DefaultFocusRef = nil
	local TriggerRef = nil
	local CloseMenuFunction = UseToggleStateResult.disable
	
	if FFlagMomentsContextualMenuFocusNavigationModule then
		local UseContextualMenuFocusNavigationResult = useContextualMenuFocusNavigation(UseToggleStateResult.enabled, p1.isDisabled, UseToggleStateResult.disable)
		MenuRef = UseContextualMenuFocusNavigationResult.menuRef
		DefaultFocusRef = UseContextualMenuFocusNavigationResult.defaultFocusRef
		TriggerRef = UseContextualMenuFocusNavigationResult.triggerRef
		CloseMenuFunction = UseContextualMenuFocusNavigationResult.closeMenu
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local v1 = nil
	local UseStateResult2_1 = nil
	local UseResult = nil
	local Callback = nil
	local UseResult1 = nil
	
	if FFlagMomentsServeEDPVideos then
		v1, UseStateResult2_1 = ReactModule.useState(false)
		local UseRefResult = ReactModule.useRef(nil)
		UseResult = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), UseStateResult2_1 (ref)
			UseRefResult.current = Current
			UseStateResult2_1(true)
		end, {})
		Callback = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2_1 (ref)
			UseRefResult.current = nil
			UseStateResult2_1(false)
		end, {})
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), Callback (copy)
			local CurrentFunction: () -> () = UseRefResult.current
			Callback()
			
			if CurrentFunction then
				CurrentFunction()
			end
		end, { Callback })
	end
	local UseStateResult1, UseStateResult2_2 = ReactModule.useState(false)
	local ReportCode, v2 = ReactModule.useState("------")
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), CloseMenuFunction (ref), FFlagMomentsOverflowButtonAnalyticsModule (upval), p1 (copy), MakeFeedActionFieldsModule (upval), LocalPlayer (upval), FireAnalyticsEventFunction (upval), EventNames (upval)
		if UseToggleStateResult.enabled then
			CloseMenuFunction()
			
			return
		end
		UseToggleStateResult.enable()
		
		if FFlagMomentsOverflowButtonAnalyticsModule then
			local RecommendationMetadata = p1.moment.recommendationMetadata
			local Overflow = MakeFeedActionFieldsModule(p1.moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, "overflow")
			
			if Overflow ~= nil then
				Overflow.isOwnMoment = tostring(p1.moment.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil))
				FireAnalyticsEventFunction(EventNames.FeedOverflowButtonPressed, Overflow)
			end
		end
	end, {
		UseToggleStateResult.enabled,
		UseToggleStateResult.enable,
		CloseMenuFunction,
		if FFlagMomentsOverflowButtonAnalyticsModule then p1.moment else false
	})
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
	local ModeratedItemsStoreModule = GetModeratedItemsStoreModule(false)
	local ToastStoreModule = GetToastStoreModule(false)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMomentsSessionResult.getHideDetails)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(MomentsPreferencesStoreModule.getMinimized)
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), UseMomentsSessionResult (copy), FireAnalyticsEventFunction (upval), EventNames (upval), p1 (copy)
		CloseMenuFunction()
		UseMomentsSessionResult.toggleFeedDetailVisibility()
		FireAnalyticsEventFunction(EventNames.FeedHideDetailsButtonPressed, { momentId = p1.moment.momentId })
	end, {
		p1.moment,
		CloseMenuFunction,
		UseMomentsSessionResult.toggleFeedDetailVisibility
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), MomentsPreferencesStoreModule (copy), FireAnalyticsEventFunction (upval), EventNames (upval), p1 (copy)
		CloseMenuFunction()
		MomentsPreferencesStoreModule.toggleFeedScaleType()
		FireAnalyticsEventFunction(EventNames.FeedMinimizeButtonPressed, { momentId = p1.moment.momentId })
	end, {
		p1.moment,
		CloseMenuFunction,
		MomentsPreferencesStoreModule.toggleFeedScaleType
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: CheckDebugAccessModule (upval), MomentsPreferencesStoreModule (copy), CloseMenuFunction (ref)
		if CheckDebugAccessModule() then
			MomentsPreferencesStoreModule.toggleFeedDebugMode()
		end
		CloseMenuFunction()
	end, {
		CloseMenuFunction,
		MomentsPreferencesStoreModule.toggleFeedDebugMode
	})
	local UseResult6 = ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: p1 (copy), ReportMomentModule (upval), MakeRecommendationAttributionModule (upval), FFlagMomentsRecommendationContentTypeModule (upval), UseFeedResult (copy), SignalActionTypeModule (upval), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), ModeratedItemsStoreModule (copy), ToastStoreModule (copy), UseLocalizationResult (copy)
		if not p1.moment then
			return nil
		end
		local v3 = true
		local v4 = true
		local v5 = nil
		
		if not p4 then
			v3, v4, v126 = pcall(function()
				-- upvalues: ReportMomentModule (upval), p1 (upval), p2 (copy)
				return ReportMomentModule(p1.moment.recommendationMetadata.feedItemId, p2):await()
			end)
		end
		local RecommendationMetadata = p1.moment.recommendationMetadata
		local RecommendationAttributionModule = MakeRecommendationAttributionModule(RecommendationMetadata, nil, if FFlagMomentsRecommendationContentTypeModule then p1.contentType else nil)
		
		if RecommendationAttributionModule then
			local Success, Result = pcall(function()
				-- upvalues: UseFeedResult (upval), SignalActionTypeModule (upval), RecommendationAttributionModule (copy)
				UseFeedResult.logAction(SignalActionTypeModule.Report, RecommendationAttributionModule, {})
			end)
			
			if not Success then
				warn("Failed to log action event", Result)
			end
		end
		local Report = MakeFeedActionFieldsModule(p1.moment.momentId, RecommendationMetadata and RecommendationMetadata.feedItemId, RecommendationMetadata and RecommendationMetadata.tracingId, "report")
		
		if Report then
			FireAnalyticsEventFunction(EventNames.FeedAbuseReported, Report)
		end
		if not p3 then
			ModeratedItemsStoreModule.markReported(p1.moment.momentId)
			UseFeedResult.removeCurrentItem()
			ToastStoreModule.triggerToast({
				title = UseLocalizationResult.reportSubmittedTitle,
				text = UseLocalizationResult.reportSubmittedBody
			})
		end
		return if v3 and v4 and type(v5) == "table" then v5.reportCode else nil
	end, {
		p1.moment, UseFeedResult.logAction, UseFeedResult.removeCurrentItem,
		ModeratedItemsStoreModule.markReported, ToastStoreModule.triggerToast,
		UseLocalizationResult
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), MomentsReportButtonAnalytics (upval), ReportMomentsEngagementFunction (upval), GetPostFeedItemIdModule (upval), p1 (copy), FFlagMomentsServeEDPVideos (upval), IsEdpVideo (copy), OpenMomentsFeedReportFunction (copy), ReportModalCovering (upval), UseResult6 (copy), v2 (copy), UseStateResult2_2 (copy), UseResult (ref), UseStateResult2 (copy)
		CloseMenuFunction()
		
		if MomentsReportButtonAnalytics then
			ReportMomentsEngagementFunction("report_click")
		end
		local PostFeedItemIdModule = GetPostFeedItemIdModule(p1.moment)
		local FeedItemId = if FFlagMomentsServeEDPVideos and IsEdpVideo then p1.moment.recommendationMetadata.feedItemId else PostFeedItemIdModule
		
		if FeedItemId and OpenMomentsFeedReportFunction then
			ReportModalCovering.setCovering(true)
			OpenMomentsFeedReportFunction({
				feedItemId = FeedItemId,
				momentId = p1.moment.momentId,
				universeId = if FFlagMomentsServeEDPVideos then p1.moment.metadata.universeId or 0 else nil,
				onSubmit = function()
					-- upvalues: UseResult6 (upval)
					UseResult6(nil, false, true)
				end,
				onClose = function()
					-- upvalues: ReportModalCovering (upval)
					ReportModalCovering.setCovering(false)
				end,
				onIpReportCode = function(p2)
					-- upvalues: UseResult6 (upval), v2 (upval), UseStateResult2_2 (upval)
					UseResult6(nil, true, true)
					v2(if p2 and p2 ~= "" then p2 else "------")
					UseStateResult2_2(true)
				end,
				isEdpVideo = if FFlagMomentsServeEDPVideos then IsEdpVideo else nil,
				onEdpVideoIpReport = if FFlagMomentsServeEDPVideos then UseResult else nil
			})
			
			return
		end
		if not FFlagMomentsServeEDPVideos or not IsEdpVideo then
			UseStateResult2(true)
			
			return
		end
	end, {
		CloseMenuFunction, UseResult6, OpenMomentsFeedReportFunction,
		if FFlagMomentsServeEDPVideos then UseResult else nil, p1.moment,
		if FFlagMomentsServeEDPVideos then IsEdpVideo else false
	})
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		if UseStateResult2_2 then
			UseStateResult2_2(false)
		end
	end, {})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), UseMomentsSessionResult (copy), p1 (copy)
		CloseMenuFunction()
		UseMomentsSessionResult.requestDeletion(p1.moment.momentId, p1.moment.recommendationMetadata and p1.moment.recommendationMetadata.feedItemId, if p1.moment.recommendationMetadata then p1.moment.recommendationMetadata.tracingId else nil)
	end, {
		p1.moment,
		CloseMenuFunction,
		UseMomentsSessionResult.requestDeletion
	})
	local UseResult11 = if FFlagMomentsCreatorAnalyticsModule then ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), p1 (copy), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), GetFFlagMomentsCoachmarkPersistenceFunction (upval), DismissPostInsightsCoachmarkModule (upval), GetPostInsightsPageStoreModule (upval)
		CloseMenuFunction()
		local RecommendationMetadata = p1.moment.recommendationMetadata
		local Analytics = MakeFeedActionFieldsModule(p1.moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, "analytics")
		
		if Analytics ~= nil then
			FireAnalyticsEventFunction(EventNames.FeedAnalyticsButtonPressed, Analytics)
		end
		if GetFFlagMomentsCoachmarkPersistenceFunction() then
			DismissPostInsightsCoachmarkModule()
		end
		if p1.momentStore ~= nil then
			GetPostInsightsPageStoreModule(false).open({ moment = p1.moment, momentStore = p1.momentStore })
		end
	end, { p1.moment, p1.momentStore or false, CloseMenuFunction }) else nil
	
	if FFlagMomentsStatsDeepLink then
		UseStatsDeepLinkPostInsightsModule(p1.moment, p1.momentStore, FFlagMomentsCreatorAnalyticsModule and (p1.momentStore ~= nil and (p1.moment.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil) and (UseFeedResult.recommendationSource == RecommendationSource.Profile and UseFeedResult.isPlaybackActive))))
	end
	local UseResult12 = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then ReactModule.useCallback(function()
		-- upvalues: CloseMenuFunction (ref), p1 (copy), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), Parent (upval), AccountSettingsCoveringModule (upval)
		CloseMenuFunction()
		local RecommendationMetadata = p1.moment.recommendationMetadata
		local PersonalizedRecommendations = MakeFeedActionFieldsModule(p1.moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, "personalized_recommendations")
		
		if PersonalizedRecommendations ~= nil then
			FireAnalyticsEventFunction(EventNames.FeedPersonalizedRecommendationsButtonPressed, PersonalizedRecommendations)
		end
		local AccountSettingsEntryPointsModule = require(Parent.AccountSettingsEntryPoints)
		AccountSettingsEntryPointsModule.openAccountSettings(AccountSettingsEntryPointsModule.Page.PersonalizedRecommendations, {
			surfaceKey = "Client_Moments_Feed",
			onClosed = function()
				-- upvalues: AccountSettingsCoveringModule (upval)
				AccountSettingsCoveringModule.setCovering(false)
			end
		})
		AccountSettingsCoveringModule.setCovering(true)
	end, { p1.moment, CloseMenuFunction }) else nil
	local UseResult13 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		if not p1.isDisabled then
			p1.playbackVolume.toggle()
			
			return
		end
	end, { p1.isDisabled, p1.playbackVolume })
	local UseResult14 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FireAnalyticsEventFunction (upval), EventNames (upval)
		if not p1.isDisabled then
			FireAnalyticsEventFunction(if p1.playbackVolume.isMuted then EventNames.FeedUnmuteButtonPressed else EventNames.FeedMuteButtonPressed, { momentId = p1.moment.momentId })
			p1.playbackVolume.toggle()
			
			return
		end
	end, { p1.isDisabled, p1.playbackVolume, p1.moment })
	local UseResult15 = if p1.isFeedMuteButtonAnalyticsEnabled then UseResult14 else UseResult13
	local IsRecommendationSourceMatch: boolean = FFlagMomentsPersonalizedRecommendationsEntryPointModule and (UseSignalStateResult and UseFeedResult.recommendationSource == RecommendationSource.Trending)
	local Element = ReactModule.createElement(Menu, {
		align = FoundationModule.Enums.PopoverAlign.End,
		isOpen = UseToggleStateResult.enabled,
		items = ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult1 (copy), DefaultFocusRef (ref), UseLocalizationResult (copy), UseResult3 (copy), IsIsAvatar (copy), UseSignalStateResult2 (copy), UseResult4 (copy), p1 (copy), FFlagMomentsServeEDPVideos (upval), IsEdpVideo (copy), LocalPlayer (upval), FoundationModule (upval), UseResult7 (copy), FFlagMomentsOptimisticProfilePending (upval), UseResult10 (copy), FFlagMomentsCreatorAnalyticsModule (upval), UseFeedResult (copy), RecommendationSource (upval), Analytics (ref), UseResult11 (ref), CheckDebugAccessModule (upval), UseResult5 (copy), UseResult12 (copy), IsRecommendationSourceMatch (copy), Label (ref)
			local List = {
				{
					id = "details",
					icon = if UseSignalStateResult1 then "icons/actions/viewOn" else "icons/actions/viewOff",
					ref = DefaultFocusRef,
					text = if UseSignalStateResult1 then UseLocalizationResult.showDetails else UseLocalizationResult.hideDetails,
					onActivated = UseResult3
				}
			}
			
			if not IsIsAvatar then
				table.insert(List, {
					id = "minimize",
					icon = if UseSignalStateResult2 then "icons/actions/previewExpand" else "icons/actions/previewShrink",
					text = if UseSignalStateResult2 then UseLocalizationResult.expand else UseLocalizationResult.minimize,
					onActivated = UseResult4
				})
			end
			local IsNotFeedItemIdMatch: boolean = p1.moment.recommendationMetadata ~= nil and (p1.moment.recommendationMetadata.feedItemId ~= nil and p1.moment.recommendationMetadata.feedItemId ~= "")
			
			if FFlagMomentsServeEDPVideos and IsEdpVideo or p1.moment.creatorId ~= (if LocalPlayer then LocalPlayer.UserId else nil) and IsNotFeedItemIdMatch then
				table.insert(List, {
					id = "reportAbuse",
					icon = FoundationModule.Enums.IconName.Flag,
					text = UseLocalizationResult.report,
					onActivated = UseResult7
				})
			elseif IsNotFeedItemIdMatch and (not FFlagMomentsOptimisticProfilePending or p1.moment.status ~= "Pending") then
				table.insert(List, {
					id = "delete",
					icon = "icons/actions/delete",
					text = UseLocalizationResult.delete,
					onActivated = UseResult10
				})
			end
			if FFlagMomentsCreatorAnalyticsModule and p1.momentStore ~= nil and (p1.moment.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil) and UseFeedResult.recommendationSource == RecommendationSource.Profile) then
				table.insert(List, {
					id = "postInsights",
					icon = FoundationModule.Enums.IconName.ChartThreeVerticalBars,
					text = Analytics,
					onActivated = UseResult11
				})
			end
			if CheckDebugAccessModule() then
				table.insert(List, {
					id = "debug",
					icon = "icons/logo/block",
					text = "Toggle Debug Mode",
					onActivated = UseResult5
				})
			end
			return if IsRecommendationSourceMatch and UseResult12 ~= nil then {
				{ items = List },
				{
					items = {
						{
							id = "personalizedRecommendations",
							icon = FoundationModule.Enums.IconName.Gear,
							text = Label,
							onActivated = UseResult12
						}
					}
				}
			} else List
		end, {
			p1.moment, UseSignalStateResult1, UseSignalStateResult2, IsIsAvatar,
			UseLocalizationResult, UseResult5, UseResult3, UseResult4, UseResult7,
			UseResult10, if FFlagMomentsServeEDPVideos then IsEdpVideo else false,
			FFlagMomentsCreatorAnalyticsModule and p1.momentStore or false,
			FFlagMomentsCreatorAnalyticsModule and UseResult11 or false,
			if FFlagMomentsCreatorAnalyticsModule then Analytics else false,
			IsRecommendationSourceMatch, UseResult12 or false, Label,
			FFlagMomentsContextualMenuFocusNavigationModule and DefaultFocusRef or false
		}),
		onPressedOutside = UseToggleStateResult.disable,
		ref = MenuRef,
		side = FoundationModule.Enums.PopoverSide.Left,
		size = if MomentsUseSmallOverflowMenu then FoundationModule.Enums.InputSize.Small else nil
	}, {
		ContextualMenuButton = ReactModule.createElement(IconButton, {
			testId = "FeedContextualMenuButton",
			icon = ThreeDotsVertical,
			isDisabled = p1.isDisabled,
			onActivated = UseResult2,
			ref = TriggerRef,
			size = FoundationModule.Enums.InputSize.Large
		})
	})
	
	if FFlagMomentsCreatorAnalyticsModule and GetFFlagMomentsCoachmarkPersistenceFunction() and p1.momentStore ~= nil and p1.moment.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil) then
		Element = ReactModule.createElement(PostInsightsCoachmarkModule, {
			moment = p1.moment,
			momentStore = p1.momentStore,
			isDisabled = p1.isDisabled,
			isMenuOpen = UseToggleStateResult.enabled
		}, Element)
	end
	local Element1 = ReactModule.createElement(ReportMomentDialogModule, {
		isOpen = UseStateResult,
		onClose = UseResult8,
		onSubmitReport = UseResult6
	})
	local Element11 = if UseStateResult1 then ReactModule.createElement(IpReportConfirmationDialogModule, { reportCode = ReportCode, onClose = UseResult9 }) else nil
	local Element2 = if FFlagMomentsServeEDPVideos and v1 then ReactModule.createElement(require(Moments.Components.Feed.EdpVideoIpReportDialog), { onCancel = Callback, onContinue = UseResult1 }) else nil
	
	return if p1.isFeedMuteEnabled then ReactModule.createElement(View, {
		tag = "col align-x-right auto-xy",
		LayoutOrder = p1.layoutOrder
	}, {
		MuteAndMenuRow = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-x-right align-y-center gap-xsmall auto-xy"
		}, {
			FeedMuteButton = ReactModule.createElement(IconButton, {
				testId = "FeedMuteButton",
				icon = if p1.playbackVolume.isMuted then SpeakerSlash else Speaker,
				isDisabled = p1.isDisabled,
				onActivated = UseResult15,
				size = FoundationModule.Enums.InputSize.Medium
			}),
			ContextMenuPopover = Element
		}),
		ReportDialog = Element1,
		IpConfirmationDialog = Element11,
		EdpVideoIpReportDialog = if FFlagMomentsServeEDPVideos then Element2 else nil
	}) else ReactModule.createElement(View, {
		tag = "col align-x-center auto-xy",
		LayoutOrder = p1.layoutOrder
	}, {
		ContextMenuPopover = Element,
		ReportDialog = Element1,
		IpConfirmationDialog = Element11,
		EdpVideoIpReportDialog = if FFlagMomentsServeEDPVideos then Element2 else nil
	})
end