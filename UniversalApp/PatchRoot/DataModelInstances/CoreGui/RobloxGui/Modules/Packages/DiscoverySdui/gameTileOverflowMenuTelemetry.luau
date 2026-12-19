local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local GetActionTelemetryFieldValueModule = require(Parent.SduiBuilder.getActionTelemetryFieldValue)

local function _(p1)
	return if typeof(p1) == "string" then p1 else nil
end

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueModule (copy), FindAnalyticsFieldInAncestorsModule (copy), Parent (copy)
	local MenuItemId = GetActionTelemetryFieldValueModule(p1, p2, "menuItemId")
	
	if typeof(MenuItemId) == "string" and MenuItemId ~= "" then
		local UniverseId = GetActionTelemetryFieldValueModule(p1, p2, "universeId")
		local UniverseId1 = if typeof(UniverseId) == "string" then UniverseId else nil
		local CollectionId = GetActionTelemetryFieldValueModule(p1, p2, "collectionId")
		local CollectionId1 = if typeof(CollectionId) == "string" then CollectionId else nil
		local ContentType = GetActionTelemetryFieldValueModule(p1, p2, "contentType")
		local ContentType1 = if typeof(ContentType) == "string" then ContentType else nil
		local AvailableMenuItemIds = GetActionTelemetryFieldValueModule(p1, p2, "availableMenuItemIds", MenuItemId)
		local IsDirectAction = FindAnalyticsFieldInAncestorsModule("isDirectAction", p2)
		require(Parent.GameTile.GameTileOverflowMenuAnalytics).sendGameTileOverflowMenuAction({
			actionType = "GameTileOverflowMenuItemActivated",
			universeId = if ContentType1 == "AdLink" then UniverseId1 or "" else UniverseId1,
			sortId = CollectionId1,
			menuItem = MenuItemId,
			availableMenuItems = if typeof(AvailableMenuItemIds) == "string" then AvailableMenuItemIds else nil,
			isDirectAction = if typeof(IsDirectAction) == "boolean" then IsDirectAction else nil,
			contentType = ContentType1
		}, p3.appPage)
		
		return
	end
end