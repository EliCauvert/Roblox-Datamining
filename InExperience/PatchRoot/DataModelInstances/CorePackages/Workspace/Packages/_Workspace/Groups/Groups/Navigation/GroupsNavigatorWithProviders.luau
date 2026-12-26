-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local GroupsPageModule = require(Groups.Components.GroupsPage)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local v1 = nil
local Callback = nil
local GroupsNavigatorModule = if FFlagEnableGroupOverviewPane then require(script.Parent.GroupsNavigator) else nil
local GroupsRoutesModule = if FFlagEnableGroupOverviewPane then require(script.Parent.GroupsRoutes) else nil
local UseIsCompactTouchModule = if FFlagEnableGroupOverviewPane then require(Groups.Hooks.useIsCompactTouch) else nil
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local InitializeGroupsAnalyticsModule = require(Groups.Analytics.initializeGroupsAnalytics)
local GroupsAnalyticsContextModule = require(Groups.Analytics.GroupsAnalyticsContext)

local function GroupsWithContext(p1)
	-- upvalues: UseGroupsWrapperContextModule (copy), FFlagEnableGroupSidebarSdui (copy), v1 (ref), Groups (copy), Callback (ref), FFlagEnableGroupOverviewPane (copy), UseIsCompactTouchModule (copy), ReactModule (copy), GroupsRoutesModule (copy), InitializeGroupsAnalyticsModule (copy), GroupsNavigatorModule (copy), GroupsPageModule (copy), GroupsAnalyticsContextModule (copy)
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	
	if FFlagEnableGroupSidebarSdui then
		v1 = v1 or require(Groups.Contexts.GroupSidebarProvider)
		Callback = Callback or require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
	end
	if FFlagEnableGroupOverviewPane then
		local UseIsCompactTouchModuleResult = UseIsCompactTouchModule()
		local UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: UseGroupsWrapperContextModuleResult (copy), UseRefResult (copy), p1 (copy), UseIsCompactTouchModuleResult (copy), GroupsRoutesModule (upval)
			if UseGroupsWrapperContextModuleResult.groupId == nil then
				UseRefResult.current = nil
				
				return
			end
			if UseGroupsWrapperContextModuleResult.expandedBranch then return end
			if p1.navigation and UseIsCompactTouchModuleResult and UseRefResult.current ~= UseGroupsWrapperContextModuleResult.groupId then
				UseRefResult.current = UseGroupsWrapperContextModuleResult.groupId
				p1.navigation.navigate(GroupsRoutesModule.GroupOverviewPane, {
					groupId = UseGroupsWrapperContextModuleResult.groupId,
					source = UseGroupsWrapperContextModuleResult.groupOverviewPaneSource
				})
			end
		end, {
			UseGroupsWrapperContextModuleResult.groupId,
			UseGroupsWrapperContextModuleResult.groupOverviewPaneSource,
			UseGroupsWrapperContextModuleResult.expandedBranch,
			p1.navigation,
			UseIsCompactTouchModuleResult
		})
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InitializeGroupsAnalyticsModule (upval), UseGroupsWrapperContextModuleResult (copy)
		local InitializeGroupsAnalyticsModuleResult = InitializeGroupsAnalyticsModule()
		InitializeGroupsAnalyticsModuleResult.updateInfoForAllEvents({ userId = UseGroupsWrapperContextModuleResult.userId })
		
		return InitializeGroupsAnalyticsModuleResult
	end, { UseGroupsWrapperContextModuleResult.userId })
	local UseMemoResult1 = if FFlagEnableGroupSidebarSdui then ReactModule.useMemo(function()
		-- upvalues: Callback (upval), UseGroupsWrapperContextModuleResult (copy)
		if not Callback(UseGroupsWrapperContextModuleResult.groupId) then
			return nil
		end
		local Map = {
			[`group:{UseGroupsWrapperContextModuleResult.groupId}`] = true
		}
		
		if UseGroupsWrapperContextModuleResult.expandedBranch == "posts" then
			Map[`forums:{UseGroupsWrapperContextModuleResult.groupId}`] = true
		end
		return Map
	end, {
		UseGroupsWrapperContextModuleResult.expandedBranch,
		UseGroupsWrapperContextModuleResult.groupId
	}) else nil
	local Data = if FFlagEnableGroupOverviewPane then {
		GroupsContent = ReactModule.createElement(GroupsNavigatorModule, p1)
	} else {
		GroupsPage = ReactModule.createElement(GroupsPageModule, p1)
	}
	
	return ReactModule.createElement(GroupsAnalyticsContextModule.Provider, { value = UseMemoResult }, if FFlagEnableGroupSidebarSdui then ReactModule.createElement(v1, {
		resetKey = `{UseGroupsWrapperContextModuleResult.userId}:{UseGroupsWrapperContextModuleResult.groupId or "primary"}:{UseGroupsWrapperContextModuleResult.expandedBranch or ""}`,
		initialGroupId = if UseGroupsWrapperContextModuleResult.expandedBranch then nil else UseGroupsWrapperContextModuleResult.groupId,
		initialExpanded = UseMemoResult1,
		revealGroupId = UseGroupsWrapperContextModuleResult.groupId,
		enterFrom = UseGroupsWrapperContextModuleResult.enterFrom
	}, Data) else Data)
end

if FFlagEnableGroupOverviewPane then
	local GroupsNavigatorWithProviders = ReactModule.PureComponent:extend("GroupsNavigatorWithProviders")
	
	function GroupsNavigatorWithProviders.render(p1)
		-- upvalues: ReactModule (copy), GroupsWithContext (copy)
		return ReactModule.createElement(GroupsWithContext, p1.props)
	end
	
	GroupsNavigatorWithProviders.router = GroupsNavigatorModule.router
	
	return GroupsNavigatorWithProviders
else
	return GroupsWithContext
end