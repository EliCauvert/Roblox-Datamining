local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local NavigationModule = require(Parent.Navigation)
local RoactNavigationModule = require(Parent.RoactNavigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentsCommonModule = require(Parent.MomentsCommon)
local IsStudioModule = require(Parent.MomentsCommon.isStudio)
local ConstantsModule = require(Moments.Constants)
local ImmersiveFeedKind = ConstantsModule.ImmersiveFeedKind
local MomentsHostShellModule = require(Moments.Components.MomentsHostShell)
local _ = require(Moments.MomentsHostContext)
local MomentsFeedSurfaceModule = require(Moments.Components.MomentsFeedSurface)
local MomentsBackHeaderModule = require(Moments.Components.MomentsBackHeader)
local CreationFlowScreen = require(Parent.MomentsCreation).CreationFlowScreen
local FTUXEducationScreenModule = require(Moments.Components.FTUXEducationScreen)
local FeedModule = require(Moments.Components.Feed)
local MomentPushedFeedSafeAreaContextModule = require(Moments.Components.Feed.Items.Moment.MomentPushedFeedSafeAreaContext)
local CreateMomentsStoreModule = require(Moments.Stores.GetMomentsStore.createMomentsStore)
local CreateMomentsFeedSourceModule = require(Moments.Stores.GetMomentsStore.createMomentsFeedSource)
local GetDeepLinkStoreModule = require(Moments.Stores.GetDeepLinkStore)
local CreateUserMomentsFeedSourceModule = require(Moments.Stores.GetMomentsStore.createUserMomentsFeedSource)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local UseCreationEntryModule = require(Moments.Hooks.useCreationEntry)
local UseResetTeleportingOnGameLeaveModule = require(Moments.Hooks.useResetTeleportingOnGameLeave)
local UseUploadHostModule = require(Moments.Hooks.useUploadHost)
local LogCreateIntentModule = require(Moments.Analytics.logCreateIntent)
local LogMomentsLayerExposureFunction = MomentsCommonModule.Utils.logMomentsLayerExposure
local FFlagMomentsCreateAvatarPosts = SharedFlagsModule.FFlagMomentsCreateAvatarPosts
local FFlagMomentsFlushDwellBeforeNavigation = SharedFlagsModule.FFlagMomentsFlushDwellBeforeNavigation
local NavigationDestinationTypeModule = require(Moments.Enums.NavigationDestinationType)
local MomentsFeedTypeModule = require(Moments.Enums.MomentsFeedType)
local FFlagMomentsNavigationEvent = SharedFlagsModule.FFlagMomentsNavigationEvent
local FFlagMomentsPersonalizedRecommendationsEntryPoint = SharedFlagsModule.FFlagMomentsPersonalizedRecommendationsEntryPoint
local MomentsImmersiveNavigationMenu = game:DefineFastFlag("MomentsImmersiveNavigationMenu", false)
local MomentsImmersiveResetTeleportOnLeave = game:DefineFastFlag("MomentsImmersiveResetTeleportOnLeave", false)
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local CreateSignalTrackerFunction = require(Moments.SignalTracker).createSignalTracker
local View = FoundationModule.View
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseNavigationFunction = NavigationModule.useNavigation
local UseSignalStateFunction = SignalsReactModule.useSignalState
local FFlagEnableArgus = SharedFlagsModule.FFlagEnableArgus
local FFlagMomentsSurfaceEngagementTelemetry = SharedFlagsModule.FFlagMomentsSurfaceEngagementTelemetry
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagMomentsStatsDeepLink = SharedFlagsModule.FFlagMomentsStatsDeepLink
local FFlagMomentsAvatarLookTryOn = SharedFlagsModule.FFlagMomentsAvatarLookTryOn
local Analytics = MomentsCommonModule.Analytics
local EventNames = Analytics.EventNames
local FunnelEventNames = Analytics.FunnelEventNames
local FireAnalyticsEventFunction = Analytics.fireAnalyticsEvent
local FeedPlaybackSuspension = MomentsCommonModule.Media.feedPlaybackSuspension
local ReportModalCovering = MomentsCommonModule.Media.reportModalCovering
local AccountSettingsCoveringModule = require(Moments.Components.Feed.accountSettingsCovering)
local UseDeviceInsetsFunction = MomentsCommonModule.Hooks.useDeviceInsets
local UseMomentsGatingFunction = MomentsCommonModule.Hooks.useMomentsGating
local CreateRecommendationTelemetryFunction = FeedModule.createRecommendationTelemetry
local CreateMockFeedSourceFunction = FeedModule.createMockFeedSource

local function PushedFeedSafeAreaProvider(p1)
	-- upvalues: UseDeviceInsetsFunction (copy), ReactModule (copy), MomentPushedFeedSafeAreaContextModule (copy)
	return ReactModule.createElement(MomentPushedFeedSafeAreaContextModule.Context.Provider, { value = UseDeviceInsetsFunction() }, { Content = p1.children })
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), CreateMomentsStoreModule (copy), FFlagEnableArgus (copy), CreateSignalTrackerFunction (copy), FFlagMomentsOptimisticProfilePending (copy), UseCreationEntryModule (copy), UseUploadHostModule (copy), LogCreateIntentModule (copy), FunnelEventNames (copy), UseMomentsGatingFunction (copy), ImmersiveFeedKind (copy), GetDeepLinkStoreModule (copy), FFlagMomentsStatsDeepLink (copy), CreateUserMomentsFeedSourceModule (copy), IsStudioModule (copy), SharedFlagsModule (copy), CreateMockFeedSourceFunction (copy), CreateMomentsFeedSourceModule (copy), FFlagMomentsSurfaceEngagementTelemetry (copy), CreateRecommendationTelemetryFunction (copy), MomentsFeedTypeModule (copy), LogMomentsLayerExposureFunction (copy), FireAnalyticsEventFunction (copy), EventNames (copy), Analytics (copy), UseNavigationFocusFunction (copy), UseSignalStateFunction (copy), FeedPlaybackSuspension (copy), GetMomentsPreferencesStoreModule (copy), MomentsImmersiveResetTeleportOnLeave (copy), UseResetTeleportingOnGameLeaveModule (copy), ReportModalCovering (copy), FFlagMomentsPersonalizedRecommendationsEntryPoint (copy), AccountSettingsCoveringModule (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsNavigationEvent (copy), NavigationDestinationTypeModule (copy), FFlagMomentsFlushDwellBeforeNavigation (copy), UseNavigationFunction (copy), RoactNavigationModule (copy), MomentsImmersiveNavigationMenu (copy), MomentsBackHeaderModule (copy), MomentsFeedSurfaceModule (copy), PushedFeedSafeAreaProvider (copy), View (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), ConstantsModule (copy), CreationFlowScreen (copy), FTUXEducationScreenModule (copy), MomentsHostShellModule (copy), FFlagMomentsAvatarLookTryOn (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	
	if UseRefResult1.current == nil then
		UseRefResult1.current = CreateMomentsStoreModule()
	end
	local Current = UseRefResult1.current
	local UseRefResult2 = ReactModule.useRef(nil)
	
	if UseRefResult2.current == nil and FFlagEnableArgus then
		UseRefResult2.current = CreateSignalTrackerFunction()
	end
	local Current1 = UseRefResult2.current
	local FeedKind = p1.feedKind
	local TargetUserId = p1.targetUserId
	local InitialIndex = p1.initialIndex
	local InitialMomentId = if FFlagMomentsOptimisticProfilePending then p1.initialMomentId else nil
	local UseCreationEntryModuleResult = UseCreationEntryModule({ manageTabBarVisibility = false })
	local UseUploadHostModuleResult = UseUploadHostModule({
		onExit = UseCreationEntryModuleResult.onExitCreation,
		captureSource = UseCreationEntryModuleResult.captureSource
	})
	local OnCreatePressed = if UseCreationEntryModuleResult == nil then nil else UseCreationEntryModuleResult.onCreatePressed
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OnCreatePressed (copy), LogCreateIntentModule (upval), FunnelEventNames (upval)
		if OnCreatePressed ~= nil then
			LogCreateIntentModule(FunnelEventNames.CreationIntentSource.TopBar)
			OnCreatePressed()
		end
	end, { OnCreatePressed })
	local IsCreationEnabled = UseMomentsGatingFunction().isCreationEnabled
	local IsCreationEnabled1 = FeedKind == ImmersiveFeedKind.Trending and IsCreationEnabled
	local IsCreating = IsCreationEnabled1 and (UseCreationEntryModuleResult ~= nil and UseCreationEntryModuleResult.isCreating)
	local ShowFtux = IsCreationEnabled1 and (UseCreationEntryModuleResult ~= nil and UseCreationEntryModuleResult.showFtux)
	local DeepLinkedMomentId = p1.deepLinkedMomentId
	local DeepLinkedMomentTargetIdType = p1.deepLinkedMomentTargetIdType
	local UseRefResult3 = ReactModule.useRef(nil)
	
	if DeepLinkedMomentId ~= nil then
		local Text: string = `{DeepLinkedMomentId}:{tostring(DeepLinkedMomentTargetIdType)}`
		
		if UseRefResult3.current ~= Text then
			GetDeepLinkStoreModule().setDeepLinkedMoment(DeepLinkedMomentId, DeepLinkedMomentTargetIdType)
			UseRefResult3.current = Text
		end
	end
	local StatsFeedItemId = if FFlagMomentsStatsDeepLink and FeedKind == ImmersiveFeedKind.User then p1.statsFeedItemId else nil
	local UseRefResult4 = if FFlagMomentsStatsDeepLink then ReactModule.useRef(nil) else nil
	
	if UseRefResult4 ~= nil then
		UseRefResult4.current = p1.onStatsMomentUnavailable
	end
	if FFlagMomentsStatsDeepLink then
		ReactModule.useEffect(function()
			-- upvalues: StatsFeedItemId (copy), GetDeepLinkStoreModule (upval)
			if StatsFeedItemId == nil then
				return nil
			else
				local DeepLinkStoreModule = GetDeepLinkStoreModule()
				DeepLinkStoreModule.setPendingStatsFeedItemId(StatsFeedItemId)
				
				return function()
					-- upvalues: DeepLinkStoreModule (copy), StatsFeedItemId (upval)
					if DeepLinkStoreModule.getPendingStatsFeedItemId(false) == StatsFeedItemId then
						DeepLinkStoreModule.setPendingStatsFeedItemId(nil)
					end
				end
			end
		end, { StatsFeedItemId })
	end
	local OnStatsTargetUnavailable = if StatsFeedItemId == nil then nil else function()
		-- upvalues: GetDeepLinkStoreModule (upval), UseRefResult4 (copy)
		GetDeepLinkStoreModule().setPendingStatsFeedItemId(nil)
		local Current: () -> () = if UseRefResult4 == nil then nil else UseRefResult4.current
		
		if Current ~= nil then
			Current()
		end
	end
	local List = {
		FeedKind, TargetUserId, InitialIndex, InitialMomentId, Current, Current1
	}
	
	if FFlagMomentsStatsDeepLink then
		table.insert(List, StatsFeedItemId or false)
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FeedKind (copy), ImmersiveFeedKind (upval), CreateUserMomentsFeedSourceModule (upval), TargetUserId (copy), InitialIndex (copy), InitialMomentId (copy), StatsFeedItemId (copy), OnStatsTargetUnavailable (copy), IsStudioModule (upval), SharedFlagsModule (upval), CreateMockFeedSourceFunction (upval), CreateMomentsFeedSourceModule (upval), Current (copy), Current1 (copy)
		return if FeedKind == ImmersiveFeedKind.User then CreateUserMomentsFeedSourceModule(TargetUserId or 0, {
			initialIndex = InitialIndex,
			initialMomentId = InitialMomentId,
			statsFeedItemId = StatsFeedItemId,
			onStatsTargetUnavailable = OnStatsTargetUnavailable
		}) elseif IsStudioModule() and SharedFlagsModule.FFlagArgusStudioMockFeed then CreateMockFeedSourceFunction() else CreateMomentsFeedSourceModule(Current.getMomentsSessionId, { signalTracker = Current1 })
	end, List)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: FFlagMomentsSurfaceEngagementTelemetry (upval), FeedKind (copy), ImmersiveFeedKind (upval), CreateRecommendationTelemetryFunction (upval), Current (copy), FFlagEnableArgus (upval), Current1 (copy), MomentsFeedTypeModule (upval)
		return if FFlagMomentsSurfaceEngagementTelemetry and FeedKind == ImmersiveFeedKind.User then CreateRecommendationTelemetryFunction({
			feedType = "profile",
			getMomentsSessionId = Current.getMomentsSessionId
		}) elseif FeedKind == ImmersiveFeedKind.Trending and FFlagEnableArgus then CreateRecommendationTelemetryFunction({
			getMomentsSessionId = Current.getMomentsSessionId,
			signalTracker = Current1,
			feedType = MomentsFeedTypeModule.Trending
		}) else nil
	end, { FeedKind, Current, Current1 })
	local SessionSource = p1.sessionSource
	ReactModule.useEffect(function()
		-- upvalues: Current (copy), SessionSource (copy), SharedFlagsModule (upval), LogMomentsLayerExposureFunction (upval), FireAnalyticsEventFunction (upval), EventNames (upval), Analytics (upval)
		Current.setSessionSource(SessionSource)
		
		if SharedFlagsModule.FFlagMomentsCTAIxpEnabled then
			LogMomentsLayerExposureFunction(SharedFlagsModule.FStringMomentsCTAIxpLayer)
		end
		if SharedFlagsModule.FFlagMomentsCreatorAttributionIxpEnabled then
			LogMomentsLayerExposureFunction(SharedFlagsModule.FStringMomentsCreatorAttributionIxpLayer)
		end
		if SharedFlagsModule.FFlagMomentsFeedIxpEnabled then
			LogMomentsLayerExposureFunction(SharedFlagsModule.FStringMomentsFeedIxpLayer)
		end
		if SharedFlagsModule.FFlagMomentsReactionsIxpEnabled then
			LogMomentsLayerExposureFunction(SharedFlagsModule.FStringMomentsReactionsIxpLayer)
		end
		FireAnalyticsEventFunction(EventNames.TapMomentsTab, {
			moments_session_id = Current.getMomentsSessionId(false),
			source = SessionSource
		})
		Analytics.reportMomentsSessionStarted(SessionSource)
		local MomentsSessionHeartbeat = Analytics.createMomentsSessionHeartbeat()
		
		if MomentsSessionHeartbeat ~= nil then
			MomentsSessionHeartbeat.start(SessionSource)
		end
		return function()
			-- upvalues: MomentsSessionHeartbeat (copy), Current (upval), FireAnalyticsEventFunction (upval), EventNames (upval), SessionSource (upval), Analytics (upval)
			if MomentsSessionHeartbeat ~= nil then
				MomentsSessionHeartbeat.stop()
			end
			FireAnalyticsEventFunction(EventNames.MomentsSessionEnded, {
				moments_session_id = Current.getMomentsSessionId(false),
				source = SessionSource,
				duration_seconds = tostring((math.floor(os.clock() - Current.getSessionStartTime(false))))
			})
			Analytics.reportMomentsSessionEnded(SessionSource)
		end
	end, { SessionSource, Current })
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseSignalStateResult = UseSignalStateFunction(FeedPlaybackSuspension.getSuspended)
	local UseSignalStateResult1 = UseSignalStateFunction(GetMomentsPreferencesStoreModule(false).getIsTeleporting)
	
	if MomentsImmersiveResetTeleportOnLeave then
		UseResetTeleportingOnGameLeaveModule()
	end
	local UseSignalStateResult2 = UseSignalStateFunction(ReportModalCovering.getCovering)
	local UseSignalStateResult3 = if FFlagMomentsPersonalizedRecommendationsEntryPoint then UseSignalStateFunction(AccountSettingsCoveringModule.getCovering) else false
	local NoUseSignalStateResult3: boolean = UseNavigationFocusResult and (not UseSignalStateResult and (not UseSignalStateResult1 and (not UseSignalStateResult2 and (not IsCreating and not UseSignalStateResult3))))
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.flushView(p2)
		end
	end, {})
	local UseResult2 = if FFlagMomentsCreateAvatarPosts then ReactModule.useCallback(function()
		-- upvalues: LogCreateIntentModule (upval), FunnelEventNames (upval), FFlagMomentsNavigationEvent (upval), UseResult1 (copy), NavigationDestinationTypeModule (upval), p1 (copy)
		LogCreateIntentModule(FunnelEventNames.CreationIntentSource.TopBar)
		
		if FFlagMomentsNavigationEvent then
			UseResult1(NavigationDestinationTypeModule.Create)
		end
		if p1.openAvatarMomentsCreation ~= nil then
			p1.openAvatarMomentsCreation()
		end
	end, { UseResult1, p1.openAvatarMomentsCreation }) else nil
	local UseResult3 = if FFlagMomentsCreateAvatarPosts and p1.openAvatarMomentsCreation ~= nil then UseResult2 else nil
	local UseResult4 = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.refresh(p2)
		end
	end, {})
	local UseNavigationResult = if FFlagMomentsFlushDwellBeforeNavigation then UseNavigationFunction() else nil
	ReactModule.useEffect(function()
		-- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), UseNavigationResult (ref), RoactNavigationModule (upval), UseResult1 (copy)
		if FFlagMomentsFlushDwellBeforeNavigation and UseNavigationResult ~= nil and UseNavigationResult.addListener ~= nil then
			local AddListenerResult = UseNavigationResult.addListener(RoactNavigationModule.Events.WillBlur, function()
				-- upvalues: UseResult1 (upval)
				UseResult1()
			end)
			
			return function()
				-- upvalues: AddListenerResult (copy)
				AddListenerResult.remove()
			end
		else
			return nil
		end
	end, { UseNavigationResult, UseResult1 })
	local OnBackFunction = p1.onBack
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: FFlagMomentsFlushDwellBeforeNavigation (upval), UseResult1 (copy), FFlagMomentsNavigationEvent (upval), NavigationDestinationTypeModule (upval), OnBackFunction (copy)
		if FFlagMomentsFlushDwellBeforeNavigation then
			UseResult1(if FFlagMomentsNavigationEvent then NavigationDestinationTypeModule.Exit else nil)
		end
		OnBackFunction()
	end, { OnBackFunction, UseResult1 })
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), UseResult4 (copy), FFlagMomentsNavigationEvent (upval), NavigationDestinationTypeModule (upval)
		FireAnalyticsEventFunction(EventNames.FeedHomeButtonPressed)
		UseResult4(if FFlagMomentsNavigationEvent then NavigationDestinationTypeModule.Trending else nil)
	end, { UseResult4 })
	local OpenOwnMomentsFunction = p1.openOwnMoments
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), OpenOwnMomentsFunction (copy), FFlagMomentsFlushDwellBeforeNavigation (upval), UseResult1 (copy), FFlagMomentsNavigationEvent (upval), NavigationDestinationTypeModule (upval)
		FireAnalyticsEventFunction(EventNames.MyCreationButtonPressed)
		
		if OpenOwnMomentsFunction ~= nil then
			if FFlagMomentsFlushDwellBeforeNavigation then
				UseResult1(if FFlagMomentsNavigationEvent then NavigationDestinationTypeModule.MyMoments else nil)
			end
			OpenOwnMomentsFunction()
		end
	end, { OpenOwnMomentsFunction, UseResult1 })
	local IsFeedKindMatch: boolean = MomentsImmersiveNavigationMenu and FeedKind == ImmersiveFeedKind.Trending
	local Element = ReactModule.createElement(PushedFeedSafeAreaProvider, nil, (ReactModule.createElement(MomentsFeedSurfaceModule, {
		source = UseMemoResult,
		telemetry = UseMemoResult1,
		inactiveDestination = if FFlagMomentsNavigationEvent then if IsCreating then NavigationDestinationTypeModule.Create elseif UseSignalStateResult2 then NavigationDestinationTypeModule.Report else nil else nil,
		active = UseNavigationFocusResult and (not UseSignalStateResult2 and (not IsCreating and not UseSignalStateResult3)),
		playbackActive = NoUseSignalStateResult3,
		initialIndex = InitialIndex,
		header = ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), MomentsBackHeaderModule (upval), UseResult5 (copy), IsCreationEnabled1 (copy), UseResult (copy), FFlagMomentsCreateAvatarPosts (upval), UseResult3 (copy), IsFeedKindMatch (copy), UseResult6 (copy), UseResult7 (copy)
			return ReactModule.createElement(MomentsBackHeaderModule, {
				onBack = UseResult5,
				onCreatePressed = if IsCreationEnabled1 then UseResult else nil,
				onCreateAvatarMomentPressed = if FFlagMomentsCreateAvatarPosts then UseResult3 else nil,
				onNavigateToTrending = if IsFeedKindMatch then UseResult6 else nil,
				onNavigateToMyMoments = if IsFeedKindMatch then UseResult7 else nil
			})
		end, {
			UseResult5, IsCreationEnabled1, UseResult,
			if FFlagMomentsCreateAvatarPosts then UseResult3 else nil, IsFeedKindMatch,
			UseResult6, UseResult7
		}),
		controllerRef = UseRefResult
	})))
	
	return ReactModule.createElement(MomentsHostShellModule, {
		sessionStore = Current,
		openProfile = p1.openProfile,
		openOwnMoments = p1.openOwnMoments,
		openMomentsFeedReport = p1.openMomentsFeedReport,
		openAvatarLookTryOn = if FFlagMomentsAvatarLookTryOn then p1.openAvatarLookTryOn else nil,
		openMomentCommentReport = p1.openMomentCommentReport,
		openBlockUser = p1.openBlockUser
	}, if IsCreationEnabled1 then ReactModule.createElement(View, {
		backgroundStyle = if FFlagMomentsRenderAvatarPostsInFeed then { Transparency = 1 } else nil,
		tag = {
			["size-full"] = FFlagMomentsRenderAvatarPostsInFeed,
			["size-full bg-surface-0"] = not FFlagMomentsRenderAvatarPostsInFeed
		}
	}, {
		Feed = Element,
		CreationFlowOverlay = if IsCreating then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = ConstantsModule.DisplayOrder.Modals
		}, {
			Screen = ReactModule.createElement(CreationFlowScreen, { host = UseUploadHostModuleResult })
		}) else nil,
		FtuxOverlay = if ShowFtux then ReactModule.createElement(View, {
			tag = "size-full",
			ZIndex = ConstantsModule.DisplayOrder.Modals
		}, {
			Screen = ReactModule.createElement(FTUXEducationScreenModule, { onClose = UseCreationEntryModuleResult.onExitFtux })
		}) else nil
	}) else Element)
end)