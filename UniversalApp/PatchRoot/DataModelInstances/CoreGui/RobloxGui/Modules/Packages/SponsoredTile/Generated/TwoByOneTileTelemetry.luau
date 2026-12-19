local Parent = script:FindFirstAncestor("SponsoredTile").Parent
local config = {
	eventName = "TwoByOneTileActivated",
	description = "Counter for TwoByOneTileActivated events.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 1, 16 })
}
local config1 = {
	eventName = "TwoByOneTileCtaActivated",
	description = "Counter for TwoByOneTileCtaActivated events.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 2, 23 })
}
local config2 = {
	eventName = "TwoByOneTileGameJoinInitiated",
	description = "Counter for TwoByOneTileGameJoinInitiated events.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 1, 16 })
}
local config3 = {
	eventName = "TwoByOneTileViewGameDetailsActivated",
	description = "Counter for TwoByOneTileViewGameDetailsActivated events.",
	backends = table.freeze({ "RobloxTelemetryCounter" }),
	lastUpdated = table.freeze({ 26, 2, 19 })
}
local Tbl = {
	eventName = "adClickout",
	description = "Fires when the user activates a sponsored ad clickout CTA",
	links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/ads/ads_clickout_event.proto",
	backends = table.freeze({ "EventIngest" }),
	lastUpdated = table.freeze({ 26, 10, 19 })
}
local Frozen = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen1 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen2 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen3 = table.freeze({
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
})
local Frozen4 = table.freeze({
	Enum.TelemetryStandardizedField.AddSessionInfo,
	Enum.TelemetryStandardizedField.AddOsInfo
})

return table.freeze({
	sendTwoByOneTileActivated = function()
		-- upvalues: Parent (copy), config (copy), Frozen (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config, { standardizedFields = Frozen }, 1)
	end,
	sendTwoByOneTileCtaActivated = function()
		-- upvalues: Parent (copy), config1 (copy), Frozen1 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config1, { standardizedFields = Frozen1 }, 1)
	end,
	sendTwoByOneTileGameJoinInitiated = function()
		-- upvalues: Parent (copy), config2 (copy), Frozen2 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config2, { standardizedFields = Frozen2 }, 1)
	end,
	sendTwoByOneTileViewGameDetailsActivated = function()
		-- upvalues: Parent (copy), config3 (copy), Frozen3 (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logCounter(config3, { standardizedFields = Frozen3 }, 1)
	end,
	adClickoutConfig = function()
		-- upvalues: Parent (copy), Tbl (copy)
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppAdClickoutEventThrottlingHundredthsPercent
		
		return Copy
	end,
	sendAdClickout = function(CustomFields)
		-- upvalues: Parent (copy), Tbl (copy), Frozen4 (copy)
		local LogEventFunction: (any, any) -> () = require(Parent.Host.RuntimeHost).getRuntimeHost().analytics.logEvent
		local Copy = table.clone(Tbl)
		Copy.throttlingPercentage = require(Parent.PlatformFlags.hostFlags)().FIntLuaAppAdClickoutEventThrottlingHundredthsPercent
		LogEventFunction(Copy, {
			standardizedFields = Frozen4,
			customFields = CustomFields,
			legacyOverrideTargetForEventIngest = require(Parent.TelemetryFields.getPlatformTarget)()
		})
	end,
	eventNames = table.freeze({
		TwoByOneTileActivated = "TwoByOneTileActivated",
		TwoByOneTileCtaActivated = "TwoByOneTileCtaActivated",
		TwoByOneTileGameJoinInitiated = "TwoByOneTileGameJoinInitiated",
		TwoByOneTileViewGameDetailsActivated = "TwoByOneTileViewGameDetailsActivated",
		adClickout = "adClickout"
	})
})