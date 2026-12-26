-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local GameVoteThrottleHundrethsPercent = game:DefineFastInt("GameVoteThrottleHundrethsPercent", 0)
local StrictInterfaceResult = TModule.strictInterface({
	placeId = TModule.string,
	vote = TModule.union(TModule.literal("UpVoted"), TModule.literal("DownVoted"), TModule.literal("NotVoted")),
	prevVote = TModule.union(TModule.literal("UpVoted"), TModule.literal("DownVoted"), TModule.literal("NotVoted")),
	uid = TModule.string,
	targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then TModule.optional(TModule.string) else nil
})

return function(CustomFields, EventContext)
	-- upvalues: StrictInterfaceResult (copy), DiscoveryEventErrorLogger (copy), GameVoteThrottleHundrethsPercent (copy), TelemetryService (copy)
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("GameVoteInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent({
		eventName = "vote",
		description = "User has voted on a game",
		backends = { "EventIngest" },
		throttlingPercentage = GameVoteThrottleHundrethsPercent,
		lastUpdated = { 25, 11, 11 }
	}, {
		eventContext = EventContext,
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end