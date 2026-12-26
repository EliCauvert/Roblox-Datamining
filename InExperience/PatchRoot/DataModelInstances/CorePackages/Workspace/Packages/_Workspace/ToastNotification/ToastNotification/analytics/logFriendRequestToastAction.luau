-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Config = {
	eventName = "FriendRequestToastActionCounter",
	description = "\t\tCounts in-experience friend request toast Accept and Decline taps for senders outside the server.\n\t\tCustom field \"action\" is \"accept\" or \"decline\"; \"result\" is \"success\" or \"failure\".\n\t",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 11, 30 }
}

return function(Action, Result)
	-- upvalues: TelemetryService (copy), Config (copy)
	TelemetryService:LogCounter(Config, { customFields = { action = Action, result = Result } }, 1)
end