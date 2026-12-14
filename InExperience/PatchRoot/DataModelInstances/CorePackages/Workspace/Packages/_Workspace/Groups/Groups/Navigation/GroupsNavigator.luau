local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagEnableCommunityVerificationModalModule = require(Parent.ProfilePlatform.FFlagEnableCommunityVerificationModal)
local ConstantsModule = require(Groups.Common.constants)
local GroupOverviewPaneModule = require(Groups.Components.GroupOverviewPane)
local v1 = nil
local GroupsPageModule = require(Groups.Components.GroupsPage)
local UseGroupHeaderBackActionModule = require(Groups.Hooks.useGroupHeaderBackAction)
local GroupsRoutesModule = require(script.Parent.GroupsRoutes)
local UseGroupOverviewRouteViewModelModule = require(script.Parent.useGroupOverviewRouteViewModel)
local GetGroupsTransitionConfigModule = require(script.Parent.getGroupsTransitionConfig)
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum

local function GroupOverviewRoute(p1)
	-- upvalues: v1 (ref), Groups (copy), UseGroupOverviewRouteViewModelModule (copy), ReactModule (copy), ConstantsModule (copy), GroupOverviewPaneModule (copy)
	v1 = v1 or require(Groups.Components.GroupPageFrame)
	local Navigation = p1.navigation
	local GroupIdParam = Navigation.getParam("groupId", nil)
	local SourceParam = Navigation.getParam("source", nil)
	local UseGroupOverviewRouteViewModelModuleResult = UseGroupOverviewRouteViewModelModule(GroupIdParam)
	
	return ReactModule.createElement(v1, {
		includeNavigationHeaderBar = true,
		groupId = UseGroupOverviewRouteViewModelModuleResult.groupId,
		locationTab = ConstantsModule.OVERVIEW_LOCATION_TAB,
		enterFrom = SourceParam,
		title = UseGroupOverviewRouteViewModelModuleResult.title,
		onCloseActivated = Navigation.goBack
	}, {
		Pane = ReactModule.createElement(GroupOverviewPaneModule, { groupId = GroupIdParam, source = SourceParam })
	})
end

local function renderGroupOverviewPane(p1)
	-- upvalues: ReactModule (copy), GroupOverviewPaneModule (copy)
	return ReactModule.createElement(GroupOverviewPaneModule, { navigation = p1.navigation })
end

local function CommunityVerificationModalRoute(p1)
	-- upvalues: NavigationModule (copy), UseGroupHeaderBackActionModule (copy), ReactModule (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), Parent (copy)
	local Navigation = p1.navigation
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ref = UseGroupHeaderBackActionModule("CommunityVerificationModalBack", NavigationModule.useEarlyIsFocused(), Navigation.goBack)
	}, {
		FocusRoot = ReactModule.createElement(FocusRoot, {
			isAutoFocusRoot = true,
			isIsolated = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
		}, {
			Alert = ReactModule.createElement(require(Parent.ProfilePlatform.CommunityVerificationModal), {
				disabledReason = Navigation.getParam("disabledReason", nil)
			})
		})
	})
end

local List = {
	{
		[GroupsRoutesModule.GroupsPage] = {
			screen = function(_)
				-- upvalues: ReactModule (copy), GroupsPageModule (copy)
				return ReactModule.createElement(GroupsPageModule)
			end
		}
	},
	{
		[GroupsRoutesModule.GroupOverviewPane] = {
			screen = if FFlagEnableGroupHeader then GroupOverviewRoute else renderGroupOverviewPane,
			navigationOptions = { disableBackButton = false }
		}
	}
}

if FFlagEnableGroupHeader and FFlagEnableCommunityVerificationModalModule then
	table.insert(List, {
		[GroupsRoutesModule.CommunityVerificationModal] = {
			screen = CommunityVerificationModalRoute,
			navigationOptions = {
				overlayEnabled = true,
				transparent = true,
				overlayTransparency = 0.5,
				absorbInput = true
			}
		}
	})
end
return RoactNavigationModule.createRobloxStackNavigator(List, {
	keepVisitedScreensMounted = false,
	initialRouteName = GroupsRoutesModule.GroupsPage,
	backBehavior = RoactNavigationModule.BackBehavior.History,
	transitionConfig = if FFlagEnableGroupSidebarSdui then GetGroupsTransitionConfigModule else nil
})