local Parent = script:FindFirstAncestor("Groups").Parent
local DashModule = require(Parent.Dash)
local _ = require(Parent.SocialLuaAnalytics)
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

return {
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