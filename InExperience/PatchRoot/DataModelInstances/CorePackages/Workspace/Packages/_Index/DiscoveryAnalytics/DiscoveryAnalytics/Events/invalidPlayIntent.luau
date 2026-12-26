-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppPlayButtonLoadingDurationTelemetry = require(Parent.SharedFlags).FFlagLuaAppPlayButtonLoadingDurationTelemetry
local Data = {
	eventName = "invalidPlayIntent",
	description = "Fires when the user clicks on a Play Button that is in an invalid state to play (i.e. Loading)",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("LuaAppInvalidPlayIntentThrottlingHundredthsPercent", 10000),
	lastUpdated = { 26, 3, 18 }
}
local StrictInterfaceResult = TModule.strictInterface({
	universeId = TModule.string,
	playButtonState = TModule.string,
	playabilityStatus = TModule.optional(TModule.string),
	pageName = if FFlagLuaAppPlayButtonLoadingDurationTelemetry then TModule.optional(TModule.string) else nil
})

return function(EventContext, p1)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), TelemetryService (copy), Data (copy), FFlagLuaAppPlayButtonLoadingDurationTelemetry (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(p1)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("InvalidPlayIntentInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent(Data, {
		eventContext = EventContext,
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = if FFlagLuaAppPlayButtonLoadingDurationTelemetry then p1 else {
			universeId = p1.universeId,
			playButtonState = p1.playButtonState,
			playabilityStatus = p1.playabilityStatus
		}
	})
end