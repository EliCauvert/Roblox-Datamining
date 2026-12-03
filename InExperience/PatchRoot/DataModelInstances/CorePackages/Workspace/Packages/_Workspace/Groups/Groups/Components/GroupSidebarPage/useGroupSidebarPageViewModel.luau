local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local NavigationModule = require(Parent.Navigation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local DisplayModule = require(Parent.Display)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagDataHydrationStaleTime = require(Parent.SharedFlags).FFlagDataHydrationStaleTime
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local ConstantsModule = require(Groups.Common.constants)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local UseIsCompactTouchModule = require(Groups.Hooks.useIsCompactTouch)
local UseOnChangeModule = require(Groups.Hooks.useOnChange)
local UseGroupSidebarAnalyticsModule = require(Groups.Hooks.useGroupSidebarAnalytics)
local UseGroupSidebarPageAnalyticsModule = require(script.Parent.useGroupSidebarPageAnalytics)
local GroupSidebarContextModule = require(Groups.Contexts.GroupSidebarContext)
local GroupSidebarActionsModule = require(Groups.Navigation.groupSidebarActions)
local GroupDestinationsModule = require(Groups.Navigation.groupDestinations)
local GetGroupTabUrlModule = require(Groups.Common.getGroupTabUrl)
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)
local GetGroupSduiPageConfigFunction = GetGroupSduiPageConfigModule.getGroupSduiPageConfig
local RegisterOverviewPaneActionsModule = require(Groups.Common.registerOverviewPaneActions)
local GetSidebarEntryIdentifierModule = require(Groups.Common.getSidebarEntryIdentifier)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(Groups.Common.TextKeys)
local GetGroupPostsUrlModule = require(Groups.Common.getGroupPostsUrl)
local GroupsRoutesModule = require(Groups.Navigation.GroupsRoutes)
local GetSidebarWidthModule = require(script.Parent.getSidebarWidth)
local _ = require(Groups.Stores.createGroupSidebarState)

local function _(p1, p2)
	-- upvalues: SduiSharedUtilitiesModule (copy)
	local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
	local OverviewPaneInputData = SduiApiStore.getInputData(p1, "overviewPane", p2)
	
	return if SduiApiStore.getRootConfig(p1, p2, `{p1}_overviewPane`) and OverviewPaneInputData then OverviewPaneInputData.group_id else nil
end

local function requestFor(Tbl, UseContextResult, UseMemoResult, SelectedGroupIdResult)
	-- upvalues: GetGroupSduiPageConfigModule (copy), SduiSharedUtilitiesModule (copy), GetSidebarEntryIdentifierModule (copy)
	local SelectedGroupIdResult1 = if GetGroupSduiPageConfigModule.isValidGroupId(SelectedGroupIdResult) then SelectedGroupIdResult else nil
	local GroupId = if Tbl.groupId and UseContextResult.isVisiting(Tbl.groupId, false) then Tbl.groupId else SelectedGroupIdResult1
	local InputData = SduiSharedUtilitiesModule.getSduiApiStore().getInputData(Tbl.configKey, GetSidebarEntryIdentifierModule(Tbl.configKey, false), false)
	local Current = nil
	
	if InputData and GroupId then
		local InitiallyExpandedGroupId = InputData.initially_expanded_group_id
		
		if InitiallyExpandedGroupId and InitiallyExpandedGroupId ~= GroupId and not UseContextResult.hasEntryExpansion and UseContextResult.expanded(false)[`group:{InitiallyExpandedGroupId}`] == nil then
			UseContextResult.setExpanded(`group:{InitiallyExpandedGroupId}`, true)
		end
	end
	repeat
		if InputData and SelectedGroupIdResult1 then
			local ConfigKey = Tbl.configKey
			local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
			local OverviewPaneInputData = SduiApiStore.getInputData(ConfigKey, "overviewPane", false)
			
			if (if SduiApiStore.getRootConfig(ConfigKey, false, `{ConfigKey}_overviewPane`) and OverviewPaneInputData then OverviewPaneInputData.group_id else nil) ~= SelectedGroupIdResult1 or UseMemoResult.current == SelectedGroupIdResult1 then
				Current = SelectedGroupIdResult1
				break
			end
		end
		Current = nil
	until true
	UseMemoResult.current = Current
	
	if GroupId == nil or GroupId == Tbl.groupId then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.groupId = GroupId
		
		return Copy
	end
end

local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: GetSidebarWidthModule (copy), DisplayModule (copy)
	return GetSidebarWidthModule(DisplayModule.GetDisplayStore(p1).getViewportSize(p1).X)
end)
local Signal = SignalsModule.createSignal(0)
local _ = require(script.Parent.GroupSidebarPageView)

return function()
	-- upvalues: UseGroupsWrapperContextModule (copy), NavigationModule (copy), ReactModule (copy), GroupSidebarContextModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UseGroupSidebarAnalyticsModule (copy), UseIsCompactTouchModule (copy), SignalsReactModule (copy), Computed (copy), FFlagEnableGroupOverviewPane (copy), GetGroupSduiPageConfigFunction (copy), SduiSharedUtilitiesModule (copy), SignalsModule (copy), GetSidebarEntryIdentifierModule (copy), requestFor (copy), SidebarChangeCountsModule (copy), RegisterOverviewPaneActionsModule (copy), FFlagDataHydrationStaleTime (copy), ConstantsModule (copy), UseGroupSidebarPageAnalyticsModule (copy), FFlagEnableGroupHeader (copy), GetGroupPostsUrlModule (copy), GroupDestinationsModule (copy), FFlagEnableGroupSidebarSdui (copy), GetGroupTabUrlModule (copy), GroupsRoutesModule (copy), ReactUtilsModule (copy), GroupSidebarActionsModule (copy), Signal (copy), UseOnChangeModule (copy), GetGroupSduiPageConfigModule (copy)
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	local UseNavigationResult = NavigationModule.useNavigation()
	local UseRouteNameResult = NavigationModule.useRouteName()
	local UseContextResult = ReactModule.useContext(GroupSidebarContextModule)
	assert(UseContextResult, "Community sidebar requires its page provider")
	local UseLocalizationResult = UseLocalizationFunction({
		title = TextKeysModule.HeadingGroups,
		create = TextKeysModule.ActionCreateGroup
	})
	local UseGroupSidebarAnalyticsModuleResult = UseGroupSidebarAnalyticsModule()
	local UseIsCompactTouchModuleResult = UseIsCompactTouchModule()
	local UseSignalStateResult = SignalsReactModule.useSignalState(Computed)
	local NoUseIsCompactTouchModuleResult: boolean = FFlagEnableGroupOverviewPane and not UseIsCompactTouchModuleResult
	local Expanded: string = if NoUseIsCompactTouchModuleResult then "expanded" else "compactTouch"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGroupSduiPageConfigFunction (upval), UseGroupsWrapperContextModuleResult (copy), Expanded (copy)
		return GetGroupSduiPageConfigFunction("sidebar", UseGroupsWrapperContextModuleResult.userId, UseGroupsWrapperContextModuleResult.groupId, Expanded) or GetGroupSduiPageConfigFunction("sidebar", UseGroupsWrapperContextModuleResult.userId, nil, Expanded)
	end, {
		UseGroupsWrapperContextModuleResult.userId,
		UseGroupsWrapperContextModuleResult.groupId,
		Expanded
	})
	assert(UseMemoResult, "Invalid initial community selection")
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SduiSharedUtilitiesModule (upval), UseMemoResult (copy)
		local LoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(UseMemoResult.surfaceKey)
		LoadTimer.start("mount")
		
		return LoadTimer
	end, { UseMemoResult })
	SduiSharedUtilitiesModule.usePageScopeRef(UseMemoResult.configKey)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseContextResult.selectedGroupId)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), SduiSharedUtilitiesModule (upval), UseMemoResult (copy), GetSidebarEntryIdentifierModule (upval)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: SduiSharedUtilitiesModule (upval), UseMemoResult (upval), GetSidebarEntryIdentifierModule (upval)
			local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
			SduiApiStore.getData(UseMemoResult.configKey).data(p1)
			
			return SduiApiStore.getInputData(UseMemoResult.configKey, GetSidebarEntryIdentifierModule(UseMemoResult.configKey, p1), p1)
		end)
	end, { UseMemoResult })))
	local SelectedGroupId = UseSignalStateResult2 and UseSignalStateResult2.selected_group_id
	local UseSignalStateResult3 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), SduiSharedUtilitiesModule (upval)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: UseMemoResult (upval), SduiSharedUtilitiesModule (upval)
			local ConfigKey = UseMemoResult.configKey
			local SduiApiStore = SduiSharedUtilitiesModule.getSduiApiStore()
			local OverviewPaneInputData = SduiApiStore.getInputData(ConfigKey, "overviewPane", p1)
			
			return if SduiApiStore.getRootConfig(ConfigKey, p1, `{ConfigKey}_overviewPane`) and OverviewPaneInputData then OverviewPaneInputData.group_id else nil
		end)
	end, { UseMemoResult })))
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult2 (copy)
		local GroupIds = {}
		local VisitingGroups = if UseSignalStateResult2 and UseSignalStateResult2.visiting_groups then UseSignalStateResult2.visiting_groups else {}
		for _, visitingGroup in VisitingGroups do
			table.insert(GroupIds, visitingGroup.group_id)
		end
		return GroupIds
	end, { UseSignalStateResult2 })
	
	local function isListed(Value): boolean
		-- upvalues: UseMemoResult2 (copy), UseSignalStateResult2 (copy)
		if Value == nil then
			return false
		end
		if table.find(UseMemoResult2, Value) then
			return true
		end
		local Groups = if UseSignalStateResult2 then UseSignalStateResult2.groups else {}
		for _, group in Groups do
			if group.group_id == Value then
				return true
			end
		end
		return false
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), UseMemoResult2 (copy)
		UseContextResult.setVisitingGroups(UseMemoResult2)
	end, { UseContextResult, UseMemoResult2 })
	local UseMemoResult3 = ReactModule.useMemo(function()
		return { current = nil }
	end, { UseMemoResult })
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: SduiSharedUtilitiesModule (upval), UseMemoResult (copy), GetSidebarEntryIdentifierModule (upval), UseContextResult (copy), UseGroupsWrapperContextModuleResult (copy), requestFor (upval), UseMemoResult3 (copy), SidebarChangeCountsModule (upval), NoUseIsCompactTouchModuleResult (copy), RegisterOverviewPaneActionsModule (upval), UseMemoResult1 (copy), FFlagDataHydrationStaleTime (upval), ConstantsModule (upval), UseRefResult (copy)
		local InputData = SduiSharedUtilitiesModule.getSduiApiStore().getInputData(UseMemoResult.configKey, GetSidebarEntryIdentifierModule(UseMemoResult.configKey, false), false)
		local RequestForResult = requestFor(UseMemoResult, UseContextResult, UseMemoResult3, UseContextResult.selectedGroupId(false) or (if UseGroupsWrapperContextModuleResult.expandedBranch then UseGroupsWrapperContextModuleResult.groupId else InputData and InputData.selected_group_id))
		local IsOutdated = SidebarChangeCountsModule.isOutdated(UseMemoResult.configKey)
		
		if NoUseIsCompactTouchModuleResult then
			RegisterOverviewPaneActionsModule()
		end
		local Flag = false
		SidebarChangeCountsModule.fetchCounted(RequestForResult, UseMemoResult1, IsOutdated or not FFlagDataHydrationStaleTime, if FFlagDataHydrationStaleTime then ConstantsModule.SIDEBAR_STALE_TIME_SEC else nil):finally(function()
			-- upvalues: Flag (ref), IsOutdated (copy), UseContextResult (upval)
			Flag = true
			
			if IsOutdated then
				UseContextResult.refreshSections()
			end
		end)
		UseRefResult.current = if Flag then nil else InputData
	end, {
		UseMemoResult, UseMemoResult1, UseContextResult, UseMemoResult3,
		UseGroupsWrapperContextModuleResult.expandedBranch,
		UseGroupsWrapperContextModuleResult.groupId, NoUseIsCompactTouchModuleResult
	})
	local GroupId = if UseGroupsWrapperContextModuleResult.expandedBranch then UseGroupsWrapperContextModuleResult.groupId else SelectedGroupId
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult2 (copy), UseSignalStateResult1 (copy), isListed (copy), UseRefResult (copy), UseContextResult (copy), NoUseIsCompactTouchModuleResult (copy), GroupId (copy)
		if UseSignalStateResult2 and UseSignalStateResult1 and not isListed(UseSignalStateResult1) then
			if UseSignalStateResult2 ~= UseRefResult.current then
				UseContextResult.selectGroup(nil)
				
				return
			end
		elseif NoUseIsCompactTouchModuleResult and not UseSignalStateResult1 and isListed(GroupId) then
			UseContextResult.selectGroup(GroupId)
		end
	end, {
		UseSignalStateResult2,
		UseSignalStateResult1,
		GroupId,
		NoUseIsCompactTouchModuleResult,
		UseContextResult
	})
	UseGroupSidebarPageAnalyticsModule(UseSignalStateResult2 ~= nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseGroupsWrapperContextModuleResult (copy), UseNavigationResult (copy)
		if UseGroupsWrapperContextModuleResult.navigateTo.previousView then
			UseGroupsWrapperContextModuleResult.navigateTo.previousView()
			
			return
		else
			UseNavigationResult.goBack()
		end
	end, {
		UseGroupsWrapperContextModuleResult.navigateTo.previousView,
		UseNavigationResult
	})
	local UseRefResult1 = if FFlagEnableGroupHeader then ReactModule.useRef(false) else nil
	local UseEventResult = ReactUtilsModule.useEventCallback((ReactModule.useCallback(function(GroupId, Source, p1, p2)
		-- upvalues: isListed (copy), UseGroupSidebarAnalyticsModuleResult (copy), UseGroupsWrapperContextModuleResult (copy), GetGroupPostsUrlModule (upval), UseContextResult (copy), GroupDestinationsModule (upval), FFlagEnableGroupSidebarSdui (upval), GetGroupTabUrlModule (upval), FFlagEnableGroupHeader (upval), UseRefResult1 (copy), UseIsCompactTouchModuleResult (copy), FFlagEnableGroupOverviewPane (upval), UseNavigationResult (copy), GroupsRoutesModule (upval)
		if not GroupId or not isListed(GroupId) then return end
		if p2 then
			UseGroupSidebarAnalyticsModuleResult.categoryClicked(GroupId, p2)
			UseGroupsWrapperContextModuleResult.navigateTo.webView(GetGroupPostsUrlModule(GroupId, p2))
			
			return
		end
		if not p1 then
			UseGroupSidebarAnalyticsModuleResult.communityClicked(GroupId)
		end
		local GroupName: string = `group:{GroupId}`
		
		if not p1 and UseContextResult.expanded(false)[GroupName] ~= true then
			UseContextResult.setExpanded(GroupName, true)
		end
		local GroupDestinationsModuleEntry = if p1 then GroupDestinationsModule[p1] else nil
		
		if GroupDestinationsModuleEntry then
			UseGroupSidebarAnalyticsModuleResult.sectionClicked(GroupId, GroupDestinationsModuleEntry.tabKey)
			
			if GroupDestinationsModuleEntry.webTab or not FFlagEnableGroupSidebarSdui then
				UseGroupsWrapperContextModuleResult.navigateTo.webView(GetGroupTabUrlModule(GroupId, GroupDestinationsModuleEntry.webTab))
			end
			return
		else
			if FFlagEnableGroupHeader and GroupId ~= UseGroupsWrapperContextModuleResult.groupId then
				UseRefResult1.current = true
			end
			UseContextResult.selectGroup(GroupId)
			
			if UseIsCompactTouchModuleResult and FFlagEnableGroupOverviewPane then
				UseNavigationResult.navigate(GroupsRoutesModule.GroupOverviewPane, { groupId = GroupId, source = Source })
				
				return
			end
			if not FFlagEnableGroupOverviewPane then
				UseGroupsWrapperContextModuleResult.navigateTo.groupDetails(GroupId)
			end
		end
	end, {
		UseContextResult, UseIsCompactTouchModuleResult, UseNavigationResult,
		UseGroupsWrapperContextModuleResult.navigateTo.groupDetails,
		UseGroupsWrapperContextModuleResult.navigateTo.webView,
		if FFlagEnableGroupHeader then UseGroupsWrapperContextModuleResult.groupId else nil,
		UseSignalStateResult2, UseGroupSidebarAnalyticsModuleResult
	})))
	ReactModule.useEffect(function()
		-- upvalues: GroupSidebarActionsModule (upval), UseMemoResult (copy), UseEventResult (copy)
		return GroupSidebarActionsModule.register(UseMemoResult.configKey, UseEventResult)
	end, { UseMemoResult.configKey, UseEventResult })
	local UseEventResult1 = ReactUtilsModule.useEventCallback(UseGroupSidebarAnalyticsModuleResult.exploreClicked)
	local UseEventResult2 = ReactUtilsModule.useEventCallback(function()
		-- upvalues: UseGroupSidebarAnalyticsModuleResult (copy), UseGroupsWrapperContextModuleResult (copy)
		UseGroupSidebarAnalyticsModuleResult.createClicked()
		UseGroupsWrapperContextModuleResult.navigateTo.createGroup()
	end)
	ReactModule.useEffect(function()
		-- upvalues: GroupSidebarActionsModule (upval), UseMemoResult (copy), UseEventResult1 (copy)
		return GroupSidebarActionsModule.registerExplore(UseMemoResult.configKey, UseEventResult1)
	end, { UseMemoResult.configKey, UseEventResult1 })
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: requestFor (upval), UseMemoResult (copy), UseContextResult (copy), UseMemoResult3 (copy), SidebarChangeCountsModule (upval), UseRefResult2 (copy)
		local Refresh, Refresh2 = SidebarChangeCountsModule.fetchRefresh((requestFor(UseMemoResult, UseContextResult, UseMemoResult3, UseContextResult.selectedGroupId(false))))
		Refresh:finally(function()
			-- upvalues: UseContextResult (upval), Refresh2 (copy), UseRefResult2 (upval), SidebarChangeCountsModule (upval), UseMemoResult (upval)
			UseContextResult.refreshSections()
			
			if Refresh2 then
				task.defer(function()
					-- upvalues: UseRefResult2 (upval), SidebarChangeCountsModule (upval), UseMemoResult (upval)
					local CurrentFunction: () -> () = UseRefResult2.current
					
					if CurrentFunction and SidebarChangeCountsModule.isOutdated(UseMemoResult.configKey) then
						CurrentFunction()
					end
				end)
			end
		end)
	end, { UseMemoResult, UseContextResult, UseMemoResult3 })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseResult1 (copy)
		UseRefResult2.current = UseResult1
		
		return function()
			-- upvalues: UseRefResult2 (upval)
			UseRefResult2.current = nil
		end
	end, { UseResult1 })
	UseOnChangeModule(SignalsReactModule.useSignalState(UseGroupsWrapperContextModuleResult.getReturnCount or Signal), UseResult1)
	UseOnChangeModule(SignalsReactModule.useSignalState(SidebarChangeCountsModule.readMembershipChangeCount), UseResult1)
	local UseSignalStateResult4 = if UseMemoResult3.current == nil or UseMemoResult3.current ~= UseSignalStateResult1 then UseSignalStateResult3 else nil
	local UseSignalStateResult5 = if isListed(UseSignalStateResult1) then UseSignalStateResult1 else SelectedGroupId
	
	if FFlagEnableGroupHeader and UseSignalStateResult5 == nil and UseSignalStateResult2 and GetGroupSduiPageConfigModule.isValidGroupId(UseGroupsWrapperContextModuleResult.groupId) and not UseGroupsWrapperContextModuleResult.expandedBranch and not UseSignalStateResult1 then
		UseSignalStateResult5 = UseGroupsWrapperContextModuleResult.groupId
	end
	return {
		configKey = UseMemoResult.configKey,
		pageTimer = UseMemoResult1,
		routeName = UseRouteNameResult,
		showOverview = NoUseIsCompactTouchModuleResult,
		isCompactTouch = UseIsCompactTouchModuleResult,
		sidebarWidth = UseSignalStateResult,
		selectedId = UseSignalStateResult5,
		isOverviewEmbedded = UseSignalStateResult5 ~= nil and UseSignalStateResult5 == UseSignalStateResult4,
		enterFrom = if FFlagEnableGroupHeader then if UseRefResult1.current or UseSignalStateResult5 ~= UseGroupsWrapperContextModuleResult.groupId or not UseGroupsWrapperContextModuleResult.groupOverviewPaneSource then "communitySidebar" else UseGroupsWrapperContextModuleResult.groupOverviewPaneSource else nil,
		refresh = UseResult1,
		onClose = UseResult,
		title = UseLocalizationResult.title,
		createLabel = UseLocalizationResult.create,
		canCreate = not UseSignalStateResult2 or UseSignalStateResult2.can_create_group == nil or UseSignalStateResult2.can_create_group,
		onCreate = UseEventResult2
	}
end