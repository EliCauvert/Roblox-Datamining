-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local StrictInterfaceResult = TModule.strictInterface({
	placeId = TModule.string,
	uid = TModule.string,
	ctx = TModule.string
})
local Data = {
	eventName = "createPrivateGame",
	description = "User opened create private server flow from experience details overflow",
	backends = { "EventIngest" },
	throttlingPercentage = game:DefineFastInt("GameCreatePrivateGameThrottleHundrethsPercent", 10000),
	lastUpdated = { 26, 4, 29 }
}
local StandardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo }

return function(CustomFields, EventContext)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), TelemetryService (copy), Data (copy), StandardizedFields (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("GameCreatePrivateGameInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent(Data, {
		eventContext = EventContext,
		standardizedFields = StandardizedFields,
		customFields = CustomFields
	})
end