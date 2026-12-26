-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local UseEffectOnceFunction = require(Parent.RoactUtils).Hooks.useEffectOnce
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local v1 = nil
local UseIsCompactTouchModule = if FFlagEnableGroupOverviewPane then require(Groups.Hooks.useIsCompactTouch) else nil
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local GroupOverviewPaneModule = if FFlagEnableGroupOverviewPane then require(Groups.Components.GroupOverviewPane) else nil
local GroupsListModule = require(Groups.Components.GroupsList)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local UseGroupsListDataFunction = require(Groups.Hooks).useGroupsListData
local UseGroupsAnalyticsModule = require(Groups.Hooks.useGroupsAnalytics)
local EventNamesModule = require(Groups.Analytics.EventNames)

return function(_)
	-- upvalues: FFlagEnableGroupSidebarSdui (copy), v1 (ref), Groups (copy), ReactModule (copy), UseGroupsWrapperContextModule (copy), UseTokensFunction (copy), UseGroupsListDataFunction (copy), UseGroupsAnalyticsModule (copy), FFlagEnableGroupOverviewPane (copy), UseIsCompactTouchModule (copy), UseEffectOnceFunction (copy), EventNamesModule (copy), GroupsListModule (copy), View (copy), GroupOverviewPaneModule (copy), FullscreenPageWithSafeArea (copy)
	if FFlagEnableGroupSidebarSdui then
		v1 = v1 or require(Groups.Components.GroupSidebarPage)
		
		return ReactModule.createElement(v1)
	else
		local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
		local UseTokensResult = UseTokensFunction()
		local UseGroupsListDataResult = UseGroupsListDataFunction(UseGroupsWrapperContextModuleResult.userId)
		local UseGroupsAnalyticsModuleResult = UseGroupsAnalyticsModule()
		local UseIsCompactTouchModuleResult = if FFlagEnableGroupOverviewPane then UseIsCompactTouchModule() else false
		UseEffectOnceFunction(function()
			-- upvalues: UseGroupsAnalyticsModuleResult (copy), EventNamesModule (upval)
			UseGroupsAnalyticsModuleResult.fireAnalyticsEvent(EventNamesModule.GroupsListPageExposure)
		end, not UseGroupsListDataResult.isLoading and not UseGroupsListDataResult.loadFailure)
		local Element = ReactModule.createElement(GroupsListModule, {
			layoutOrder = 1,
			groupsList = UseGroupsListDataResult.groupsList,
			canCreateGroup = UseGroupsListDataResult.canCreateGroup,
			isLoading = UseGroupsListDataResult.isLoading,
			loadFailure = UseGroupsListDataResult.loadFailure
		})
		local Element1 = if FFlagEnableGroupOverviewPane and not UseIsCompactTouchModuleResult then ReactModule.createElement(View, {
			testId = "GroupsPage.DesktopLayout",
			tag = "row size-full-full"
		}, {
			Sidebar = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "col padding-xlarge",
				testId = "GroupsPage.Sidebar",
				Size = UDim2.new(0, 327, 1, 0)
			}, { GroupsList = Element }),
			Divider = ReactModule.createElement(View, {
				LayoutOrder = 2,
				testId = "GroupsPage.Divider",
				Size = UDim2.new(0, 1, 1, 0),
				backgroundStyle = UseTokensResult.Color.Surface.Surface_300
			}),
			MainPage = ReactModule.createElement(View, {
				LayoutOrder = 3,
				tag = "fill size-0-full clip",
				testId = "GroupsPage.Overview"
			}, {
				GroupOverviewPane = ReactModule.createElement(GroupOverviewPaneModule, {
					groupId = UseGroupsWrapperContextModuleResult.groupId,
					source = UseGroupsWrapperContextModuleResult.groupOverviewPaneSource
				})
			})
		}) else ReactModule.createElement(View, {
			tag = "col size-full-full padding-x-xlarge padding-y-xxlarge",
			testId = "GroupsPage.SinglePane"
		}, { Content = Element })
		
		return ReactModule.createElement(FullscreenPageWithSafeArea, {
			includeStatusBar = true,
			BackgroundColor3 = UseTokensResult.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = UseTokensResult.Color.Surface.Surface_0.Transparency
		}, { GroupsPageContent = Element1 })
	end
end