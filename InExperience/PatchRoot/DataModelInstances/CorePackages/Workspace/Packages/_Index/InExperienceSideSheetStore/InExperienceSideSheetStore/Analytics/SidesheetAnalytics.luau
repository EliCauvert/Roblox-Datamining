local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local config = {
	eventName = "sidesheet_closed",
	description = "Fires when the sidesheet is closed",
	backends = {
		require(script:FindFirstAncestor("InExperienceSideSheetStore").Parent.LoggingProtocol).TelemetryBackends.EventIngest
	},
	throttlingPercentage = game:DefineFastInt("SidesheetClosedEventThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 4, 8 }
}

function _logEventWithStandardizedFields(Config, p1)
	-- upvalues: TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy)
	local StandardizedFields = {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddSessionInfo,
		Enum.TelemetryStandardizedField.AddOsInfo,
		Enum.TelemetryStandardizedField.AddMemoryInfo
	}
	local P1 = p1 or {}
	
	if TelemetryServicePlaySessionInfoEnabledEngineFeature then
		table.insert(StandardizedFields, Enum.TelemetryStandardizedField.AddPlaySessionId)
	else
		P1.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	TelemetryService:LogEvent(Config, {
		standardizedFields = StandardizedFields,
		customFields = P1
	})
end

function logSidesheetClosed(Source)
	-- upvalues: config (copy)
	_logEventWithStandardizedFields(config, { source = Source })
end

return { logSidesheetClosed = logSidesheetClosed }