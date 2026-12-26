-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local PlayerListContextMenuTelemetryThrottleHundredthsPercent = game:DefineFastInt("PlayerListContextMenuTelemetryThrottleHundredthsPercent", 10000)
local _ = require(script.Parent.PlayerListContextMenuTelemetryAction)
local LastUpdated = { 2026, 8, 4 }
local Data = {
	eventName = "coreui_playerlist_context_menu_action",
	description = "Fired when the PlayerList contextual menu is opened, closed, or an action row is activated.",
	backends = { "EventIngest" },
	throttlingPercentage = PlayerListContextMenuTelemetryThrottleHundredthsPercent,
	lastUpdated = LastUpdated
}
local Data1 = {
	eventName = "coreui_playerlist_context_menu_action",
	description = "Counter for PlayerList contextual menu open / close / action activations.",
	backends = { "RobloxTelemetryCounter" },
	throttlingPercentage = PlayerListContextMenuTelemetryThrottleHundredthsPercent,
	lastUpdated = LastUpdated
}

return {
	logAction = function(Action, p1)
		-- upvalues: TelemetryService (ref), Data (copy), Data1 (copy)
		local StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddPlaySessionId
		}
		local CustomFields = { action = Action }
		
		if p1 ~= nil then
			if p1.isSelf ~= nil then
				CustomFields.is_self = tostring(p1.isSelf)
			end
			if p1.friendStatus ~= nil then
				CustomFields.friend_status = p1.friendStatus
			end
		end
		local Data2 = {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		}
		TelemetryService:LogEvent(Data, Data2)
		TelemetryService:LogCounter(Data1, Data2, 1)
	end,
	_setServicesForTesting = function(p1)
		-- upvalues: TelemetryService (ref)
		TelemetryService = p1
	end
}