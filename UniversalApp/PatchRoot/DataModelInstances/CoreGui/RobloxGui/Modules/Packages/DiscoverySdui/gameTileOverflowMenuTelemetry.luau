local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local StringFieldModule = require(DiscoverySdui.stringField)
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local GetActionTelemetryFieldValueModule = require(Parent.SduiBuilder.getActionTelemetryFieldValue)

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueModule (copy), StringFieldModule (copy), FindAnalyticsFieldInAncestorsModule (copy), Parent (copy)
	local MenuItemId = GetActionTelemetryFieldValueModule(p1, p2, "menuItemId")
	
	if typeof(MenuItemId) == "string" and MenuItemId ~= "" then
		local StringFieldModuleResult = StringFieldModule(GetActionTelemetryFieldValueModule(p1, p2, "universeId"))
		local StringFieldModuleResult1 = StringFieldModule(GetActionTelemetryFieldValueModule(p1, p2, "collectionId"))
		local StringFieldModuleResult2 = StringFieldModule(GetActionTelemetryFieldValueModule(p1, p2, "contentType"))
		local AvailableMenuItemIds = GetActionTelemetryFieldValueModule(p1, p2, "availableMenuItemIds", MenuItemId)
		local IsDirectAction = FindAnalyticsFieldInAncestorsModule("isDirectAction", p2)
		require(Parent.GameTile.GameTileOverflowMenuAnalytics).sendGameTileOverflowMenuAction({
			actionType = "GameTileOverflowMenuItemActivated",
			universeId = if StringFieldModuleResult2 == "AdLink" then StringFieldModuleResult or "" else StringFieldModuleResult,
			sortId = StringFieldModuleResult1,
			menuItem = MenuItemId,
			availableMenuItems = if typeof(AvailableMenuItemIds) == "string" then AvailableMenuItemIds else nil,
			isDirectAction = if typeof(IsDirectAction) == "boolean" then IsDirectAction else nil,
			contentType = StringFieldModuleResult2
		}, p3.appPage)
		
		return
	end
end