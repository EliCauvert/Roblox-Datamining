-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.buildSocialProofTextEventParams)
local Data = {
	eventName = "edpSocialProofTextImpression",
	description = "The EDP social proof text (friends who played, with an avatar stack) was shown",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("EdpSocialProofTextImpressionHundredthsPercent", 10000),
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