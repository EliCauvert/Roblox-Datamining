local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local AppNavBarModule = require(Parent.AppNavBar)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppEventsModule = require(Parent.RobloxAppEvents)
local RoactNavigationModule = require(Parent.RoactNavigation)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local View = require(Parent.Foundation).View
local UseMomentsSearchSessionModule = require(Moments.Components.MomentSearch.useMomentsSearchSession)
local Callback = if require(Moments.Flags.FFlagMomentsSearchInterface) then UseMomentsSearchSessionModule else function()
	return {
		isOpen = false,
		onSearch = nil,
		provider = nil,
		onClose = function() end
	}
end
local TopBarModule = require(Moments.Components.TopBar)
local MomentsFeedSurfaceModule = require(Moments.Components.MomentsFeedSurface)
local FeedModule = require(Moments.Components.Feed)
local CreationFlowScreen = require(Parent.MomentsCreation).CreationFlowScreen
local FTUXEducationScreenModule = require(Moments.Components.FTUXEducationScreen)
local UseMomentsHostFunction = require(Moments.MomentsHostContext).useMomentsHost
local ConstantsModule = require(Moments.Constants)
local UseScreenBottomInsetModule = require(Moments.Hooks.useScreenBottomInset)
local UseFeedPlaybackActiveModule = require(Moments.Hooks.useFeedPlaybackActive)
local UseMomentsTabIsVisibleModule = require(Moments.Hooks.useMomentsTabIsVisible)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local NavigationDestinationTypeModule = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEventModule = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEngagementToastsModule = require(Moments.Flags.FFlagMomentsEngagementToasts)
local UseEngagementToastSurfaceModule = if FFlagMomentsEngagementToastsModule then require(Moments.Engagement.useEngagementToastSurface) else nil
local FFlagMomentsFixRecommendationImpressionLifecycleModule = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsFlushDwellBeforeNavigationModule = require(Moments.Flags.FFlagMomentsFlushDwellBeforeNavigation)
local FFlagMomentsPersonalizedRecommendationsEntryPointModule = require(Moments.Flags.FFlagMomentsPersonalizedRecommendationsEntryPoint)
local UseCreationEntryModule = require(Moments.Hooks.useCreationEntry)
local UseUploadHostModule = require(Moments.Hooks.useUploadHost)
local LogCreateIntentModule = require(Moments.Analytics.logCreateIntent)
local GetUploadStoreModule = require(Moments.Stores.GetUploadStore)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentOverlayInsetContextModule = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsFeedAboveNavBarModule = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScrollModule = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local FIntMomentsNavBarHideAfterSwipesModule = require(Moments.Flags.FIntMomentsNavBarHideAfterSwipes)
local UseScrollAwayExposureModule = if require(Moments.Flags.FFlagMomentsScrollAwayIxpEnabled) then require(Moments.Hooks.useScrollAwayExposure) else function() end
local FFlagMomentsFixFeedForDeviceSafeInsetsModule = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local ShouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local ShouldUseDeviceSafeInsets1 = FFlagMomentsFixFeedForDeviceSafeInsetsModule and ShouldUseDeviceSafeInsets
local GetImmersiveChromeStoreModule = require(Moments.Stores.GetImmersiveChromeStore)
local MomentsLocalStorageModule = require(Parent.MomentsCommon.MomentsLocalStorage)
local MomentsLocalStorageKeysModule = require(Parent.MomentsCommon.MomentsLocalStorageKeys)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local CreateMomentsFeedSourceModule = require(Moments.Stores.GetMomentsStore.createMomentsFeedSource)
local MomentsFeedTypeModule = require(Moments.Enums.MomentsFeedType)
local FFlagMomentsFollowingFeedModule = require(Moments.Flags.FFlagMomentsFollowingFeed)
local FFlagMomentsRecommendationFeedTypeModule = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local UseFeedSelectionModule = if FFlagMomentsFollowingFeedModule then require(Moments.Hooks.useFeedSelection) else nil
local FeedSwitchFadeModule = if FFlagMomentsFollowingFeedModule then require(Moments.Components.FeedSwitchFade) else nil
local CreateSignalTrackerFunction = require(Moments.SignalTracker).createSignalTracker
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsCreateAvatarPosts = SharedFlagsModule.FFlagMomentsCreateAvatarPosts
local FFlagEnableArgus = SharedFlagsModule.FFlagEnableArgus
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsPostFeedback = SharedFlagsModule.FFlagMomentsPostFeedback
local FFlagMomentsPostFeedbackIxpEnabledModule = require(Moments.Flags.FFlagMomentsPostFeedbackIxpEnabled)
local IsStudioModule = require(Parent.MomentsCommon.isStudio)
local ReportModalCovering = require(Parent.MomentsCommon).Media.reportModalCovering
local AccountSettingsCoveringModule = require(Moments.Components.Feed.accountSettingsCovering)
local GetFFlagArgusStudioMockFeedModule = require(Moments.Flags.GetFFlagArgusStudioMockFeed)
local CreateMockFeedSourceFunction = FeedModule.createMockFeedSource
local SignalTracker = if FFlagEnableArgus then CreateSignalTrackerFunction() else nil
local MomentUnavailableDialogModule = require(Moments.Components.MomentUnavailableDialog)
local CreateRecommendationTelemetryFunction = FeedModule.createRecommendationTelemetry
local MomentsCommonModule = require(Parent.MomentsCommon)
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local SessionManager = Analytics.SessionManager
local FunnelEventNames = Analytics.FunnelEventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local FireFunnelAnalyticsEventFunction = Analytics.fireFunnelAnalyticsEvent
local UseMomentsGatingFunction = MomentsCommonModule.Hooks.useMomentsGating
local MomentsUpload = nil

local function _()
	-- upvalues: MomentsUpload (ref), Parent (copy)
	if MomentsUpload == nil then
		MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
	end
	return MomentsUpload
end

local _ = function(p1, p2)
	-- upvalues: UseNavigationFocusFunction (copy), UseMomentsTabIsVisibleModule (copy), UseEngagementToastSurfaceModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
	local UseMomentsTabIsVisibleModuleResult1 = UseNavigationFocusResult and UseMomentsTabIsVisibleModuleResult or p1
	
	if UseEngagementToastSurfaceModule ~= nil then
		UseEngagementToastSurfaceModule(UseMomentsTabIsVisibleModuleResult1, p2)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), MomentsLocalStorageModule (copy), MomentsLocalStorageKeysModule (copy), UseScreenBottomInsetModule (copy), Callback (copy), UseFeedPlaybackActiveModule (copy), FFlagMomentsNavigationEventModule (copy), UseMomentsTabIsVisibleModule (copy), SignalsReactModule (copy), GetMomentsPreferencesStoreModule (copy), UseMomentsSessionFunction (copy), UseMomentsHostFunction (copy), FFlagMomentsCreateAvatarPosts (copy), UseMomentsGatingFunction (copy), UseCreationEntryModule (copy), UseUploadHostModule (copy), FFlagMomentsPostFeedback (copy), FFlagMomentsPostFeedbackIxpEnabledModule (copy), SessionManager (copy), FunnelEventNames (copy), FireFunnelAnalyticsEventFunction (copy), IsStudioModule (copy), GetFFlagArgusStudioMockFeedModule (copy), CreateMockFeedSourceFunction (copy), CreateMomentsFeedSourceModule (copy), SignalTracker (copy), FFlagEnableArgus (copy), CreateRecommendationTelemetryFunction (copy), FFlagMomentsRecommendationFeedTypeModule (copy), MomentsFeedTypeModule (copy), FFlagMomentsFollowingFeedModule (copy), FFlagMomentsHideNavBarOnScrollModule (copy), MomentsCommonModule (copy), AppNavBarModule (copy), FIntMomentsNavBarHideAfterSwipesModule (copy), UseScrollAwayExposureModule (copy), GetImmersiveChromeStoreModule (copy), ReportModalCovering (copy), FFlagMomentsPersonalizedRecommendationsEntryPointModule (copy), AccountSettingsCoveringModule (copy), FFlagMomentsFixRecommendationImpressionLifecycleModule (copy), FFlagMomentsEngagementToastsModule (copy), UseNavigationFocusFunction (copy), UseEngagementToastSurfaceModule (copy), NavigationDestinationTypeModule (copy), LogCreateIntentModule (copy), UseFeedSelectionModule (copy), FFlagMomentsFlushDwellBeforeNavigationModule (copy), RoactNavigationModule (copy), RobloxAppEventsModule (copy), AppPage (copy), GetUploadStoreModule (copy), MomentsUpload (ref), Parent (copy), FireAnalyticsEventFunction (copy), EventNames (copy), TopBarModule (copy), FFlagMomentsFixFeedForDeviceSafeInsetsModule (copy), ShouldUseDeviceSafeInsets (copy), MomentOverlayInsetContextModule (copy), FFlagMomentsFeedAboveNavBarModule (copy), View (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), ShouldUseDeviceSafeInsets1 (copy), ConstantsModule (copy), FeedSwitchFadeModule (copy), MomentsFeedSurfaceModule (copy), Moments (copy), MomentUnavailableDialogModule (copy), CreationFlowScreen (copy), FTUXEducationScreenModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: MomentsLocalStorageModule (upval), MomentsLocalStorageKeysModule (upval)
		return not MomentsLocalStorageModule.getField(MomentsLocalStorageKeysModule.CreateTooltipSeen)
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseScreenBottomInsetModuleResult: number = UseScreenBottomInsetModule()
	local CallbackResult = Callback()
	local UseFeedPlaybackActiveModuleResult = UseFeedPlaybackActiveModule()
	local v1 = true
	local UseSignalStateResult = false
	
	if FFlagMomentsNavigationEventModule then
		v1 = UseMomentsTabIsVisibleModule()
		UseSignalStateResult = SignalsReactModule.useSignalState(GetMomentsPreferencesStoreModule(false).getIsTeleporting)
	end
	local UseMomentsSessionResult = UseMomentsSessionFunction()
	local UseMomentsHostResult = UseMomentsHostFunction()
	local OpenOwnMomentsFunction = UseMomentsHostResult.openOwnMoments
	local OpenAvatarMomentsCreation = if FFlagMomentsCreateAvatarPosts then UseMomentsHostResult.openAvatarMomentsCreation else nil
	local UseMomentsGatingResult = UseMomentsGatingFunction()
	local PlatformIntegrationEnabled = UseMomentsGatingResult.isFlyoutEntryEnabled and UseMomentsGatingResult.platformIntegrationEnabled
	local IsCreationEnabled = UseMomentsGatingResult ~= nil and UseMomentsGatingResult.isCreationEnabled
	local UseCreationEntryModuleResult = UseCreationEntryModule()
	local UseUploadHostModuleResult = UseUploadHostModule({
		onExit = UseCreationEntryModuleResult.onExitCreation,
		captureSource = UseCreationEntryModuleResult.captureSource,
		postFeedback = if FFlagMomentsPostFeedback then true else nil,
		logsPostFeedbackExposure = if FFlagMomentsPostFeedbackIxpEnabledModule then true else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: SessionManager (upval), FunnelEventNames (upval), FireFunnelAnalyticsEventFunction (upval)
		FireFunnelAnalyticsEventFunction(FunnelEventNames.FunnelTypes.AppNavigation, FunnelEventNames.AppNavigationSteps.TrendingScreenView, SessionManager.getSessionId(FunnelEventNames.FunnelTypes.AppNavigation) or SessionManager.startSession(FunnelEventNames.FunnelTypes.AppNavigation))
	end, {})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(true)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsStudioModule (upval), GetFFlagArgusStudioMockFeedModule (upval), CreateMockFeedSourceFunction (upval), CreateMomentsFeedSourceModule (upval), UseMomentsSessionResult (copy), SignalTracker (upval), UseResult (copy)
		return if IsStudioModule() and GetFFlagArgusStudioMockFeedModule() then CreateMockFeedSourceFunction() else CreateMomentsFeedSourceModule(UseMomentsSessionResult.getMomentsSessionId, {
			signalTracker = SignalTracker,
			onDeepLinkedMomentUnavailable = UseResult
		})
	end, { UseMomentsSessionResult, UseResult })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagEnableArgus (upval), CreateRecommendationTelemetryFunction (upval), UseMomentsSessionResult (copy), SignalTracker (upval), FFlagMomentsRecommendationFeedTypeModule (upval), MomentsFeedTypeModule (upval)
		return if FFlagEnableArgus then CreateRecommendationTelemetryFunction({
			getMomentsSessionId = UseMomentsSessionResult.getMomentsSessionId,
			signalTracker = SignalTracker,
			feedType = if FFlagMomentsRecommendationFeedTypeModule then MomentsFeedTypeModule.Trending else nil
		}) else nil
	end, { UseMomentsSessionResult })
	local UseMemoResult2 = if FFlagMomentsRecommendationFeedTypeModule and FFlagMomentsFollowingFeedModule then ReactModule.useMemo(function()
		-- upvalues: FFlagEnableArgus (upval), CreateRecommendationTelemetryFunction (upval), UseMomentsSessionResult (copy), SignalTracker (upval), MomentsFeedTypeModule (upval)
		return if FFlagEnableArgus then CreateRecommendationTelemetryFunction({
			getMomentsSessionId = UseMomentsSessionResult.getMomentsSessionId,
			signalTracker = SignalTracker,
			feedType = MomentsFeedTypeModule.Following
		}) else nil
	end, { UseMomentsSessionResult }) else nil
	local IsUseFormFactorResultMatch: boolean = if FFlagMomentsHideNavBarOnScrollModule then MomentsCommonModule.Hooks.useFormFactor() == MomentsCommonModule.Enums.FormFactor.MobilePortrait else false
	local FIntMomentsNavBarHideAfterSwipesModule1 = if FFlagMomentsHideNavBarOnScrollModule and AppNavBarModule.getScrollAwayEnabled() and UseScreenBottomInsetModuleResult > 0 and IsUseFormFactorResultMatch then FIntMomentsNavBarHideAfterSwipesModule else nil
	local IsFIntMomentsNavBarHideAfterSwipesModuleAbove: boolean = FIntMomentsNavBarHideAfterSwipesModule1 ~= nil and FIntMomentsNavBarHideAfterSwipesModule1 > 0
	UseScrollAwayExposureModule(v1, UseScreenBottomInsetModuleResult)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(GetImmersiveChromeStoreModule(false).getOverlayCovering)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(ReportModalCovering.getCovering)
	local UseSignalStateResult3 = if FFlagMomentsPersonalizedRecommendationsEntryPointModule then SignalsReactModule.useSignalState(AccountSettingsCoveringModule.getCovering) else false
	local NoUseSignalStateResult3 = not UseCreationEntryModuleResult.isCreating and (not UseSignalStateResult1 and (not UseStateResult1 and (not UseSignalStateResult2 and not UseSignalStateResult3)))
	
	if FFlagMomentsFixRecommendationImpressionLifecycleModule then
		NoUseSignalStateResult3 = NoUseSignalStateResult3 and UseFeedPlaybackActiveModuleResult
	end
	if FFlagMomentsEngagementToastsModule then
		local Inverted = not (NoUseSignalStateResult3 and UseFeedPlaybackActiveModuleResult) or UseCreationEntryModuleResult.showFtux
		local UseNavigationFocusResult = UseNavigationFocusFunction()
		local UseMomentsTabIsVisibleModuleResult = UseMomentsTabIsVisibleModule()
		local UseMomentsTabIsVisibleModuleResult1 = UseNavigationFocusResult and UseMomentsTabIsVisibleModuleResult or UseSignalStateResult1
		
		if UseEngagementToastSurfaceModule ~= nil then
			UseEngagementToastSurfaceModule(UseMomentsTabIsVisibleModuleResult1, Inverted)
		end
	end
	local NoUseSignalStateResult3_1: boolean = UseFeedPlaybackActiveModuleResult and (not UseCreationEntryModuleResult.isCreating and (not UseStateResult1 and (not UseSignalStateResult2 and not UseSignalStateResult3)))
	
	if CallbackResult.isOpen then
		NoUseSignalStateResult3 = false
		NoUseSignalStateResult3_1 = false
	end
	local ExperienceJoin = if FFlagMomentsNavigationEventModule then if UseSignalStateResult then NavigationDestinationTypeModule.ExperienceJoin elseif UseCreationEntryModuleResult.isCreating then NavigationDestinationTypeModule.Create elseif UseSignalStateResult2 then NavigationDestinationTypeModule.Report elseif v1 then nil else NavigationDestinationTypeModule.Exit else nil
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.refresh(p2)
		end
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.flushView(p2)
		end
	end, {})
	local UseResult3 = if FFlagMomentsCreateAvatarPosts then ReactModule.useCallback(function()
		-- upvalues: LogCreateIntentModule (upval), FunnelEventNames (upval), FFlagMomentsNavigationEventModule (upval), UseResult2 (copy), NavigationDestinationTypeModule (upval), OpenAvatarMomentsCreation (copy)
		LogCreateIntentModule(FunnelEventNames.CreationIntentSource.TopBar)
		
		if FFlagMomentsNavigationEventModule then
			UseResult2(NavigationDestinationTypeModule.Create)
		end
		if OpenAvatarMomentsCreation ~= nil then
			OpenAvatarMomentsCreation()
		end
	end, { UseResult2, OpenAvatarMomentsCreation }) else nil
	local UseResult4 = if FFlagMomentsCreateAvatarPosts and OpenAvatarMomentsCreation ~= nil then UseResult3 else nil
	local UseFeedSelectionModuleResult = if UseFeedSelectionModule == nil then nil else UseFeedSelectionModule({
		trendingSource = UseMemoResult,
		trendingTelemetry = UseMemoResult1,
		followingTelemetry = if FFlagMomentsRecommendationFeedTypeModule then UseMemoResult2 else nil,
		refreshFeed = UseResult1,
		flushView = UseResult2
	})
	local UseMemoResult3 = if UseFeedSelectionModuleResult == nil then UseMemoResult else UseFeedSelectionModuleResult.source
	local UseMemoResult4 = if UseFeedSelectionModuleResult == nil then UseMemoResult1 else UseFeedSelectionModuleResult.telemetry
	ReactModule.useEffect(function()
		-- upvalues: FFlagMomentsFlushDwellBeforeNavigationModule (upval), p1 (copy), RoactNavigationModule (upval), UseResult2 (copy)
		if FFlagMomentsFlushDwellBeforeNavigationModule and p1.navigation.addListener ~= nil then
			local AddListenerResult = p1.navigation.addListener(RoactNavigationModule.Events.WillBlur, function()
				-- upvalues: UseResult2 (upval)
				UseResult2()
			end)
			
			return function()
				-- upvalues: AddListenerResult (copy)
				AddListenerResult.remove()
			end
		else
			return nil
		end
	end, { p1.navigation, UseResult2 })
	ReactModule.useEffect(function()
		-- upvalues: RobloxAppEventsModule (upval), AppPage (upval), CallbackResult (copy), UseFeedSelectionModuleResult (copy), MomentsFeedTypeModule (upval), UseResult1 (copy)
		local ReloadPageConnection = RobloxAppEventsModule.ReloadPage:connect(function(Moments)
			-- upvalues: AppPage (upval), CallbackResult (upval), UseFeedSelectionModuleResult (upval), MomentsFeedTypeModule (upval), UseResult1 (upval)
			if Moments == AppPage.Moments then
				CallbackResult.onClose()
				
				if UseFeedSelectionModuleResult ~= nil and UseFeedSelectionModuleResult.getSelected() == MomentsFeedTypeModule.Following then
					UseFeedSelectionModuleResult.select(MomentsFeedTypeModule.Trending)
					
					return
				end
				UseResult1()
			end
		end)
		
		return function()
			-- upvalues: ReloadPageConnection (copy)
			ReloadPageConnection:disconnect()
		end
	end, {
		UseResult1,
		UseFeedSelectionModuleResult,
		CallbackResult.onClose
	})
	local UploadStoreModule = GetUploadStoreModule(false)
	local UseSignalStateResult4 = SignalsReactModule.useSignalState(UploadStoreModule.getState)
	local UseSignalStateResult41 = SignalsReactModule.useSignalState(UploadStoreModule.getUploadedMoment)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult4 (copy), UseRefResult1 (copy), UseFeedSelectionModuleResult (copy), MomentsFeedTypeModule (upval), MomentsUpload (upval), Parent (upval), CallbackResult (copy), UseRefResult (copy), UseSignalStateResult41 (copy), UseResult1 (copy)
		if UseSignalStateResult4 ~= "Success" then
			UseRefResult1.current = UseSignalStateResult4
			
			return
		end
		if UseRefResult1.current ~= "Success" then
			UseRefResult1.current = UseSignalStateResult4
			
			if UseFeedSelectionModuleResult == nil or UseFeedSelectionModuleResult.getSelected() ~= MomentsFeedTypeModule.Following then
				CallbackResult.onClose()
				local Current = UseRefResult.current
				
				if type(UseSignalStateResult41) == "table" and UseSignalStateResult41.momentId ~= nil and Current ~= nil then
					if MomentsUpload == nil then
						MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
					end
					MomentsUpload:debug("event=feed_prepend_uploaded momentId={} assetId={}", UseSignalStateResult41.momentId, (tostring(UseSignalStateResult41.assetId)))
					Current.prependMoment(UseSignalStateResult41)
					
					return
				else
					if MomentsUpload == nil then
						MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
					end
					MomentsUpload:debug("event=feed_refresh_after_upload uploadedMoment={} hasController={}", tostring(UseSignalStateResult41), (tostring(Current ~= nil)))
					UseResult1()
				end
			else
				if MomentsUpload == nil then
					MomentsUpload = require(Parent.Loggers).Logger:new("Moments.Upload")
				end
				MomentsUpload:debug("event=feed_upload_skipped_on_following")
				
				return
			end
		end
	end, {
		UseSignalStateResult4,
		UseSignalStateResult41,
		UseResult1,
		UseFeedSelectionModuleResult,
		CallbackResult.onClose
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), MomentsLocalStorageModule (upval), MomentsLocalStorageKeysModule (upval)
		UseStateResult2(false)
		MomentsLocalStorageModule.setField(MomentsLocalStorageKeysModule.CreateTooltipSeen, true)
	end, {})
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: LogCreateIntentModule (upval), FunnelEventNames (upval), UseCreationEntryModuleResult (copy)
		LogCreateIntentModule(FunnelEventNames.CreationIntentSource.TopBar)
		UseCreationEntryModuleResult.onCreatePressed()
	end, { UseCreationEntryModuleResult.onCreatePressed })
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), UseFeedSelectionModuleResult (copy), MomentsFeedTypeModule (upval), UseResult1 (copy), FFlagMomentsNavigationEventModule (upval), NavigationDestinationTypeModule (upval)
		FireAnalyticsEventFunction(EventNames.FeedHomeButtonPressed)
		
		if UseFeedSelectionModuleResult == nil then
			UseResult1(if FFlagMomentsNavigationEventModule then NavigationDestinationTypeModule.Trending else nil)
			
			return
		else
			UseFeedSelectionModuleResult.select(MomentsFeedTypeModule.Trending)
		end
	end, { UseResult1, UseFeedSelectionModuleResult })
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), OpenOwnMomentsFunction (copy), FFlagMomentsFlushDwellBeforeNavigationModule (upval), UseResult2 (copy), FFlagMomentsNavigationEventModule (upval), NavigationDestinationTypeModule (upval)
		FireAnalyticsEventFunction(EventNames.MyCreationButtonPressed)
		
		if OpenOwnMomentsFunction ~= nil then
			if FFlagMomentsFlushDwellBeforeNavigationModule then
				UseResult2(if FFlagMomentsNavigationEventModule then NavigationDestinationTypeModule.MyMoments else nil)
			end
			OpenOwnMomentsFunction()
		end
	end, { OpenOwnMomentsFunction, UseResult2 })
	local UseResult9 = ReactModule.useCallback(function(Trending)
		-- upvalues: MomentsFeedTypeModule (upval), UseResult7 (copy), UseFeedSelectionModuleResult (copy)
		if Trending == MomentsFeedTypeModule.Trending then
			UseResult7()
			
			return
		end
		if UseFeedSelectionModuleResult ~= nil then
			UseFeedSelectionModuleResult.select(Trending)
		end
	end, { UseResult7, UseFeedSelectionModuleResult })
	local UseMemoResult41 = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), TopBarModule (upval), CallbackResult (copy), UseStateResult (copy), UseFeedPlaybackActiveModuleResult (copy), IsCreationEnabled (copy), PlatformIntegrationEnabled (copy), UseResult5 (copy), UseResult6 (copy), FFlagMomentsCreateAvatarPosts (upval), UseResult4 (copy), UseResult7 (copy), UseResult8 (copy), UseFeedSelectionModuleResult (copy), UseResult9 (copy)
		return ReactModule.createElement(TopBarModule, {
			isBaseScreen = true,
			showTopScrim = true,
			onSearch = CallbackResult.onSearch,
			showFtuxTooltip = UseStateResult and (UseFeedPlaybackActiveModuleResult and (IsCreationEnabled and not CallbackResult.isOpen)),
			showHamburger = PlatformIntegrationEnabled,
			onFtuxTooltipDismissed = UseResult5,
			onCreatePressed = if IsCreationEnabled then UseResult6 else nil,
			onCreateAvatarMomentPressed = if FFlagMomentsCreateAvatarPosts then UseResult4 else nil,
			onNavigateToTrending = UseResult7,
			onNavigateToMyMoments = UseResult8,
			selectedFeedType = if UseFeedSelectionModuleResult == nil then nil else UseFeedSelectionModuleResult.selected,
			onFeedTypeSelected = if UseFeedSelectionModuleResult == nil then nil else UseResult9
		})
	end, {
		UseStateResult, UseFeedPlaybackActiveModuleResult, IsCreationEnabled,
		PlatformIntegrationEnabled, UseResult5, UseResult6,
		if FFlagMomentsCreateAvatarPosts then UseResult4 else nil, UseResult7,
		UseResult8, UseResult9, UseFeedSelectionModuleResult, CallbackResult.onSearch,
		CallbackResult.isOpen
	})
	local YOffset = 0
	
	if FFlagMomentsFixFeedForDeviceSafeInsetsModule then
		local UseDeviceInsetsResult = MomentsCommonModule.Hooks.useDeviceInsets()
		YOffset = if ShouldUseDeviceSafeInsets then UseDeviceInsetsResult.top else 0
	end
	return ReactModule.createElement(View, {
		backgroundStyle = if FFlagMomentsRenderAvatarPostsInFeed then { Transparency = 1 } else nil,
		tag = {
			["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed
		}
	}, {
		Surface = ReactModule.createElement(MomentsFeedSurfaceModule, {
			trackSurfaceLoad = true,
			source = UseMemoResult3,
			active = NoUseSignalStateResult3,
			playbackActive = NoUseSignalStateResult3_1,
			telemetry = UseMemoResult4,
			inactiveDestination = ExperienceJoin,
			controllerRef = UseRefResult,
			header = UseMemoResult41,
			renderFeedContainer = ReactModule.useCallback(function(Feed)
				-- upvalues: ReactModule (upval), MomentOverlayInsetContextModule (upval), UseScreenBottomInsetModuleResult (copy), IsFIntMomentsNavBarHideAfterSwipesModuleAbove (copy), AppNavBarModule (upval), FFlagMomentsFeedAboveNavBarModule (upval), View (upval), FFlagMomentsRenderAvatarPostsInFeed (upval), ShouldUseDeviceSafeInsets1 (upval), YOffset (ref), ConstantsModule (upval), FeedSwitchFadeModule (upval), UseFeedSelectionModuleResult (copy)
				local Element = ReactModule.createElement(MomentOverlayInsetContextModule.Context.Provider, { value = UseScreenBottomInsetModuleResult }, { Feed = Feed })
				local RatioContext = MomentOverlayInsetContextModule.RatioContext
				
				if IsFIntMomentsNavBarHideAfterSwipesModuleAbove and RatioContext ~= nil then
					Element = ReactModule.createElement(RatioContext.Provider, {
						value = AppNavBarModule.VisibilityControl.getFooterBinding()
					}, { Feed = Element })
				end
				return ReactModule.createElement(View, {
					testId = "--moments-feed-container-full-bleed",
					backgroundStyle = if FFlagMomentsRenderAvatarPostsInFeed then { Transparency = 1 } else nil,
					tag = { ["size-full"] = not ShouldUseDeviceSafeInsets1 },
					Position = if ShouldUseDeviceSafeInsets1 then UDim2.fromOffset(0, -YOffset) else nil,
					Size = if ShouldUseDeviceSafeInsets1 then UDim2.new(1, 0, 1, YOffset) else nil,
					padding = if FFlagMomentsFeedAboveNavBarModule and not IsFIntMomentsNavBarHideAfterSwipesModuleAbove then { bottom = UDim.new(0, UseScreenBottomInsetModuleResult) } else nil,
					ZIndex = ConstantsModule.DisplayOrder.Feed
				}, {
					Feed = Element,
					SwitchFade = if FeedSwitchFadeModule == nil or UseFeedSelectionModuleResult == nil then nil else ReactModule.createElement(FeedSwitchFadeModule, {
						ZIndex = 2,
						feedKey = UseFeedSelectionModuleResult.selected
					})
				})
			end, {
				UseScreenBottomInsetModuleResult,
				YOffset,
				UseFeedSelectionModuleResult,
				IsFIntMomentsNavBarHideAfterSwipesModuleAbove
			}),
			emptyState = if UseFeedSelectionModuleResult == nil then nil else UseFeedSelectionModuleResult.emptyState,
			caughtUpState = if UseFeedSelectionModuleResult == nil then nil else UseFeedSelectionModuleResult.caughtUpState,
			appNavBarHideAfterSwipes = FIntMomentsNavBarHideAfterSwipesModule1
		}),
		Search = if CallbackResult.isOpen and CallbackResult.provider ~= nil then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = ConstantsModule.DisplayOrder.Modals,
			padding = { bottom = UDim.new(0, UseScreenBottomInsetModuleResult) }
		}, {
			Screen = ReactModule.createElement(require(Moments.Components.MomentSearch.MomentSearchContainer), {
				provider = CallbackResult.provider,
				onBack = CallbackResult.onClose,
				playbackActive = UseFeedPlaybackActiveModuleResult and (not UseSignalStateResult2 and (not UseCreationEntryModuleResult.isCreating and (not UseSignalStateResult1 and (not UseStateResult1 and not UseSignalStateResult3)))),
				bottomInset = UseScreenBottomInsetModuleResult
			})
		}) else nil,
		MomentUnavailableDialog = if UseFeedPlaybackActiveModuleResult and UseStateResult1 then ReactModule.createElement(MomentUnavailableDialogModule, {
			onDismiss = function()
				-- upvalues: UseStateResult2_1 (copy)
				UseStateResult2_1(false)
			end
		}) else nil,
		CreationFlowOverlay = if UseCreationEntryModuleResult.isCreating then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = ConstantsModule.DisplayOrder.Modals
		}, {
			Screen = ReactModule.createElement(CreationFlowScreen, { host = UseUploadHostModuleResult })
		}) else nil,
		FtuxOverlay = if UseCreationEntryModuleResult.showFtux then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = ConstantsModule.DisplayOrder.Modals
		}, {
			Screen = ReactModule.createElement(FTUXEducationScreenModule, { onClose = UseCreationEntryModuleResult.onExitFtux })
		}) else nil
	})
end