-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TelemetryService = game:GetService("TelemetryService")
local GetPlatformTargetFunction = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.Analytics).getPlatformTarget
local LuaAppSduiGameDwellThrottlingPercentage = game:DefineFastInt("LuaAppSduiGameDwellThrottlingPercentage", 10000)
local Data = {
	gameDwellStart = {
		eventName = "gameDwellStart",
		description = "Starts observed game tile dwell on opted-in SDUI collections",
		backends = { "EventIngest" },
		throttlingPercentage = LuaAppSduiGameDwellThrottlingPercentage,
		lastUpdated = { 26, 11, 3 }
	},
	gameDwellEnd = {
		eventName = "gameDwellEnd",
		description = "Ends observed game tile dwell on opted-in SDUI collections",
		backends = { "EventIngest" },
		throttlingPercentage = LuaAppSduiGameDwellThrottlingPercentage,
		lastUpdated = { 26, 11, 3 }
	}
}

return function(p1, CustomFields, EventContext)
	-- upvalues: TelemetryService (copy), Data (copy), GetPlatformTargetFunction (copy)
	TelemetryService:LogEvent(Data[p1], {
		eventContext = EventContext,
		standardizedFields = {
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		},
		customFields = CustomFields,
		legacyOverrideTargetForEventIngest = GetPlatformTargetFunction()
	})
end