local v1 = script
local Parent = script:FindFirstAncestor("Groups").Parent
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui

return {
	useGroupsListData = require(v1.useGroupsListData),
	useMembersFollowersLabel = require(v1.useMembersFollowersLabel),
	useGroupsAnalytics = require(v1.useGroupsAnalytics),
	useFocusReturn = require(v1.useFocusReturn),
	useGroupHeaderBackAction = require(v1.useGroupHeaderBackAction),
	useWebViewReturn = if require(Parent.SharedFlags).FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui then require(v1.useWebViewReturn) else nil,
	useFocusSignal = require(v1.useFocusSignal)
}