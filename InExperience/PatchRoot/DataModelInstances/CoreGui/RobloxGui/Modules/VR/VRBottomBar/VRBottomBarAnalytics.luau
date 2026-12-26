-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")

return {
	sendEventToTelemetryV2 = function(p1)
		-- upvalues: TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy)
		local Data = {
			eventName = "coreui_vr_bottom_bar_action",
			description = "Event fired from the client every time VRBottomBar buttons are clicked",
			links = "https://github.rbx.com/Roblox/proto-schemas/pull/5803",
			backends = { "EventIngest" },
			throttlingPercentage = game:DefineFastInt("VRBottomBarActionEventThrottleHunderedthsPercent", 0),
			lastUpdated = { 2025, 5, 12 }
		}
		local StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		local CustomFields = {
			integration_id = p1.integrationId,
			is_toggle_on = tostring(p1.isToggleOn),
			source = p1.source
		}
		
		if TelemetryServicePlaySessionInfoEnabledEngineFeature then
			table.insert(StandardizedFields, Enum.TelemetryStandardizedField.AddPlaySessionId)
		else
			CustomFields.playsessionid = RbxAnalyticsService:GetPlaySessionId()
		end
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = CustomFields
		})
	end
}