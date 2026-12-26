-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.buildSocialProofTextEventParams)
local Data = {
	eventName = "edpSocialProofTextClicked",
	description = "The user tapped the EDP social proof text to open the full list of friends who played",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("EdpSocialProofTextClickedHundredthsPercent", 10000),
	lastUpdated = { 26, 11, 4 }
}

return function(CustomFields)
	-- upvalues: TelemetryService (copy), Data (copy)
	TelemetryService:LogEvent(Data, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = CustomFields
	})
end