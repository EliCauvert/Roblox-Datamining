local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.SocialLuaAnalytics)
local GroupsRoutesModule = require(Groups.Navigation.GroupsRoutes)
local EventNamesModule = require(script.Parent.EventNames)
local Frozen = table.freeze({
	groupId = DashModule.identity,
	sessionId = DashModule.identity,
	locationTab = DashModule.identity,
	pageRoute = DashModule.identity,
	enterFrom = DashModule.identity,
	clickTargetId = DashModule.identity
})

local function _(ClickTargetType)
	-- upvalues: Frozen (copy)
	return {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = ClickTargetType },
		formatRulesForAdditionalInfo = Frozen
	}
end

local Tbl = {
	pageRoute = true,
	groupId = true,
	locationTab = true,
	sessionId = true
}

local _ = function(List)
	-- upvalues: Tbl (copy)
	local Copy = table.clone(Tbl)
	
	for _, value in List do
		Copy[value] = true
	end
	return Copy
end

local EventStreamActionListModule = {
	[EventNamesModule.GroupsListCreateGroupClicked] = {
		context = "myGroups",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "createGroup" }
	},
	[EventNamesModule.GroupsListPageExposure] = {
		context = "myGroups",
		eventType = "groupPageExposureEvent",
		additionalInfo = { exposureType = "myGroups" }
	},
	[EventNamesModule.GroupHeaderJoinClicked] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "joinGroup" },
		formatRulesForAdditionalInfo = Frozen
	},
	[EventNamesModule.GroupHeaderDetailsExpanded] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "expandDetails" },
		formatRulesForAdditionalInfo = Frozen
	},
	[EventNamesModule.GroupHeaderOverflowMenuOpened] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "overflowMenu" },
		formatRulesForAdditionalInfo = Frozen
	},
	[EventNamesModule.GroupHeaderOverflowMenuItemClicked] = {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = "overflowMenuItem" },
		formatRulesForAdditionalInfo = Frozen
	}
}
local CommunitySessionStart = EventNamesModule.CommunitySessionStart
local config = {
	eventType = "cmntySessionStart",
	context = GroupsRoutesModule.GroupOverviewPane
}
local Copy = table.clone(Tbl)

for _, value in { "enterFrom" } do
	Copy[value] = true
end
config.formatRulesForAdditionalInfo = Copy
EventStreamActionListModule[CommunitySessionStart] = config
local CommunitySessionEnd = EventNamesModule.CommunitySessionEnd
local config1 = {
	eventType = "cmntySessionEnd",
	context = GroupsRoutesModule.GroupOverviewPane
}
local Copy1 = table.clone(Tbl)

for _, value1 in { "sessionDuration" } do
	Copy1[value1] = true
end
config1.formatRulesForAdditionalInfo = Copy1
EventStreamActionListModule[CommunitySessionEnd] = config1
local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
local config2 = {
	eventType = "cmntyActivityTimeSlice",
	context = GroupsRoutesModule.GroupOverviewPane
}
local Copy2 = table.clone(Tbl)

for _, value2 in { "sequenceNumber", "timeSinceLastAction" } do
	Copy2[value2] = true
end
config2.formatRulesForAdditionalInfo = Copy2
EventStreamActionListModule[CommunityActivityTimeSlice] = config2

return EventStreamActionListModule