-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local Data = {
	eventName = "topbar_toggled",
	description = "Event fired every time TopBar is toggled open/close in UI-less mode",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/6270",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("TopBarToggledThrottleHundredthsPercent", 0),
	lastUpdated = { 25, 6, 10 }
}

return function(p1)
	-- upvalues: TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy), Data (copy)
	local StandardizedFields = nil
	local CustomFields = nil
	if TelemetryServicePlaySessionInfoEnabledEngineFeature then
		StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddPlaySessionId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		CustomFields = { is_toggled_on = tostring(p1) }
	else
		StandardizedFields = {
			Enum.TelemetryStandardizedField.AddPlaceId,
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		CustomFields = {
			is_toggled_on = tostring(p1),
			playsessionid = RbxAnalyticsService:GetPlaySessionId()
		}
	end
	TelemetryService:LogEvent(Data, {
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end