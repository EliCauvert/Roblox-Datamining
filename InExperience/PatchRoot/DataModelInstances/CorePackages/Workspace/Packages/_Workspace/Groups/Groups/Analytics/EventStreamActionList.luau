local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.SocialLuaAnalytics)
local FFlagEnableGroupMembersSduiPage = require(Parent.SharedFlags).FFlagEnableGroupMembersSduiPage
local FFlagEnableGroupRolesListSheet = require(Parent.SharedFlags).FFlagEnableGroupRolesListSheet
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
EventStreamActionListModule[EventNamesModule.CommunitySidebarPageExposure] = {
	context = "communitySidebar",
	eventType = "groupPageExposureEvent",
	additionalInfo = {
		exposureType = "communitySidebar",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = DashModule.identity }
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarSessionStart] = {
	context = "communitySidebar",
	eventType = "cmntySessionStart",
	additionalInfo = {
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		sessionId = DashModule.identity,
		enterFrom = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarSessionEnd] = {
	context = "communitySidebar",
	eventType = "cmntySessionEnd",
	additionalInfo = {
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		sessionId = DashModule.identity,
		sessionDuration = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarEntrypointExposure] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointExposure",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		entrypointImpressionId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarEntrypointClick] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointClick",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		entrypointImpressionId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarSectionClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "tab",
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		clickTargetId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarCategoryClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "changeCategory",
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		clickTargetId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarSectionToggled] = {
	context = "communitySidebar",
	eventType = "cmntySidebarSectionToggled",
	additionalInfo = { locationTab = "sidebar", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		section = DashModule.identity,
		expanded = DashModule.identity,
		sessionId = DashModule.identity
	}
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarExploreClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "explore",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = DashModule.identity }
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarSearchClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "search",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = DashModule.identity }
}
EventStreamActionListModule[EventNamesModule.CommunitySidebarCreateClicked] = {
	context = "communitySidebar",
	eventType = "groupPageClickEvent",
	additionalInfo = {
		clickTargetType = "createGroup",
		groupId = 0,
		locationTab = "sidebar",
		pageRoute = "/sidebar"
	},
	formatRulesForAdditionalInfo = { sessionId = DashModule.identity }
}
EventStreamActionListModule[EventNamesModule.GroupHeaderMembersClicked] = if FFlagEnableGroupMembersSduiPage then {
	context = "groupHomepage",
	eventType = "groupPageClickEvent",
	additionalInfo = { clickTargetType = "membersList" },
	formatRulesForAdditionalInfo = Frozen
} else nil
EventStreamActionListModule[EventNamesModule.GroupHeaderRankClicked] = if FFlagEnableGroupRolesListSheet then {
	context = "groupHomepage",
	eventType = "groupPageClickEvent",
	additionalInfo = { clickTargetType = "rank" },
	formatRulesForAdditionalInfo = Frozen
} else nil

return EventStreamActionListModule