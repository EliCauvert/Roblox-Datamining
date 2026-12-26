-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Data = {
	eventName = "coachmarkImpression",
	description = "Sent when a coachmark is shown",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("CoachmarkImpressionThrottleHundredthsPercent", 10000),
	lastUpdated = { 26, 6, 16 }
}
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}

return function(CollectionServiceAnchorTag, HasMedia)
	-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
	TelemetryService:LogEvent(Data, {
		standardizedFields = StandardizedFields,
		customFields = {
			collectionServiceAnchorTag = CollectionServiceAnchorTag,
			hasMedia = HasMedia
		}
	})
end