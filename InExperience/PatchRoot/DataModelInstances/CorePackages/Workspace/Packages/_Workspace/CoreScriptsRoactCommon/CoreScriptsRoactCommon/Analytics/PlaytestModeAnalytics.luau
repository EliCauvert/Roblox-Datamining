-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local LoggingProtocolModule = require(script:FindFirstAncestor("CoreScriptsRoactCommon").Parent.LoggingProtocol)
local TelemetryServicePlaySessionInfoEnabledEngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local Data = {
	eventName = "playtest_mode_enabled",
	description = "Fires once when playtest mode becomes enabled for the local player",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = game:DefineFastInt("PlaytestModeEnabledEventThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 7, 23 }
}

local function _logEventWithStandardizedFields(Config, p1)
	-- upvalues: TelemetryServicePlaySessionInfoEnabledEngineFeature (copy), RbxAnalyticsService (copy), TelemetryService (copy)
	local StandardizedFields = {
		Enum.TelemetryStandardizedField.AddPlaceId,
		Enum.TelemetryStandardizedField.AddUniverseId,
		Enum.TelemetryStandardizedField.AddSessionInfo
	}
	local p2 = p1 or {}
	
	if TelemetryServicePlaySessionInfoEnabledEngineFeature then
		table.insert(StandardizedFields, Enum.TelemetryStandardizedField.AddPlaySessionId)
	else
		p2.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	TelemetryService:LogEvent(Config, {
		standardizedFields = StandardizedFields,
		customFields = p2
	})
end

return {
	logPlaytestModeEnabled = function(Reason)
		-- upvalues: _logEventWithStandardizedFields (copy), Data (copy)
		_logEventWithStandardizedFields(Data, { reason = Reason })
	end
}