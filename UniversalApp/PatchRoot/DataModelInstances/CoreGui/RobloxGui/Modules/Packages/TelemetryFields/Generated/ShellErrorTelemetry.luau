local Parent = script:FindFirstAncestor("TelemetryFields").Parent
local config = {
	eventName = "LuaAppShell_Error",
	throttlingPercentage = 10000,
	description = "An error an area of the app reported through its package's Errors report, by area (the package) and kind (a bounded list per package).",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}

return table.freeze({
	sendLuaAppShell_Error = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	eventNames = table.freeze({ LuaAppShell_Error = "LuaAppShell_Error" })
})