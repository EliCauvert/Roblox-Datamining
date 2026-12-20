local Parent = script:FindFirstAncestor("AppShell").Parent
local config = {
	eventName = "LuaAppLayout_CoveredRelayout",
	throttlingPercentage = 10000,
	description = "A page covered on the navigation stack (off screen) had its width change without a resize, so the shell or navigation re-laid it out (expect 0).",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config1 = {
	eventName = "LuaAppNavigation_BackTime",
	throttlingPercentage = 10000,
	description = "Milliseconds from a Back that changed the active page to the frame that draws the revealed page.",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config2 = {
	eventName = "LuaAppNavigation_Rejected",
	throttlingPercentage = 10000,
	description = "Navigation refused a call (an unknown route, bad route parameters, a route another call shows, a change the stack cannot apply); reason is the kind of refusal, route the name asked for or unknown.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config3 = {
	eventName = "LuaAppNavigation_UnchangedPageUpdated",
	throttlingPercentage = 10000,
	description = "Navigation updated an entry whose route and parameters did not change, counted once per such entry whatever else the same change altered (expect 0).",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config4 = {
	eventName = "LuaAppPage_Entered",
	throttlingPercentage = 10000,
	description = "A page became the active page (the per-page denominator for rates of the other page counters).",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}
local config5 = {
	eventName = "LuaAppPage_MemoryMB",
	throttlingPercentage = 10000,
	description = "Lua heap (scope luaHeap, gcinfo: includes uncollected garbage, read it as a trend) and total memory (scope total) in MB, sampled when the active page is first drawn and every 30 seconds while it stays the active page.",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 26, 11, 30 })
}

return table.freeze({
	sendLuaAppLayout_CoveredRelayout = function(CustomFields)
		-- upvalues: Parent (copy), config (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { customFields = CustomFields })
	end,
	sendLuaAppNavigation_BackTime = function(p1, CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config1, { customFields = CustomFields }, p1)
	end,
	sendLuaAppNavigation_Rejected = function(CustomFields)
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, { customFields = CustomFields })
	end,
	sendLuaAppNavigation_UnchangedPageUpdated = function(CustomFields)
		-- upvalues: Parent (copy), config3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config3, { customFields = CustomFields })
	end,
	sendLuaAppPage_Entered = function(CustomFields)
		-- upvalues: Parent (copy), config4 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config4, { customFields = CustomFields })
	end,
	sendLuaAppPage_MemoryMB = function(p1, CustomFields)
		-- upvalues: Parent (copy), config5 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config5, { customFields = CustomFields }, p1)
	end,
	eventNames = table.freeze({
		LuaAppLayout_CoveredRelayout = "LuaAppLayout_CoveredRelayout",
		LuaAppNavigation_BackTime = "LuaAppNavigation_BackTime",
		LuaAppNavigation_Rejected = "LuaAppNavigation_Rejected",
		LuaAppNavigation_UnchangedPageUpdated = "LuaAppNavigation_UnchangedPageUpdated",
		LuaAppPage_Entered = "LuaAppPage_Entered",
		LuaAppPage_MemoryMB = "LuaAppPage_MemoryMB"
	})
})