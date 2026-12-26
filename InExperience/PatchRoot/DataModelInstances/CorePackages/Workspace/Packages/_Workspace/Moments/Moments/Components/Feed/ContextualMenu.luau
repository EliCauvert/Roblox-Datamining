-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 23.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local BuilderIconsModule = require(Parent.BuilderIcons)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local LocalizationModule = require(Parent.Localization)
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
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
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
local FFlagMomentsSearchInterfaceModule = require(Moments.Flags.FFlagMomentsSearchInterface)
local FFlagMomentsContextualMenuFocusNavigationModule1 = FFlagMomentsContextualMenuFocusNavigationModule or FFlagMomentsSearchInterfaceModule
local FFlagMomentsPersonalizedRecommendationsEntryPointModule = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local FFlagMomentsCreatorAnalyticsModule = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsNotInterestedModule = require(Moments.Flags.FFlagMomentsNotInterested)
local FFlagMomentsStatsDeepLink = SharedFlagsModule.FFlagMomentsStatsDeepLink
local UseStatsDeepLinkPostInsightsModule = require(Moments.Components.PostInsights.useStatsDeepLinkPostInsights)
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
local LocalPlayer = Players.LocalPlayer

local function isOwnMoment(Moment): boolean --[[ Line: 87 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: LocalPlayer (copy)
	return Moment.creatorId == (if LocalPlayer then LocalPlayer.UserId else nil)
end

local Config = {
	showDetails = "Feature.Moments.Action.ShowDetails",
	hideDetails = "Feature.Moments.Action.Hide",
	expand = "Feature.Moments.Action.Expand",
	minimize = "Feature.Moments.Action.Minimize",
	notInterested = "Feature.Moments.Action.NotInterested",
	report = "Feature.Moments.Action.Report",
	delete = "Feature.Moments.Action.Delete",
	reportSubmittedTitle = "Feature.Moments.Label.ReportSubmittedTitle",
	reportSubmittedBody = "Feature.Moments.Label.ReportSubmittedBody"
}
local Frozen = table.freeze({
	label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
})
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function useContextualMenuFocusNavigation(p1, Enabled, IsDisabled, Callback)
	-- upvalues: FFlagMomentsContextualMenuFocusNavigationModule (copy), RecommendationSource (copy), ReactFocusNavigationModule (copy), FocusNavigationUtilsModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), Map (copy), UseFocusOnMountFunction (copy), ReactUtilsModule (copy)
	local FFlagMomentsContextualMenuFocusNavigationModule1 = FFlagMomentsContextualMenuFocusNavigationModule or p1.recommendationSource == RecommendationSource.Search
	local Enabled1 = FFlagMomentsContextualMenuFocusNavigationModule1 and Enabled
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
	local UseFocusRootResult = UseFocusRootFunction({
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = Enabled1,
		isAutoFocusRoot = Enabled1 and (UseRegistryEntryResult == nil and not NoCurrent),
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), UseResult (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p2)
						-- upvalues: UseResult (upval)
						UseResult()
						p2:cancel()
					end)
				}
			}
		end, { UseResult })
	})
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useDefaultFocusBehavior(UseFocusRootResult)
	local UseFocusOnMountResult = UseFocusOnMountFunction(UseDefaultFocusBehaviorResult)
	local UseComposedRefResult = ReactUtilsModule.useComposedRef(UseDefaultFocusBehaviorResult2, UseRefResult1)
	
	if FFlagMomentsContextualMenuFocusNavigationModule1 then
		return UseComposedRefResult, UseFocusOnMountResult, UseRefResult, UseResult
	else
		return nil, nil, nil, Callback
	end
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), FFlagMomentsCreatorAnalyticsModule (copy), PostInsightsStringsModule (copy), FFlagMomentsPersonalizedRecommendationsEntryPointModule (copy), Frozen (copy), UseFeedFunction (copy), FFlagMomentsNotInterestedModule (copy), SignalsReactModule (copy), GetMomentsCapabilitiesFunction (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsServeEDPVideos (copy), UseMomentsHostFunction (copy), UseToggleStateFunction (copy), FFlagMomentsContextualMenuFocusNavigationModule1 (copy), useContextualMenuFocusNavigation (copy), ReactModule (copy), FFlagMomentsOverflowButtonAnalyticsModule (copy), MakeFeedActionFieldsModule (copy), LocalPlayer (copy), FireAnalyticsEventFunction (copy), EventNames (copy), UseMomentsSessionFunction (copy), GetMomentsPreferencesStoreModule (copy), GetModeratedItemsStoreModule (copy), GetToastStoreModule (copy), CheckDebugAccessModule (copy), ReportMomentModule (copy), MakeRecommendationAttributionModule (copy), SignalActionTypeModule (copy), MomentsReportButtonAnalytics (copy), ReportMomentsEngagementFunction (copy), GetPostFeedItemIdModule (copy), ReportModalCovering (copy), GetFFlagMomentsCoachmarkPersistenceFunction (copy), DismissPostInsightsCoachmarkModule (copy), GetPostInsightsPageStoreModule (copy), FFlagMomentsStatsDeepLink (copy), UseStatsDeepLinkPostInsightsModule (copy), RecommendationSource (copy), Parent (copy), AccountSettingsCoveringModule (copy), FoundationModule (copy), FFlagMomentsOptimisticProfilePending (copy), FFlagMomentsSearchInterfaceModule (copy), Menu (copy), MomentsUseSmallOverflowMenu (copy), IconButton (copy), ThreeDotsVertical (copy), PostInsightsCoachmarkModule (copy), ReportMomentDialogModule (copy), IpReportConfirmationDialogModule (copy), Moments (copy), View (copy), SpeakerSlash (copy), Speaker (copy), isOwnMoment (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local Analytics = if FFlagMomentsCreatorAnalyticsModule then UseLocalizationFunction(PostInsightsStringsModule.MENU_KEYS).analytics else ""
	local Label = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then UseLocalizationFunction(Frozen).label else ""
	local UseFeedResult = UseFeedFunction()
	local HasSetNotInterestedSheetOpen: boolean = FFlagMomentsNotInterestedModule and UseFeedResult.setNotInterestedSheetOpen ~= nil
	local UseSignalStateResult = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then SignalsReactModule.useSignalState(GetMomentsCapabilitiesFunction(false).getCanShowPersonalizedRecommendationsEntryPoint) else false
	local IsIsAvatar: boolean = FFlagMomentsRenderAvatarPostsInFeed and (p1.moment.postAsset ~= nil and p1.moment.postAsset.isAvatar == true)
	local IsEdpVideo: boolean = FFlagMomentsServeEDPVideos and p1.moment.entityType == "edpVideo"
	local OpenMomentsFeedReportFunction = UseMomentsHostFunction().openMomentsFeedReport
	local UseToggleStateResult = UseToggleStateFunction()
	local Ref = nil
	local Ref1 = nil
	local Ref2 = nil
	local DisableFunction = UseToggleStateResult.disable
	
	if FFlagMomentsContextualMenuFocusNavigationModule1 then
		Ref, Ref1, Ref2, DisableFunction = useContextualMenuFocusNavigation(UseFeedResult, UseToggleStateResult.enabled, p1.isDisabled, UseToggleStateResult.disable)
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseToggleStateResult1 = if FFlagMomentsNotInterestedModule then UseToggleStateFunction() else nil
	local Enable = if UseToggleStateResult1 == nil then nil else UseToggleStateResult1.enable
	local UseResult = if FFlagMomentsNotInterestedModule and Enable ~= nil then ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), Enable (copy)
		DisableFunction()
		Enable()
	end, { DisableFunction, Enable }) else nil
	local v1 = nil
	local UseStateResult2_1 = nil
	local UseResult1 = nil
	local UseResult2 = nil
	local UseResult3 = nil
	
	if FFlagMomentsServeEDPVideos then
		v1, UseStateResult2_1 = ReactModule.useState(false)
		local UseRefResult = ReactModule.useRef(nil)
		UseResult1 = ReactModule.useCallback(function(Current)
			-- upvalues: UseRefResult (copy), UseStateResult2_1 (ref)
			UseRefResult.current = Current
			UseStateResult2_1(true)
		end, {})
		UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseStateResult2_1 (ref)
			UseRefResult.current = nil
			UseStateResult2_1(false)
		end, {})
		local Callback = UseResult2
		UseResult3 = ReactModule.useCallback(function()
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
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), DisableFunction (ref), FFlagMomentsOverflowButtonAnalyticsModule (upval), p1 (copy), MakeFeedActionFieldsModule (upval), LocalPlayer (upval), FireAnalyticsEventFunction (upval), EventNames (upval), isOwnMoment (upval)
		if UseToggleStateResult.enabled then
			DisableFunction()
			
			return
		end
		UseToggleStateResult.enable()
		
		if FFlagMomentsOverflowButtonAnalyticsModule then
			local RecommendationMetadata = p1.moment.recommendationMetadata
			local Overflow = MakeFeedActionFieldsModule(p1.moment.momentId, if RecommendationMetadata == nil then nil else RecommendationMetadata.feedItemId, if RecommendationMetadata == nil then nil else RecommendationMetadata.tracingId, "overflow")
			
			if Overflow ~= nil then
				Overflow.isOwnMoment = tostring(isOwnMoment(p1.moment))
				FireAnalyticsEventFunction(EventNames.FeedOverflowButtonPressed, Overflow)
			end
		end
	end, {
		UseToggleStateResult.enabled,
		UseToggleStateResult.enable,
		DisableFunction,
		if FFlagMomentsOverflowButtonAnalyticsModule then p1.moment else false
	})
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local MomentsPreferencesStoreModule = GetMomentsPreferencesStoreModule(false)
	local ModeratedItemsStoreModule = GetModeratedItemsStoreModule(false)
	local ToastStoreModule = GetToastStoreModule(false)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMomentsSessionResult.getHideDetails)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(MomentsPreferencesStoreModule.getMinimized)
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), UseMomentsSessionResult (copy), FireAnalyticsEventFunction (upval), EventNames (upval), p1 (copy)
		DisableFunction()
		UseMomentsSessionResult.toggleFeedDetailVisibility()
		FireAnalyticsEventFunction(EventNames.FeedHideDetailsButtonPressed, { momentId = p1.moment.momentId })
	end, {
		p1.moment,
		DisableFunction,
		UseMomentsSessionResult.toggleFeedDetailVisibility
	})
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), MomentsPreferencesStoreModule (copy), FireAnalyticsEventFunction (upval), EventNames (upval), p1 (copy)
		DisableFunction()
		MomentsPreferencesStoreModule.toggleFeedScaleType()
		FireAnalyticsEventFunction(EventNames.FeedMinimizeButtonPressed, { momentId = p1.moment.momentId })
	end, {
		p1.moment,
		DisableFunction,
		MomentsPreferencesStoreModule.toggleFeedScaleType
	})
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: CheckDebugAccessModule (upval), MomentsPreferencesStoreModule (copy), DisableFunction (ref)
		if CheckDebugAccessModule() then
			MomentsPreferencesStoreModule.toggleFeedDebugMode()
		end
		DisableFunction()
	end, {
		DisableFunction,
		MomentsPreferencesStoreModule.toggleFeedDebugMode
	})
	local UseResult8 = ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: p1 (copy), ReportMomentModule (upval), MakeRecommendationAttributionModule (upval), UseFeedResult (copy), SignalActionTypeModule (upval), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), ModeratedItemsStoreModule (copy), ToastStoreModule (copy), UseLocalizationResult (copy)
		if not p1.moment then
			return nil
		end
		local Enabled = true
		local Enabled1 = true
		local v3 = nil
		
		if not p4 then
			Enabled, Enabled1, v140 = pcall(function()
				-- upvalues: ReportMomentModule (upval), p1 (upval), p2 (copy)
				return ReportMomentModule(p1.moment.recommendationMetadata.feedItemId, p2):await()
			end)
		end
		local RecommendationMetadata = p1.moment.recommendationMetadata
		local RecommendationAttributionModule = MakeRecommendationAttributionModule(RecommendationMetadata, nil, p1.contentType)
		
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
		return if Enabled and Enabled1 and type(v3) == "table" then v3.reportCode else nil
	end, {
		p1.moment, UseFeedResult.logAction, UseFeedResult.removeCurrentItem,
		ModeratedItemsStoreModule.markReported, ToastStoreModule.triggerToast,
		UseLocalizationResult
	})
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), MomentsReportButtonAnalytics (upval), ReportMomentsEngagementFunction (upval), GetPostFeedItemIdModule (upval), p1 (copy), FFlagMomentsServeEDPVideos (upval), IsEdpVideo (copy), OpenMomentsFeedReportFunction (copy), ReportModalCovering (upval), UseResult8 (copy), v2 (copy), UseStateResult2_2 (copy), UseResult1 (ref), UseStateResult2 (copy)
		DisableFunction()
		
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
					-- upvalues: UseResult8 (upval)
					UseResult8(nil, false, true)
				end,
				onClose = function()
					-- upvalues: ReportModalCovering (upval)
					ReportModalCovering.setCovering(false)
				end,
				onIpReportCode = function(p2)
					-- upvalues: UseResult8 (upval), v2 (upval), UseStateResult2_2 (upval)
					UseResult8(nil, true, true)
					v2(if p2 and p2 ~= "" then p2 else "------")
					UseStateResult2_2(true)
				end,
				isEdpVideo = if FFlagMomentsServeEDPVideos then IsEdpVideo else nil,
				onEdpVideoIpReport = if FFlagMomentsServeEDPVideos then UseResult1 else nil
			})
			
			return
		end
		if not FFlagMomentsServeEDPVideos or not IsEdpVideo then
			UseStateResult2(true)
		end
	end, {
		DisableFunction, UseResult8, OpenMomentsFeedReportFunction,
		if FFlagMomentsServeEDPVideos then UseResult1 else nil, p1.moment,
		if FFlagMomentsServeEDPVideos then IsEdpVideo else false
	})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		if UseStateResult2_2 then
			UseStateResult2_2(false)
		end
	end, {})
	local UseResult12 = ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), UseMomentsSessionResult (copy), p1 (copy)
		DisableFunction()
		UseMomentsSessionResult.requestDeletion(p1.moment.momentId, p1.moment.recommendationMetadata and p1.moment.recommendationMetadata.feedItemId, if p1.moment.recommendationMetadata then p1.moment.recommendationMetadata.tracingId else nil)
	end, {
		p1.moment,
		DisableFunction,
		UseMomentsSessionResult.requestDeletion
	})
	local UseResult13 = if FFlagMomentsCreatorAnalyticsModule then ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), p1 (copy), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), GetFFlagMomentsCoachmarkPersistenceFunction (upval), DismissPostInsightsCoachmarkModule (upval), GetPostInsightsPageStoreModule (upval)
		DisableFunction()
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
	end, { p1.moment, p1.momentStore or false, DisableFunction }) else nil
	
	if FFlagMomentsStatsDeepLink then
		UseStatsDeepLinkPostInsightsModule(p1.moment, p1.momentStore, FFlagMomentsCreatorAnalyticsModule and (p1.momentStore ~= nil and (isOwnMoment(p1.moment) and (UseFeedResult.recommendationSource == RecommendationSource.Profile and UseFeedResult.isPlaybackActive))))
	end
	local UseResult14 = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then ReactModule.useCallback(function()
		-- upvalues: DisableFunction (ref), p1 (copy), MakeFeedActionFieldsModule (upval), FireAnalyticsEventFunction (upval), EventNames (upval), Parent (upval), AccountSettingsCoveringModule (upval)
		DisableFunction()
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
	end, { p1.moment, DisableFunction }) else nil
	local UseResult15 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy)
		if not p1.isDisabled then
			p1.playbackVolume.toggle()
		end
	end, { p1.isDisabled, p1.playbackVolume })
	local UseResult16 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FireAnalyticsEventFunction (upval), EventNames (upval)
		if not p1.isDisabled then
			FireAnalyticsEventFunction(if p1.playbackVolume.isMuted then EventNames.FeedUnmuteButtonPressed else EventNames.FeedMuteButtonPressed, { momentId = p1.moment.momentId })
			p1.playbackVolume.toggle()
		end
	end, { p1.isDisabled, p1.playbackVolume, p1.moment })
	local UseResult17 = if p1.isFeedMuteButtonAnalyticsEnabled then UseResult16 else UseResult15
	local IsRecommendationSourceMatch: boolean = FFlagMomentsPersonalizedRecommendationsEntryPointModule and (UseSignalStateResult and UseFeedResult.recommendationSource == RecommendationSource.Trending)
	local Element = ReactModule.createElement(Menu, {
		align = FoundationModule.Enums.PopoverAlign.End,
		isOpen = UseToggleStateResult.enabled,
		items = ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult1 (copy), Ref1 (ref), UseLocalizationResult (copy), UseResult5 (copy), IsIsAvatar (copy), UseSignalStateResult2 (copy), UseResult6 (copy), p1 (copy), FFlagMomentsNotInterestedModule (upval), HasSetNotInterestedSheetOpen (copy), LocalPlayer (upval), UseResult (copy), FoundationModule (upval), FFlagMomentsServeEDPVideos (upval), IsEdpVideo (copy), UseResult9 (copy), FFlagMomentsOptimisticProfilePending (upval), UseResult12 (copy), FFlagMomentsCreatorAnalyticsModule (upval), UseFeedResult (copy), RecommendationSource (upval), Analytics (ref), UseResult13 (ref), CheckDebugAccessModule (upval), UseResult7 (copy), UseResult14 (copy), IsRecommendationSourceMatch (copy), Label (ref), isOwnMoment (upval)
			local List = {
				{
					id = "details",
					icon = if UseSignalStateResult1 then "icons/actions/viewOn" else "icons/actions/viewOff",
					ref = Ref1,
					text = if UseSignalStateResult1 then UseLocalizationResult.showDetails else UseLocalizationResult.hideDetails,
					onActivated = UseResult5
				}
			}
			
			if not IsIsAvatar then
				table.insert(List, {
					id = "minimize",
					icon = if UseSignalStateResult2 then "icons/actions/previewExpand" else "icons/actions/previewShrink",
					text = if UseSignalStateResult2 then UseLocalizationResult.expand else UseLocalizationResult.minimize,
					onActivated = UseResult6
				})
			end
			local IsNotFeedItemIdMatch: boolean = p1.moment.recommendationMetadata ~= nil and (p1.moment.recommendationMetadata.feedItemId ~= nil and p1.moment.recommendationMetadata.feedItemId ~= "")
			
			if FFlagMomentsNotInterestedModule and HasSetNotInterestedSheetOpen and IsNotFeedItemIdMatch and (p1.moment.creatorId ~= (if LocalPlayer then LocalPlayer.UserId else nil) and UseResult ~= nil) then
				table.insert(List, {
					id = "notInterested",
					icon = FoundationModule.Enums.IconName.ThumbDown,
					text = UseLocalizationResult.notInterested,
					onActivated = UseResult
				})
			end
			if FFlagMomentsServeEDPVideos and IsEdpVideo or p1.moment.creatorId ~= (if LocalPlayer then LocalPlayer.UserId else nil) and IsNotFeedItemIdMatch then
				table.insert(List, {
					id = "reportAbuse",
					icon = FoundationModule.Enums.IconName.Flag,
					text = UseLocalizationResult.report,
					onActivated = UseResult9
				})
			elseif IsNotFeedItemIdMatch and (not FFlagMomentsOptimisticProfilePending or p1.moment.status ~= "Pending") then
				table.insert(List, {
					id = "delete",
					icon = "icons/actions/delete",
					text = UseLocalizationResult.delete,
					onActivated = UseResult12
				})
			end
			if FFlagMomentsCreatorAnalyticsModule and p1.momentStore ~= nil and (isOwnMoment(p1.moment) and UseFeedResult.recommendationSource == RecommendationSource.Profile) then
				table.insert(List, {
					id = "postInsights",
					icon = FoundationModule.Enums.IconName.ChartThreeVerticalBars,
					text = Analytics,
					onActivated = UseResult13
				})
			end
			if CheckDebugAccessModule() then
				table.insert(List, {
					id = "debug",
					icon = "icons/logo/block",
					text = "Toggle Debug Mode",
					onActivated = UseResult7
				})
			end
			return if IsRecommendationSourceMatch and UseResult14 ~= nil then {
				{ items = List },
				{
					items = {
						{
							id = "personalizedRecommendations",
							icon = FoundationModule.Enums.IconName.Gear,
							text = Label,
							onActivated = UseResult14
						}
					}
				}
			} else List
		end, {
			p1.moment, UseSignalStateResult1, UseSignalStateResult2, IsIsAvatar,
			UseLocalizationResult, UseResult7, UseResult5, UseResult6, UseResult9,
			UseResult12, if FFlagMomentsServeEDPVideos then IsEdpVideo else false,
			FFlagMomentsCreatorAnalyticsModule and p1.momentStore or false,
			FFlagMomentsCreatorAnalyticsModule and UseResult13 or false,
			if FFlagMomentsCreatorAnalyticsModule then Analytics else false,
			IsRecommendationSourceMatch, UseResult14 or false, Label, Ref1 or false,
			FFlagMomentsNotInterestedModule and UseResult or false,
			HasSetNotInterestedSheetOpen,
			if FFlagMomentsSearchInterfaceModule then UseFeedResult.recommendationSource or false else nil
		}),
		onPressedOutside = UseToggleStateResult.disable,
		ref = Ref,
		side = FoundationModule.Enums.PopoverSide.Left,
		size = if MomentsUseSmallOverflowMenu then FoundationModule.Enums.InputSize.Small else nil
	}, {
		ContextualMenuButton = ReactModule.createElement(IconButton, {
			testId = "FeedContextualMenuButton",
			icon = ThreeDotsVertical,
			isDisabled = p1.isDisabled,
			onActivated = UseResult4,
			ref = Ref2,
			size = FoundationModule.Enums.InputSize.Large
		})
	})
	
	if FFlagMomentsCreatorAnalyticsModule and GetFFlagMomentsCoachmarkPersistenceFunction() and p1.momentStore ~= nil and isOwnMoment(p1.moment) then
		Element = ReactModule.createElement(PostInsightsCoachmarkModule, {
			moment = p1.moment,
			momentStore = p1.momentStore,
			isDisabled = p1.isDisabled,
			isMenuOpen = UseToggleStateResult.enabled
		}, Element)
	end
	local Element1 = ReactModule.createElement(ReportMomentDialogModule, {
		isOpen = UseStateResult,
		onClose = UseResult10,
		onSubmitReport = UseResult8
	})
	local Element2 = if UseStateResult1 then ReactModule.createElement(IpReportConfirmationDialogModule, { reportCode = ReportCode, onClose = UseResult11 }) else nil
	local Element3 = if FFlagMomentsServeEDPVideos and v1 then ReactModule.createElement(require(Moments.Components.Feed.EdpVideoIpReportDialog), { onCancel = UseResult2, onContinue = UseResult3 }) else nil
	local Element4 = if FFlagMomentsNotInterestedModule and HasSetNotInterestedSheetOpen and UseToggleStateResult1 ~= nil and UseToggleStateResult1.enabled then ReactModule.createElement(require(script.Parent.NotInterestedSheet), {
		moment = p1.moment,
		contentType = p1.contentType,
		onClose = UseToggleStateResult1.disable
	}) else nil
	
	if p1.isFeedMuteEnabled then
		return ReactModule.createElement(View, {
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
					onActivated = UseResult17,
					size = FoundationModule.Enums.InputSize.Medium
				}),
				ContextMenuPopover = Element
			}),
			ReportDialog = Element1,
			IpConfirmationDialog = Element2,
			EdpVideoIpReportDialog = Element3,
			NotInterestedSheet = Element4
		})
	else
		return ReactModule.createElement(View, {
			tag = "col align-x-center auto-xy",
			LayoutOrder = p1.layoutOrder
		}, {
			ContextMenuPopover = Element,
			ReportDialog = Element1,
			IpConfirmationDialog = Element2,
			EdpVideoIpReportDialog = Element3,
			NotInterestedSheet = Element4
		})
	end
end