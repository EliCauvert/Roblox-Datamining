-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local ConstantsModule = require(Groups.Common.constants)
local FFlagGroupSduiPublishContainerWidth = require(Parent.SharedFlags).FFlagGroupSduiPublishContainerWidth
local FFlagSduiGroupTelemetryHandlers = require(Parent.SharedFlags).FFlagSduiGroupTelemetryHandlers
local GroupPageContentLoadingModule = if FFlagEnableGroupHeader then require(Groups.Components.GroupPageFrame.GroupPageContentLoading) else nil
local GroupPageFrameContextModule = if FFlagEnableGroupHeader then require(Groups.Contexts.GroupPageFrameContext) else nil
local GroupPageFrameSelectionScrollModule = if FFlagEnableGroupHeader then require(Groups.Components.GroupPageFrame.GroupPageFrameSelectionScroll) else nil
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local GetCommunityEnterFromModule = require(Groups.Analytics.getCommunityEnterFrom)
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)
local FetchGroupSduiPageModule = require(Groups.Common.fetchGroupSduiPage)
local RegisterOverviewPaneActionsModule = require(Groups.Common.registerOverviewPaneActions)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)
local FFlagEnableGroupSidebarSdui1 = FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui
local RefreshSduiPageModule = if FFlagEnableGroupSidebarSdui1 then require(Groups.Common.refreshSduiPage) else nil
local FetchSduiPageOnMountModule = if FFlagEnableGroupSidebarSdui1 then require(Groups.Common.fetchSduiPageOnMount) else nil
local DataStatus = require(Parent.DataHydration).DataHydrationTypes.DataStatus
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UseOnChangeModule = require(Groups.Hooks.useOnChange)
local Signal = if FFlagEnableGroupSidebarSdui1 then SignalsModule.createSignal(0) else nil
local View = FoundationModule.View
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local SduiPageNavigationHeader = SduiSharedUtilitiesModule.SduiPageNavigationHeader
local SduiPageAnalytics = SduiSharedUtilitiesModule.SduiPageAnalytics
local SduiSurfaceLoadTimeTracker = SduiSharedUtilitiesModule.SduiSurfaceLoadTimeTracker
local UiStatus = SduiSharedUtilitiesModule.UiStatus
local UseComponentConfigFunction = SduiSharedUtilitiesModule.useComponentConfig
local UsePageScopeRefFunction = SduiSharedUtilitiesModule.usePageScopeRef
local UsePublishContainerWidthFunction = SduiSharedUtilitiesModule.usePublishContainerWidth
local UseUiStatusFunction = SduiSharedUtilitiesModule.useUiStatus

local function createPageTimer(p1, Page)
	-- upvalues: SduiSurfaceLoadTimeTracker (copy), SduiPageAnalytics (copy)
	local LoadTimerWithSurfaceLoadTime = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(p1.configKey, {
		eventName = "GroupOverviewPane_SurfaceLoadTime",
		metadata = { page = Page }
	}, function(Tbl)
		-- upvalues: p1 (copy), SduiPageAnalytics (upval)
		local Copy = table.clone(Tbl)
		Copy.pageKey = p1.surfaceKey
		SduiPageAnalytics.sendLoadTimerEvent(Copy)
	end)
	LoadTimerWithSurfaceLoadTime.start(Page)
	
	return LoadTimerWithSurfaceLoadTime
end

local function useGroupTelemetryAnalyticsData(Source, p1)
	-- upvalues: FFlagEnableGroupHeader (copy), ReactModule (copy), GroupPageFrameContextModule (copy), ConstantsModule (copy), GetCommunityEnterFromModule (copy)
	local UseContextResult = if FFlagEnableGroupHeader then ReactModule.useContext(GroupPageFrameContextModule) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		return game:GetService("HttpService"):GenerateGUID(false)
	end, { p1 })
	local SessionId = if UseContextResult and UseContextResult.sessionId then UseContextResult.sessionId else UseMemoResult
	local LocationTab = if UseContextResult then UseContextResult.locationTab else ConstantsModule.OVERVIEW_LOCATION_TAB
	local CommunityEnterFromModule = GetCommunityEnterFromModule(if UseContextResult then UseContextResult.enterFrom else Source)
	
	return ReactModule.useMemo(function()
		-- upvalues: Source (copy), p1 (copy), SessionId (copy), LocationTab (copy), CommunityEnterFromModule (copy)
		return {
			channel = "communityOverview",
			groupEventContext = "groupHomepage",
			source = Source,
			groupId = tonumber(p1.groupId),
			sessionId = SessionId,
			locationTab = LocationTab,
			pageRoute = `/{LocationTab}`,
			enterFrom = CommunityEnterFromModule
		}
	end, {
		Source,
		p1,
		SessionId,
		LocationTab,
		CommunityEnterFromModule
	})
end

local function useFinishPageTimerWhenEmpty(ConfigKey, PageTimer)
	-- upvalues: UseUiStatusFunction (copy), UseComponentConfigFunction (copy), UiStatus (copy), ReactModule (copy)
	local UseUiStatusResult = UseUiStatusFunction(ConfigKey)
	local HasUseComponentConfigResult = UseComponentConfigFunction(ConfigKey, nil) ~= nil
	local NoHasUseComponentConfigResult: boolean = UseUiStatusResult == UiStatus.Resolved and not HasUseComponentConfigResult
	ReactModule.useEffect(function()
		-- upvalues: NoHasUseComponentConfigResult (copy), PageTimer (copy)
		if NoHasUseComponentConfigResult then
			PageTimer.logComponentReady()
		end
	end, { PageTimer, NoHasUseComponentConfigResult })
end

local function ContainerWidthFrame(p1)
	-- upvalues: UsePublishContainerWidthFunction (copy), ReactModule (copy), FFlagEnableGroupHeader (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = if FFlagEnableGroupHeader and p1.isAutoHeight then UDim2.fromScale(1, 0) else UDim2.fromScale(1, 1),
		AutomaticSize = if FFlagEnableGroupHeader and p1.isAutoHeight then Enum.AutomaticSize.Y else nil,
		ref = UsePublishContainerWidthFunction(p1.configKey)
	}, p1.children)
end

local function GroupOverviewPaneContent(p1)
	-- upvalues: NavigationModule (copy), UsePageScopeRefFunction (copy), ReactModule (copy), createPageTimer (copy), FFlagEnableGroupSidebarSdui1 (copy), UseGroupsWrapperContextModule (copy), Signal (copy), RegisterOverviewPaneActionsModule (copy), FetchSduiPageOnMountModule (copy), ConstantsModule (copy), FetchGroupSduiPageModule (copy), SidebarChangeCountsModule (copy), FFlagEnableGroupHeader (copy), SduiSharedUtilitiesModule (copy), SignalsModule (copy), DataStatus (copy), RefreshSduiPageModule (copy), SignalsReactModule (copy), UseOnChangeModule (copy), useFinishPageTimerWhenEmpty (copy), FFlagSduiGroupTelemetryHandlers (copy), useGroupTelemetryAnalyticsData (copy), GroupPageFrameContextModule (copy), GroupPageFrameSelectionScrollModule (copy), SduiPageEntryPoint (copy), AppPage (copy), GroupPageContentLoadingModule (copy), View (copy), FFlagGroupSduiPublishContainerWidth (copy), ContainerWidthFrame (copy)
	local Config = p1.config
	local UseRouteNameResult = NavigationModule.useRouteName()
	UsePageScopeRefFunction(Config.configKey)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: createPageTimer (upval), Config (copy)
		return (createPageTimer(Config, "mount"))
	end, { Config })
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1 = UseStateResult or UseMemoResult
	local GetWebViewReturnCount = if FFlagEnableGroupSidebarSdui1 then UseGroupsWrapperContextModule().getWebViewReturnCount or Signal else nil
	ReactModule.useEffect(function()
		-- upvalues: RegisterOverviewPaneActionsModule (upval), FFlagEnableGroupSidebarSdui1 (upval), FetchSduiPageOnMountModule (upval), Config (copy), UseMemoResult (copy), ConstantsModule (upval), GetWebViewReturnCount (copy), FetchGroupSduiPageModule (upval)
		RegisterOverviewPaneActionsModule()
		
		if FFlagEnableGroupSidebarSdui1 then
			FetchSduiPageOnMountModule(Config, UseMemoResult, ConstantsModule.OVERVIEW_STALE_TIME_SEC, GetWebViewReturnCount)
		else
			FetchGroupSduiPageModule(Config, UseMemoResult, nil, ConstantsModule.OVERVIEW_STALE_TIME_SEC)
		end
	end, {
		Config,
		UseMemoResult,
		if FFlagEnableGroupSidebarSdui1 then GetWebViewReturnCount else nil
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: createPageTimer (upval), Config (copy), UseStateResult2 (copy), FFlagEnableGroupSidebarSdui1 (upval), SidebarChangeCountsModule (upval), GetWebViewReturnCount (copy), FetchGroupSduiPageModule (upval)
		local Refresh = createPageTimer(Config, "refresh")
		UseStateResult2(Refresh)
		
		if FFlagEnableGroupSidebarSdui1 then
			SidebarChangeCountsModule.fetchCounted(Config, Refresh, true, nil, GetWebViewReturnCount)
		else
			FetchGroupSduiPageModule(Config, Refresh, true)
		end
	end, {
		Config,
		if FFlagEnableGroupSidebarSdui1 then GetWebViewReturnCount else nil
	})
	local Enabled = false
	
	if FFlagEnableGroupHeader then
		local UseStateResult2_1
		Enabled, UseStateResult2_1 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: SduiSharedUtilitiesModule (upval), Config (copy), SignalsModule (upval), DataStatus (upval), UseStateResult2_1 (copy)
			local Data = SduiSharedUtilitiesModule.getSduiApiStore().getData(Config.configKey)
			local IsNotTable = false
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: Data (copy), DataStatus (upval), IsNotTable (ref), UseStateResult2_1 (upval)
				local StatusResult = Data.status(p2)
				
				if StatusResult == DataStatus.Ready then
					local DataResult = Data.data(p2)
					IsNotTable = type(DataResult) ~= "table" or next(DataResult) == nil
				end
				UseStateResult2_1(StatusResult == DataStatus.Failed and IsNotTable)
			end)
		end, { Config })
	end
	if FFlagEnableGroupSidebarSdui1 then
		local UseResult1 = ReactModule.useCallback(function()
			-- upvalues: RefreshSduiPageModule (upval), Config (copy), GetWebViewReturnCount (copy)
			return RefreshSduiPageModule(Config, false, nil, nil, GetWebViewReturnCount)
		end, { Config, GetWebViewReturnCount })
		ReactModule.useEffect(function()
			-- upvalues: SidebarChangeCountsModule (upval), Config (copy), UseResult1 (copy)
			return SidebarChangeCountsModule.answerMembershipChanges(Config.configKey, UseResult1)
		end, { Config, UseResult1 })
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: RefreshSduiPageModule (upval), Config (copy), GetWebViewReturnCount (copy)
			RefreshSduiPageModule(Config, true, nil, nil, GetWebViewReturnCount)
		end, { Config, GetWebViewReturnCount })
		UseOnChangeModule(SignalsReactModule.useSignalState(GetWebViewReturnCount), UseResult2)
	end
	useFinishPageTimerWhenEmpty(Config.configKey, UseStateResult1)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return { channel = "communityOverview", source = p1.source }
	end, { p1.source })
	local UseGroupTelemetryAnalyticsDataResult = if FFlagSduiGroupTelemetryHandlers then useGroupTelemetryAnalyticsData(p1.source, Config) else nil
	
	if FFlagEnableGroupHeader then
		local UseContextResult = ReactModule.useContext(GroupPageFrameContextModule)
		assert(UseContextResult, "The Overview pane requires its community's page frame")
		local Element = ReactModule.createElement(GroupPageFrameSelectionScrollModule, {
			configKey = Config.configKey,
			scrollingFrameRef = UseContextResult.scrollingFrameRef
		})
		local Element1 = ReactModule.createElement(SduiPageEntryPoint, {
			includeNavigationHeaderBar = false,
			disableRootPadding = true,
			clipsDescendantsOverride = false,
			appPage = AppPage.Groups,
			routeName = UseRouteNameResult,
			configKey = Config.configKey,
			pageTimer = UseStateResult1,
			onCloseActivated = UseContextResult.onCloseActivated,
			refresh = function()
				-- upvalues: UseResult (copy), UseContextResult (copy)
				UseResult()
				UseContextResult.retryFailedHeader()
			end,
			contentTag = ConstantsModule.OVERVIEW_UNDER_HEADER_CONTENT_TAG,
			scrollingFrameRef = UseContextResult.scrollingFrameRef,
			additionalAnalyticsData = UseGroupTelemetryAnalyticsDataResult or UseMemoResult1,
			loadingSlot = ReactModule.createElement(GroupPageContentLoadingModule),
			errorSlot = if Enabled then ReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				testId = "GroupOverviewPane.EmptyPage"
			}) else nil
		})
		
		if FFlagGroupSduiPublishContainerWidth then
			return ReactModule.createElement(ContainerWidthFrame, { isAutoHeight = true, configKey = Config.configKey }, { Page = Element1, SelectionScroll = Element })
		else
			return ReactModule.createElement(ReactModule.Fragment, nil, { Page = Element1, SelectionScroll = Element })
		end
	else
		local Element2 = ReactModule.createElement(SduiPageEntryPoint, {
			disableRootPadding = true,
			appPage = AppPage.Groups,
			routeName = UseRouteNameResult,
			configKey = Config.configKey,
			pageTimer = UseStateResult1,
			includeNavigationHeaderBar = p1.includeNavigationHeaderBar,
			onCloseActivated = p1.onCloseActivated,
			refresh = UseResult,
			additionalAnalyticsData = UseGroupTelemetryAnalyticsDataResult or UseMemoResult1
		})
		
		if FFlagGroupSduiPublishContainerWidth then
			return ReactModule.createElement(ContainerWidthFrame, { configKey = Config.configKey }, { Page = Element2 })
		else
			return Element2
		end
	end
end

local function GroupOverviewPaneEmpty(p1)
	-- upvalues: ReactModule (copy), View (copy), SduiPageNavigationHeader (copy), CompositionTags (copy)
	return ReactModule.createElement(View, {
		testId = "GroupOverviewPane.Empty",
		tag = "col size-full"
	}, {
		Header = if p1.onBackActivated then ReactModule.createElement(SduiPageNavigationHeader, {
			layoutOrder = 1,
			navButtonType = "back",
			contentTag = CompositionTags.ContentRegion.Header,
			closeCallback = p1.onBackActivated
		}) else nil
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: UseGroupsWrapperContextModule (copy), ReactModule (copy), GetGroupSduiPageConfigModule (copy), View (copy), FFlagEnableGroupHeader (copy), GroupOverviewPaneContent (copy), GroupOverviewPaneEmpty (copy)
	local Navigation = p1.navigation
	local GroupIdParam = if p1.groupId == nil then if Navigation then Navigation.getParam("groupId", nil) else nil else p1.groupId
	local SourceParam = if p1.source == nil then if Navigation then Navigation.getParam("source", nil) else nil else p1.source
	local GoBack = if Navigation then Navigation.goBack else nil
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGroupSduiPageConfigModule (upval), UseGroupsWrapperContextModuleResult (copy), GroupIdParam (copy)
		return GetGroupSduiPageConfigModule.getGroupSduiPageConfig("overview", UseGroupsWrapperContextModuleResult.userId, GroupIdParam)
	end, { UseGroupsWrapperContextModuleResult.userId, GroupIdParam })
	
	return ReactModule.createElement(View, {
		testId = "GroupOverviewPane",
		tag = if FFlagEnableGroupHeader then "size-full-0 auto-y" else "size-full clip bg-surface-0"
	}, {
		Content = if UseMemoResult then ReactModule.createElement(GroupOverviewPaneContent, {
			key = UseMemoResult.configKey,
			config = UseMemoResult,
			includeNavigationHeaderBar = Navigation ~= nil,
			onCloseActivated = GoBack,
			source = SourceParam
		}) else ReactModule.createElement(GroupOverviewPaneEmpty, { onBackActivated = GoBack })
	})
end)