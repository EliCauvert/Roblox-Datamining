local Parent = script:FindFirstAncestor("AppChrome").Parent
local config = {
	eventName = "AppNav_IsVisibleChanged",
	throttlingPercentage = 10000,
	description = "App Nav isVisible prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 3, 17 })
}
local config1 = {
	eventName = "AppNav_IsVisibleChanged",
	throttlingPercentage = 10000,
	description = "App Nav isVisible prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 26, 3, 17 })
}
local config2 = {
	eventName = "AppNav_PlacementChanged",
	throttlingPercentage = 10000,
	description = "App Nav placement prop changed",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 3, 17 })
}
local config3 = {
	eventName = "AppNav_SwitchTab",
	throttlingPercentage = 10000,
	description = "App Nav switch tab",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 2026, 3, 12 })
}
local config4 = {
	eventName = "AppNav_SwitchTab",
	throttlingPercentage = 10000,
	description = "App Nav switch tab",
	links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
	backends = table.freeze({ "RobloxTelemetryStat" }),
	lastUpdated = table.freeze({ 2026, 3, 12 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})

return table.freeze({
	sendAppNav_IsVisibleChanged = function(CustomFields)
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	sendAppNav_IsVisibleChangedStat = function(p1, CustomFields)
		-- upvalues: Parent (copy), config1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config1, { customFields = CustomFields }, p1)
	end,
	sendAppNav_PlacementChanged = function(CustomFields)
		-- upvalues: Parent (copy), config2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, { customFields = CustomFields })
	end,
	sendAppNav_SwitchTab = function(CustomFields)
		-- upvalues: Parent (copy), config3 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent(config3, {
			standardizedFields = Frozen1,
			customFields = CustomFields
		})
	end,
	sendAppNav_SwitchTabStat = function(p1, CustomFields)
		-- upvalues: Parent (copy), config4 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logStat(config4, { customFields = CustomFields }, p1)
	end,
	eventNames = table.freeze({
		AppNav_IsVisibleChanged = "AppNav_IsVisibleChanged",
		AppNav_PlacementChanged = "AppNav_PlacementChanged",
		AppNav_SwitchTab = "AppNav_SwitchTab"
	})
})