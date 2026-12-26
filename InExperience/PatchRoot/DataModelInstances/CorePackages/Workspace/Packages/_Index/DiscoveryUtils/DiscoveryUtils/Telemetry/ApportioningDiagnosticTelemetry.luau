-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local CryoModule = require(script:FindFirstAncestor("DiscoveryUtils").Parent.Cryo)
local Data = {
	eventName = "NxmApportioningDiagnostic",
	description = "Diagnostic events for the NxM apportioning dry-run",
	lastUpdated = { 26, 7, 7 },
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("LuaAppNxMApportioningDiagnosticThrottleHundredthsPercent", 0)
}
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}

return {
	log = function(EventKind, p1)
		-- upvalues: CryoModule (copy), TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = CryoModule.Dictionary.join(p1 or {}, { eventKind = EventKind })
		})
	end
}