-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.SocialLuaAnalytics)
local FFlagEnableGroupMembersSduiPage = require(Parent.SharedFlags).FFlagEnableGroupMembersSduiPage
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

local function groupHomepageClick(ClickTargetType)
	-- upvalues: Frozen (copy)
	return {
		context = "groupHomepage",
		eventType = "groupPageClickEvent",
		additionalInfo = { clickTargetType = ClickTargetType },
		formatRulesForAdditionalInfo = Frozen
	}
end

local Set = {
	pageRoute = true,
	groupId = true,
	locationTab = true,
	sessionId = true
}

local function sessionFields(List) --[[ Line: 43 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: Set (copy)
	local Copy = table.clone(Set)
	
	for _, Value in List do
		Copy[Value] = true
	end
	return Copy
end

local Module = {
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
local Data = {
	eventType = "cmntySessionStart",
	context = GroupsRoutesModule.GroupOverviewPane
}
Data.formatRulesForAdditionalInfo = sessionFields({ "enterFrom" })
Module[CommunitySessionStart] = Data
local CommunitySessionEnd = EventNamesModule.CommunitySessionEnd
local Data1 = {
	eventType = "cmntySessionEnd",
	context = GroupsRoutesModule.GroupOverviewPane
}
Data1.formatRulesForAdditionalInfo = sessionFields({ "sessionDuration" })
Module[CommunitySessionEnd] = Data1
local CommunityActivityTimeSlice = EventNamesModule.CommunityActivityTimeSlice
local Data2 = {
	eventType = "cmntyActivityTimeSlice",
	context = GroupsRoutesModule.GroupOverviewPane
}
Data2.formatRulesForAdditionalInfo = sessionFields({ "sequenceNumber", "timeSinceLastAction" })
Module[CommunityActivityTimeSlice] = Data2
Module[EventNamesModule.CommunitySidebarPageExposure] = {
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
Module[EventNamesModule.CommunitySidebarSessionStart] = {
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
Module[EventNamesModule.CommunitySidebarSessionEnd] = {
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
Module[EventNamesModule.CommunitySidebarEntrypointExposure] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointExposure",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		entrypointImpressionId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
Module[EventNamesModule.CommunitySidebarEntrypointClick] = {
	context = "communitiesPage",
	eventType = "cmntyEntrypointClick",
	additionalInfo = { entryPoint = "communitiesPage", pageRoute = "/sidebar" },
	formatRulesForAdditionalInfo = {
		groupId = DashModule.identity,
		entrypointImpressionId = DashModule.identity,
		sessionId = DashModule.identity
	}
}
Module[EventNamesModule.CommunitySidebarSectionClicked] = {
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
Module[EventNamesModule.CommunitySidebarCategoryClicked] = {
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
Module[EventNamesModule.CommunitySidebarSectionToggled] = {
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
Module[EventNamesModule.CommunitySidebarExploreClicked] = {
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
Module[EventNamesModule.CommunitySidebarSearchClicked] = {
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
Module[EventNamesModule.CommunitySidebarCreateClicked] = {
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
Module[EventNamesModule.GroupHeaderMembersClicked] = if FFlagEnableGroupMembersSduiPage then {
	context = "groupHomepage",
	eventType = "groupPageClickEvent",
	additionalInfo = { clickTargetType = "membersList" },
	formatRulesForAdditionalInfo = Frozen
} else nil

return Module