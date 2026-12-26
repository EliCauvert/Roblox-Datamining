-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local GameFavoriteThrottleHundrethsPercent = game:DefineFastInt("GameFavoriteThrottleHundrethsPercent", 10000)
local StrictInterfaceResult = TModule.strictInterface({
	placeId = TModule.string,
	state = TModule.union(TModule.literal("on"), TModule.literal("off")),
	ctx = TModule.string,
	uid = TModule.string,
	targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then TModule.optional(TModule.string) else nil
})

return function(CustomFields, EventContext)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), GameFavoriteThrottleHundrethsPercent (copy), TelemetryService (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("GameFavoriteInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent({
		eventName = "favorite",
		description = "User has favorited/unfavorited a game",
		backends = { "EventIngest" },
		throttlingPercentage = GameFavoriteThrottleHundrethsPercent,
		lastUpdated = { 25, 11, 11 }
	}, {
		eventContext = EventContext,
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end