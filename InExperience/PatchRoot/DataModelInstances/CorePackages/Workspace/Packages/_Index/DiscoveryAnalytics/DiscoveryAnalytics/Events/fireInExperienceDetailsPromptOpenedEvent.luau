-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppIedpSendPoints = require(Parent.SharedFlags).FFlagLuaAppIedpSendPoints
local StrictInterfaceResult = TModule.strictInterface({ targetUniverseId = TModule.string })
local Data = {
	eventName = "inExperienceDetailsPromptOpened",
	description = "Fires when the in-experience details prompt is opened",
	backends = if FFlagLuaAppIedpSendPoints then { "EventIngest", "Points" } else { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("InExperienceDetailsPromptOpenedHundredthsPercent", 0),
	lastUpdated = if FFlagLuaAppIedpSendPoints then { 25, 11, 19 } else { 25, 11, 11 }
}

return function(CustomFields)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), TelemetryService (copy), Data (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("InExperienceDetailsPromptOpenedInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent(Data, {
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddUniverseId,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = CustomFields
	})
end