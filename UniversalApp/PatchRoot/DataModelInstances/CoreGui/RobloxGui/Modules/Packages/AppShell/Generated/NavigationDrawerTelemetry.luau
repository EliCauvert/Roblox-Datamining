local Parent = script:FindFirstAncestor("AppShell").Parent
local Tbl = {
	eventName = "coreui_flyout_side_panel_close",
	description = "FlyoutSidePanel close event, source can be click, swipe, or shield",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/8500",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2025, 10, 30 })
}
local Tbl1 = {
	eventName = "coreui_flyout_side_panel_open",
	description = "FlyoutSidePanel open event, source can be Home, Chat, or Charts",
	links = "https://roblox.atlassian.net/browse/APPEXP-3739",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2025, 10, 30 })
}
local config = {
	eventName = "luaPageLoad",
	throttlingPercentage = 10000,
	description = "A page load: the More page's, sent when the NavigationDrawer opens, with the trigger as rootPageTitle.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 9 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddPlaceInstanceId,
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddPlaceInstanceId,
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	coreuiFlyoutSidePanelCloseConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFlyoutSidePanelCloseEventThrottleHunderedthsPercent
		
		return Copy
	end,
	sendCoreui_flyout_side_panel_close = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFlyoutSidePanelCloseEventThrottleHunderedthsPercent
		LogEventFunction(Copy, {
			eventContext = "flyout_close",
			standardizedFields = Frozen,
			customFields = CustomFields
		})
	end,
	coreuiFlyoutSidePanelOpenConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFlyoutSidePanelOpenEventThrottleHunderedthsPercent
		
		return Copy
	end,
	sendCoreui_flyout_side_panel_open = function(CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy), Frozen1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntFlyoutSidePanelOpenEventThrottleHunderedthsPercent
		LogEventFunction(Copy, {
			eventContext = "flyout_open",
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	sendLuaPageLoad = function(CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = "AppRouter",
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		coreui_flyout_side_panel_close = "coreui_flyout_side_panel_close",
		coreui_flyout_side_panel_open = "coreui_flyout_side_panel_open",
		luaPageLoad = "luaPageLoad"
	})
})