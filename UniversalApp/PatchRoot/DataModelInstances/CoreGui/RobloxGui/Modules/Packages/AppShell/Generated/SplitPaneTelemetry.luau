local Parent = script:FindFirstAncestor("AppShell").Parent
local config = {
	eventName = "SplitPane_PaneControlPressed",
	description = "Activations of the support host Back, Expand/Restore, and Close controls.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 10, 12 })
}
local config1 = {
	eventName = "SplitPane_StateChanged",
	description = "Resolved pane mode at user-session launch and changes from toggles or viewport changes.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 10, 12 })
}
local config2 = {
	eventName = "SplitPane_SupportRouteOpened",
	description = "Root support pane transitions from zero routes to one or more, including remounts and fallback returns.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 2026, 10, 12 })
}
local Tbl = {
	eventName = "appLaunchViewport",
	description = "Initial resolved user-session viewport in design-space pixels.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 10, 12 })
}
local Tbl1 = {
	eventName = "splitPaneViewChange",
	description = "Resolved split pane visibility at user-session launch, explicit control activation, or viewport change.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 10, 12 })
}

return table.freeze({
	sendSplitPane_PaneControlPressed = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields }, 1)
	end,
	sendSplitPane_StateChanged = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { customFields = CustomFields }, 1)
	end,
	sendSplitPane_SupportRouteOpened = function()
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, nil, 1)
	end,
	appLaunchViewportConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAppLaunchViewportTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendAppLaunchViewport = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntAppLaunchViewportTelemetryThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	splitPaneViewChangeConfig = function()
		-- upvalues: Parent (copy), Tbl1 (copy)
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSplitPaneViewChangeTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendSplitPaneViewChange = function(CustomFields)
		-- upvalues: Parent (copy), Tbl1 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl1)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntSplitPaneViewChangeTelemetryThrottleHundredthsPercent
		LogEventFunction(Copy, { customFields = CustomFields })
	end,
	eventNames = table.freeze({
		SplitPane_PaneControlPressed = "SplitPane_PaneControlPressed",
		SplitPane_StateChanged = "SplitPane_StateChanged",
		SplitPane_SupportRouteOpened = "SplitPane_SupportRouteOpened",
		appLaunchViewport = "appLaunchViewport",
		splitPaneViewChange = "splitPaneViewChange"
	})
})