local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ExperienceService = game:GetService("ExperienceService")
local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseSponsoredAdViewabilityDetectorFunction = require(Parent.SponsoredAdViewability).useSponsoredAdViewabilityDetector
local UseImpressionsSeenStoreFunction = require(Parent.Impressions).useImpressionsSeenStore
local _ = require(Parent.Navigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local ResponsiveModule = require(Parent.Responsive)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiPageWrapperEntryPoint = SduiSharedUtilitiesModule.SduiPageWrapperEntryPoint
local UsePageScopeRefFunction = SduiSharedUtilitiesModule.usePageScopeRef
local UseEntrySurfacingFunction = SduiSharedUtilitiesModule.useEntrySurfacing
local VideoUtilsModule = require(Parent.VideoUtils)
local RefreshHomePageModule = require(Home.refreshHomePage)
local FetchHomePageModule = require(Home.fetchHomePage)
local UseHomeCollectionLayoutSyncModule = require(Home.useHomeCollectionLayoutSync)
local UseHomeStartupSnapshotModule = require(Home.useHomeStartupSnapshot)
local HomeConstantsModule = require(Home.HomeConstants)
local HomePageSessionModule = require(Home.HomePageSession)
local FFlagLuaAppAddHomeExtraTopPadding = require(Parent.SharedFlags).FFlagLuaAppAddHomeExtraTopPadding
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local FFlagAppPageShellScrollTelemetry = require(Parent.SharedFlags).FFlagAppPageShellScrollTelemetry
local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagLuaAppSduiHomeSponsoredAdViewabilityModule = require(Home.Flags.FFlagLuaAppSduiHomeSponsoredAdViewability)
local FFlagSduiHomeStartupSnapshot = require(Parent.SharedFlags).FFlagSduiHomeStartupSnapshot
local FFlagLuaAppHomeImpressionsKeepSeenInPage = require(Parent.SharedFlags).FFlagLuaAppHomeImpressionsKeepSeenInPage
local FFlagLuaAppPersistentImpressionsSeen = require(Parent.SharedFlags).FFlagLuaAppPersistentImpressionsSeen

local function _(p1, p2)
	return p1[p2] or p1.navigation and p1.navigation.getParam(p2)
end

local function getCommittedHomeSessionId(p1)
	-- upvalues: HomePageSessionModule (copy)
	local v1 = HomePageSessionModule:GetCommittedSignal()(p1)
	
	return if v1 then v1.sessionId else nil
end

return ReactModule.memo(function(p1)
	-- upvalues: HomeConstantsModule (copy), FFlagLuaAppAddHomeExtraTopPadding (copy), UseEntrySurfacingFunction (copy), FFlagSduiDismissPromptPageScope (copy), UsePageScopeRefFunction (copy), FFlagLuaAppHomeImpressionsKeepSeenInPage (copy), UseImpressionsSeenStoreFunction (copy), AppPage (copy), FFlagLuaAppPersistentImpressionsSeen (copy), ReactModule (copy), SduiSharedUtilitiesModule (copy), FFlagHomePageRefetchOnDataHydrationAccountReset (copy), FetchHomePageModule (copy), Home (copy), UseHomeCollectionLayoutSyncModule (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), ResponsiveModule (copy), VideoUtilsModule (copy), FFlagLuaAppSduiHomeSponsoredAdViewabilityModule (copy), SignalsReactModule (copy), getCommittedHomeSessionId (copy), UseSponsoredAdViewabilityDetectorFunction (copy), AppLifecycleObserverService (copy), FFlagSduiHomeStartupSnapshot (copy), UseHomeStartupSnapshotModule (copy), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (copy), ExperienceService (copy), SduiPageWrapperEntryPoint (copy), RefreshHomePageModule (copy), FFlagAppPageShellScrollTelemetry (copy)
	local ConfigKey = HomeConstantsModule.ConfigKey
	local v1 = nil
	
	if FFlagLuaAppAddHomeExtraTopPadding then
		local FullPage = UseEntrySurfacingFunction(ConfigKey, HomeConstantsModule.ContentIdentifier, "fullPage")
		v1 = (p1.feedTopMargin or 0) + (FullPage and FullPage.contentTopPadding or 0)
	end
	if FFlagSduiDismissPromptPageScope then
		UsePageScopeRefFunction(ConfigKey)
	end
	if FFlagLuaAppHomeImpressionsKeepSeenInPage then
		UseImpressionsSeenStoreFunction(AppPage.Home, FFlagLuaAppPersistentImpressionsSeen)
	end
	local PageTimer = p1.pageTimer or p1.navigation and p1.navigation.getParam("pageTimer")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PageTimer (copy), SduiSharedUtilitiesModule (upval), AppPage (upval)
		return PageTimer or SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(AppPage.Home)
	end, { ConfigKey, PageTimer })
	local UseDataHydrationAccountGenerationResult = if FFlagHomePageRefetchOnDataHydrationAccountReset then SduiSharedUtilitiesModule.useDataHydrationAccountGeneration() else nil
	ReactModule.useEffect(function()
		-- upvalues: FetchHomePageModule (upval), UseMemoResult (copy)
		FetchHomePageModule(UseMemoResult)
	end, {
		ConfigKey,
		UseMemoResult,
		if FFlagHomePageRefetchOnDataHydrationAccountReset then UseDataHydrationAccountGenerationResult else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: Home (upval)
		return require(Home.getHomePageAutoRefreshStore)(false).start()
	end, {})
	UseHomeCollectionLayoutSyncModule()
	local UseFeedVideoPlaybackContextResult = nil
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		local UsePreferredInputResult = ResponsiveModule.usePreferredInput()
		UseFeedVideoPlaybackContextResult = VideoUtilsModule.useFeedVideoPlaybackContext(nil, nil, (VideoUtilsModule.getPlaybackDetectionMethod(UsePreferredInputResult, UsePreferredInputResult == ResponsiveModule.Input.Pointer)))
	else
		local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Touch
		UseFeedVideoPlaybackContextResult = ReactModule.useMemo(function()
			-- upvalues: VideoUtilsModule (upval), IsUsePreferredInputResultMatch (copy)
			return VideoUtilsModule.FeedVideoPlaybackContext.new(IsUsePreferredInputResultMatch)
		end, { IsUsePreferredInputResultMatch })
	end
	local Callback = nil
	
	if FFlagLuaAppSduiHomeSponsoredAdViewabilityModule then
		local UseStateResult
		UseStateResult, Callback = ReactModule.useState(nil)
		UseSponsoredAdViewabilityDetectorFunction(UseStateResult, SignalsReactModule.useSignalState(getCommittedHomeSessionId), AppLifecycleObserverService)
	end
	local UseResult = nil
	
	if FFlagSduiHomeStartupSnapshot then
		local UseStateResult1, UseStateResult2 = ReactModule.useState(nil)
		UseHomeStartupSnapshotModule(UseStateResult1, p1.navigation)
		UseResult = ReactModule.useCallback(function(p2)
			-- upvalues: UseStateResult2 (copy), Callback (ref)
			UseStateResult2(p2)
			
			if Callback then
				Callback(p2)
			end
		end, { Callback })
	end
	if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
		local IsUsePreferredInputResultMatch1 = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Touch
		local ViewportVideoAutoplayController = if UseFeedVideoPlaybackContextResult then UseFeedVideoPlaybackContextResult.viewportVideoAutoplayController else nil
		ReactModule.useEffect(function()
			-- upvalues: ViewportVideoAutoplayController (copy), IsUsePreferredInputResultMatch1 (copy), AppLifecycleObserverService (upval), VideoUtilsModule (upval), ExperienceService (upval)
			if not ViewportVideoAutoplayController then
				return nil
			end
			ViewportVideoAutoplayController:setSuppressDetectorsDuringScroll(IsUsePreferredInputResultMatch1)
			
			if IsUsePreferredInputResultMatch1 then
				local OnHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
					-- upvalues: ViewportVideoAutoplayController (upval), VideoUtilsModule (upval)
					ViewportVideoAutoplayController:reset(VideoUtilsModule.AnalyticsEnums.VideoEndReason.AppBackgrounded)
				end)
				local RegisterForExperienceJoinResult = ExperienceService:RegisterForExperienceJoin(function()
					-- upvalues: ViewportVideoAutoplayController (upval), VideoUtilsModule (upval)
					ViewportVideoAutoplayController:reset(VideoUtilsModule.AnalyticsEnums.VideoEndReason.ExperienceLaunched)
				end)
				
				return function()
					-- upvalues: OnHideConnection (copy), RegisterForExperienceJoinResult (copy)
					OnHideConnection:Disconnect()
					RegisterForExperienceJoinResult:Disconnect()
				end
			else
				return nil
			end
		end, {
			ViewportVideoAutoplayController,
			IsUsePreferredInputResultMatch1
		})
	end
	return ReactModule.createElement(SduiPageWrapperEntryPoint, {
		handleBackButton = false,
		ref = if FFlagSduiHomeStartupSnapshot then UseResult elseif FFlagLuaAppSduiHomeSponsoredAdViewabilityModule then Callback else nil,
		appPage = AppPage.Home,
		configKey = ConfigKey,
		contentIdentifier = HomeConstantsModule.ContentIdentifier,
		pageTimer = UseMemoResult,
		refresh = RefreshHomePageModule,
		scrollPerformanceIntervalName = if FFlagAppPageShellScrollTelemetry then "LuaApp_Home_Scroll" else nil,
		pageTopPadding = p1.pageTopPadding,
		feedTopMargin = if FFlagLuaAppAddHomeExtraTopPadding then v1 else p1.feedTopMargin,
		stickyTopPadding = p1.feedTopMargin,
		scrollAway = p1.scrollAway,
		videoPlaybackContext = UseFeedVideoPlaybackContextResult,
		defaultFocusRef = p1.defaultFocusRef,
		backgroundStyle = p1.backgroundStyle,
		stickyBackgroundStyle = p1.stickyBackgroundStyle
	})
end)