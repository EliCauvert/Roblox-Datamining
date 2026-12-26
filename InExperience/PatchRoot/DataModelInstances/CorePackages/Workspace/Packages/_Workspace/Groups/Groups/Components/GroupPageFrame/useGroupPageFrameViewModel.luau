-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DataHydrationModule = require(Parent.DataHydration)
local DisplayModule = require(Parent.Display)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagDataHydrationStaleTime = require(Parent.SharedFlags).FFlagDataHydrationStaleTime
local FFlagGroupCommunitySessionTelemetry = require(Parent.SharedFlags).FFlagGroupCommunitySessionTelemetry
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagSduiGroupTelemetryHandlers = require(Parent.SharedFlags).FFlagSduiGroupTelemetryHandlers
local ConstantsModule = require(Groups.Common.constants)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)
local RefreshSduiPageModule = require(Groups.Common.refreshSduiPage)
local FetchSduiPageOnMountModule = require(Groups.Common.fetchSduiPageOnMount)
local GetHeaderEntryIdentifierModule = require(Groups.Common.getHeaderEntryIdentifier)
local _ = require(Groups.Common.Types)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local _ = require(script.Parent.GroupPageFrameView)
local UseCommunitySessionModule = if FFlagGroupCommunitySessionTelemetry then require(Groups.Hooks.useCommunitySession) else nil
local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: DisplayModule (copy)
	return DisplayModule.GetDisplayStore(p1).getDeviceSafePadding(p1).top
end)

return function(p1)
	-- upvalues: UseGroupsWrapperContextModule (copy), ReactModule (copy), GetGroupSduiPageConfigModule (copy), SduiSharedUtilitiesModule (copy), FFlagDataHydrationStaleTime (copy), FetchSduiPageOnMountModule (copy), ConstantsModule (copy), RefreshSduiPageModule (copy), PromiseModule (copy), SidebarChangeCountsModule (copy), SignalsModule (copy), DataHydrationModule (copy), FFlagGroupCommunitySessionTelemetry (copy), UseCommunitySessionModule (copy), FoundationModule (copy), SignalsReactModule (copy), Computed (copy), ResponsiveModule (copy), FFlagSduiGroupTelemetryHandlers (copy), FFlagEnableGroupHeader (copy), GetHeaderEntryIdentifierModule (copy), NavigationModule (copy), FocusNavigationUtilsModule (copy), DisplayModule (copy)
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGroupSduiPageConfigModule (upval), UseGroupsWrapperContextModuleResult (copy), p1 (copy)
		return GetGroupSduiPageConfigModule.getGroupSduiPageConfig("header", UseGroupsWrapperContextModuleResult.userId, p1.groupId)
	end, { UseGroupsWrapperContextModuleResult.userId, p1.groupId })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), SduiSharedUtilitiesModule (upval)
		if UseMemoResult then
			local LoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(UseMemoResult.surfaceKey)
			LoadTimer.start("mount")
			
			return LoadTimer
		else
			return nil
		end
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseMemoResult1 (copy), FFlagDataHydrationStaleTime (upval), FetchSduiPageOnMountModule (upval), ConstantsModule (upval), RefreshSduiPageModule (upval)
		if not UseMemoResult or not UseMemoResult1 then return end
		if FFlagDataHydrationStaleTime then
			FetchSduiPageOnMountModule(UseMemoResult, UseMemoResult1, ConstantsModule.HEADER_STALE_TIME_SEC)
		else
			RefreshSduiPageModule(UseMemoResult, false, UseMemoResult1)
		end
	end, { UseMemoResult, UseMemoResult1 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), PromiseModule (upval), RefreshSduiPageModule (upval)
		if UseMemoResult then
			return RefreshSduiPageModule(UseMemoResult, true)
		else
			return PromiseModule.resolve()
		end
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), SidebarChangeCountsModule (upval), UseResult (copy)
		if UseMemoResult then
			return SidebarChangeCountsModule.answerMembershipChanges(UseMemoResult.configKey, UseResult)
		else
			return nil
		end
	end, { UseMemoResult, UseResult })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseMemoResult (copy), PromiseModule (upval), SidebarChangeCountsModule (upval), UseResult (copy)
		if UseMemoResult then
			return SidebarChangeCountsModule.waitForMembershipRefresh(UseMemoResult.configKey, p2, UseResult)
		else
			return PromiseModule.resolve()
		end
	end, { UseMemoResult, UseResult })
	local GetReturnCountFunction = UseGroupsWrapperContextModuleResult.getReturnCount
	ReactModule.useEffect(function()
		-- upvalues: GetReturnCountFunction (copy), SignalsModule (upval), UseResult (copy)
		if GetReturnCountFunction then
			local ReturnCount = GetReturnCountFunction(false)
			
			return SignalsModule.createEffect(function(p2)
				-- upvalues: GetReturnCountFunction (upval), ReturnCount (ref), UseResult (upval)
				local ReturnCount1 = GetReturnCountFunction(p2)
				
				if ReturnCount1 ~= ReturnCount then
					ReturnCount = ReturnCount1
					UseResult()
				end
			end)
		else
			return nil
		end
	end, { GetReturnCountFunction, UseResult })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseMemoResult (copy), SduiSharedUtilitiesModule (upval), DataHydrationModule (upval), UseResult (copy)
		if UseMemoResult and SduiSharedUtilitiesModule.getSduiApiStore().getData(UseMemoResult.configKey).status(false) == DataHydrationModule.DataStatus.Failed then
			UseResult()
		end
	end, { UseMemoResult, UseResult })
	local UseCommunitySessionModuleResult = if FFlagGroupCommunitySessionTelemetry then UseCommunitySessionModule({
		groupId = if p1.locationTab == ConstantsModule.OVERVIEW_LOCATION_TAB then p1.groupId else nil,
		source = p1.enterFrom,
		locationTab = p1.locationTab
	}) else nil
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsIncludeNavigationHeaderBar = p1.includeNavigationHeaderBar == true
	local UseSignalStateResult = SignalsReactModule.useSignalState(Computed)
	local NewUseSignalStateResult = if IsIncludeNavigationHeaderBar then UseSignalStateResult + UseTokensResult.Size.Size_1400 else 0
	local UsePreferredInputResult = ResponsiveModule.usePreferredInput()
	local SessionId = nil
	
	if FFlagSduiGroupTelemetryHandlers then
		local UseMemoResult2 = ReactModule.useMemo(function()
			return game:GetService("HttpService"):GenerateGUID(false)
		end, { p1.groupId })
		SessionId = UseCommunitySessionModuleResult or UseMemoResult2
	end
	local UseRefResult = ReactModule.useRef(nil)
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: UseRefResult (copy), UseResult2 (copy), p1 (copy), SessionId (ref), UseResult (copy), UseResult1 (copy), NewUseSignalStateResult (copy)
		return {
			scrollingFrameRef = UseRefResult,
			retryFailedHeader = UseResult2,
			onCloseActivated = p1.onCloseActivated,
			enterFrom = p1.enterFrom,
			locationTab = p1.locationTab,
			sessionId = SessionId,
			refreshHeader = UseResult,
			waitForMembershipRefresh = UseResult1,
			topOverlayHeight = NewUseSignalStateResult
		}
	end, {
		NewUseSignalStateResult, p1.enterFrom, p1.locationTab, SessionId,
		p1.onCloseActivated, UseResult2, UseResult, UseResult1
	})
	local ConfigKey = if UseMemoResult then UseMemoResult.configKey else nil
	local UseMemoResult4 = if FFlagEnableGroupHeader then ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), ConfigKey (copy), GetHeaderEntryIdentifierModule (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: ConfigKey (upval), GetHeaderEntryIdentifierModule (upval)
			return if ConfigKey then GetHeaderEntryIdentifierModule(ConfigKey, p2) else nil
		end)
	end, { ConfigKey }) else nil
	local UseSignalStateResult1 = if UseMemoResult4 then SignalsReactModule.useSignalState(UseMemoResult4) else nil
	local UsePageEntrySnackbarResult = SduiSharedUtilitiesModule.usePageEntrySnackbar(ConfigKey or "")
	ReactModule.useEffect(function()
		-- upvalues: ConfigKey (copy), SduiSharedUtilitiesModule (upval)
		if ConfigKey then
			SduiSharedUtilitiesModule.getSduiPageEntrySnackbarStore().hide(ConfigKey)
		end
	end, { ConfigKey })
	local UseEarlyIsFocusedResult = NavigationModule.useEarlyIsFocused()
	
	return {
		frameContext = UseMemoResult3,
		view = {
			headerConfigKey = ConfigKey,
			headerIdentifier = UseSignalStateResult1,
			headerLoadTimer = UseMemoResult1,
			includeNavigationHeaderBar = IsIncludeNavigationHeaderBar,
			screenTopOffset = if IsIncludeNavigationHeaderBar and DisplayModule.shouldUseDeviceSafeInsets then UseSignalStateResult else 0,
			statusBarHeight = UseSignalStateResult,
			topOverlayHeight = NewUseSignalStateResult,
			showsBackButton = IsIncludeNavigationHeaderBar and UsePreferredInputResult ~= ResponsiveModule.Input.Directional,
			onCloseActivated = p1.onCloseActivated,
			scrollingFrameRef = UseRefResult,
			scrollingEnabled = FocusNavigationUtilsModule.useLastInputMode() == "Cursor",
			snackbar = if UseEarlyIsFocusedResult then UsePageEntrySnackbarResult.snackbarConfig else nil,
			onSnackbarDismissed = UsePageEntrySnackbarResult.onDismiss,
			children = p1.children
		}
	}
end