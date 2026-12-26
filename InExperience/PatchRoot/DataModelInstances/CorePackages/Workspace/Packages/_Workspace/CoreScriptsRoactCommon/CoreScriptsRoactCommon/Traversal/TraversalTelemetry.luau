-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local TelemetryService = game:GetService("TelemetryService")
local TraversalTelemetryThrottleHundrethsPercent = game:DefineFastInt("TraversalTelemetryThrottleHundrethsPercent", 0)
local HistoryInfo = {
	BackButtonActions = {
		eventName = "coreui_inexp_back_button_actions",
		description = "Event fired every time the User engages with Traversal Back Button",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	HistoryMenuButtonActions = {
		eventName = "coreui_inexp_history_chevron_clicks",
		description = "Event fired every time the User engages with Traversal History Menu Button",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	HistoryMenuItemClick = {
		eventName = "coreui_inexp_history_dropdown_clicks",
		description = "Event fired every time the User engages with Traversal History Menu Items",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	HistoryMenuHistoryClick = {
		eventName = "coreui_inexp_history_landing_entrypoint_clicks",
		description = "Event fired every time the User engages with Traversal History Menu's History Item",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	HistoryPageBackButtonClick = {
		eventName = "coreui_inexp_history_back_clicks",
		description = "Event fired every time the User engages with Traversal History Page's Back Button",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	HistoryPageExperienceTileClick = {
		eventName = "coreui_inexp_history_landing_tiles_clicks",
		description = "Event fired every time the User engages with Traversal History Page Tiles",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	},
	TeleportConfirmationActions = {
		eventName = "coreui_inexp_history_leave_page_actions",
		description = "Event fired every time the User engages with Traversal History Leave Confirmation",
		links = "https://github.rbx.com/Roblox/proto-schemas/pull/8339",
		backends = { "EventIngest" },
		throttlingPercentage = TraversalTelemetryThrottleHundrethsPercent,
		lastUpdated = { 22, 10, 25 }
	}
}
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddPlaceId,
	Enum.TelemetryStandardizedField.AddUniverseId,
	Enum.TelemetryStandardizedField.AddPlaySessionId
}
local Module = {}
Module.__index = Module

function Module.sendBackButtonActionEvent(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.BackButtonActions, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendHistoryMenuButtonActionEvent(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.HistoryMenuButtonActions, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendHistoryMenuItemClick(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.HistoryMenuItemClick, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendHistoryMenuHistoryClick(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.HistoryMenuHistoryClick, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendHistoryPageBackButtonClick(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.HistoryPageBackButtonClick, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendHistoryPageExperienceTileClick(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.HistoryPageExperienceTileClick, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

function Module.sendTeleportConfirmationActions(CustomFields)
	-- upvalues: TelemetryService (copy), HistoryInfo (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(HistoryInfo.TeleportConfirmationActions, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end

return Module