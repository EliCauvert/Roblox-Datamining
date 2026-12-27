local TelemetryService = game:GetService("TelemetryService")
local config = {
	eventName = "FriendRequestToastActionCounter",
	description = "\t\tCounts in-experience friend request toast Accept and Decline taps for senders outside the server.\n\t\tCustom field \"action\" is \"accept\" or \"decline\"; \"result\" is \"success\" or \"failure\".\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 30 }
}

return function(Action, Result)
	-- upvalues: TelemetryService (copy), config (copy)
	TelemetryService:LogCounter(config, { customFields = { action = Action, result = Result } }, 1)
end