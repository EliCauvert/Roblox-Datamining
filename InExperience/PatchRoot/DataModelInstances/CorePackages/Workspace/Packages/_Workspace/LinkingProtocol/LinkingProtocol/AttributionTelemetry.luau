-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.LinkingProtocolTypes)
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Config = {
	eventName = "StartAttributionDecisionPublishedCounter",
	description = "\t\tCounts delayed-AppsFlyer-start decisions published to native. Custom field\n\t\t\"trigger\" is Auth / SessionStart / ConsentChanged (ConsentChanged isolates the\n\t\tlive mid-session sell/share toggle); \"applySharingFilter\" is whether the\n\t\tpartner-postback filter was applied.\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 9, 1 }
}

return {
	logDecisionPublished = function(Trigger, ApplySharingFilter)
		-- upvalues: TelemetryService (copy), Config (copy), StandardizedFields (copy)
		TelemetryService:LogCounter(Config, {
			standardizedFields = StandardizedFields,
			customFields = {
				trigger = Trigger,
				applySharingFilter = ApplySharingFilter
			}
		}, 1)
	end
}