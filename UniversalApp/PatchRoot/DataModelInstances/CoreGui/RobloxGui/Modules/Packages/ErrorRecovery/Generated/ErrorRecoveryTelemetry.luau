local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local config = {
	eventName = "LuaAppErrorRecovery_PageBoundaryCaught",
	throttlingPercentage = 10000,
	description = "A page's error boundary caught a render throw: the page area shows empty, the shell stays.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 22 })
}
local config1 = {
	eventName = "LuaAppRootErrorBoundaryCaught",
	description = "Report the app root error boundary catching a render error, tagged with whether an auto-restart was scheduled",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 27 })
}
local config2 = {
	eventName = "LuaAppStartupFatalError",
	description = "Fatal Lua error before the React root first committed, reported on the next launch",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 10, 13 })
}
local config3 = {
	eventName = "luaAppRootUnmountQuitTiming",
	throttlingPercentage = 10000,
	description = "Reported on the launch after a UniversalApp root unmount or a crash caught by the root error boundary: how long the process stayed alive, when it was first hidden, and whether an auto-restart was scheduled",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 10, 28 })
}

return table.freeze({
	sendLuaAppErrorRecovery_PageBoundaryCaught = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	sendLuaAppRootErrorBoundaryCaught = function(CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { customFields = CustomFields }, 1)
	end,
	sendLuaAppStartupFatalError = function(CustomFields)
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, { customFields = CustomFields }, 1)
	end,
	sendLuaAppRootUnmountQuitTiming = function(CustomFields)
		-- upvalues: Parent (copy), config3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config3, { customFields = CustomFields })
	end,
	eventNames = table.freeze({
		LuaAppErrorRecovery_PageBoundaryCaught = "LuaAppErrorRecovery_PageBoundaryCaught",
		LuaAppRootErrorBoundaryCaught = "LuaAppRootErrorBoundaryCaught",
		LuaAppStartupFatalError = "LuaAppStartupFatalError",
		luaAppRootUnmountQuitTiming = "luaAppRootUnmountQuitTiming"
	})
})