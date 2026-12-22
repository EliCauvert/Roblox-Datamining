local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local Tbl = {
	eventName = "OneByTwoTileVideoLoaded",
	description = "Fired when OneByTwoTile VideoDisplay LoadAsync succeeds.",
	backends = table.freeze({ "EventIngest", "Points" }),
	lastUpdated = table.freeze({ 26, 8, 26 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})

return table.freeze({
	oneByTwoTileVideoLoadedConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppOneByTwoTileVideoLoadedTelemetryThrottleHundredthsPercent
		
		return Copy
	end,
	sendOneByTwoTileVideoLoaded = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppOneByTwoTileVideoLoadedTelemetryThrottleHundredthsPercent
		LogEventFunction(Copy, { standardizedFields = Frozen, customFields = CustomFields })
	end,
	eventNames = table.freeze({ OneByTwoTileVideoLoaded = "OneByTwoTileVideoLoaded" })
})