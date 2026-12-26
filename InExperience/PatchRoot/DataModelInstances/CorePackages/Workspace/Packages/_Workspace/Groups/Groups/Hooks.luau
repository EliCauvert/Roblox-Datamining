-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local v1 = script
local Parent = script:FindFirstAncestor("Groups").Parent
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane

return {
	useGroupsListData = require(v1.useGroupsListData),
	useMembersFollowersLabel = require(v1.useMembersFollowersLabel),
	useGroupsAnalytics = require(v1.useGroupsAnalytics),
	useFocusReturn = require(v1.useFocusReturn),
	useGroupHeaderBackAction = require(v1.useGroupHeaderBackAction),
	useWebViewReturn = if FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui then require(v1.useWebViewReturn) else nil,
	useFocusSignal = require(v1.useFocusSignal)
}