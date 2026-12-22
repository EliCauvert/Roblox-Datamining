local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local config = {
	eventName = "luaPageLoad",
	throttlingPercentage = 10000,
	description = "A page load, sent on each route change (context AppRouter): the page and the page it came from.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local config1 = {
	eventName = "luaPageUnload",
	throttlingPercentage = 10000,
	description = "A page unload, sent on each route change (context AppRouter) for the page left: the page entered and the seconds on the page.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local config2 = {
	eventName = "pageHeartbeat",
	throttlingPercentage = 10000,
	description = "Fires periodically while a page is presented to the user; the context is heartbeat<N> for the Nth beat, url the page.",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local config3 = {
	eventName = "userInteractions",
	throttlingPercentage = 10000,
	description = "Sent when the page changes after the first (lua-apps context luaPage).",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 11, 7 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})
local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendLuaPageLoad = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, {
			eventContext = EventContext,
			standardizedFields = Frozen,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendLuaPageUnload = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config1, {
			eventContext = EventContext,
			standardizedFields = Frozen1,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendPageHeartbeat = function(EventContext, CustomFields)
		-- upvalues: Parent (copy), config2 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config2, {
			eventContext = EventContext,
			standardizedFields = Frozen2,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	sendUserInteractions = function(EventContext)
		-- upvalues: Parent (copy), config3 (copy), Frozen3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config3, {
			eventContext = EventContext,
			standardizedFields = Frozen3,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		luaPageLoad = "luaPageLoad",
		luaPageUnload = "luaPageUnload",
		pageHeartbeat = "pageHeartbeat",
		userInteractions = "userInteractions"
	})
})