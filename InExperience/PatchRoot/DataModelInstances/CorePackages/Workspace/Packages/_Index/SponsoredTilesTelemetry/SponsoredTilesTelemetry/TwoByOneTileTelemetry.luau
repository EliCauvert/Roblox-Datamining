-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Config = {
	eventName = "TwoByOneTileActivated",
	description = "Counter for TwoByOneTileActivated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 16 }
}
local Config1 = {
	eventName = "TwoByOneTileCtaActivated",
	description = "Counter for TwoByOneTileCtaActivated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 2, 23 }
}
local Config2 = {
	eventName = "TwoByOneTileGameJoinInitiated",
	description = "Counter for TwoByOneTileGameJoinInitiated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 1, 16 }
}
local Config3 = {
	eventName = "TwoByOneTileViewGameDetailsActivated",
	description = "Counter for TwoByOneTileViewGameDetailsActivated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 2, 19 }
}

return {
	logTwoByOneTileActivated = function()
		-- upvalues: TelemetryService (copy), Config (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config, {
			standardizedFields = StandardizedFields,
			customFields = {}
		}, 1)
	end,
	logTwoByOneTileCtaActivated = function()
		-- upvalues: TelemetryService (copy), Config1 (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config1, {
			standardizedFields = StandardizedFields,
			customFields = {}
		}, 1)
	end,
	logTwoByOneTileGameJoinInitiated = function()
		-- upvalues: TelemetryService (copy), Config2 (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config2, {
			standardizedFields = StandardizedFields,
			customFields = {}
		}, 1)
	end,
	logTwoByOneTileViewGameDetailsActivated = function()
		-- upvalues: TelemetryService (copy), Config3 (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config3, {
			standardizedFields = StandardizedFields,
			customFields = {}
		}, 1)
	end
}