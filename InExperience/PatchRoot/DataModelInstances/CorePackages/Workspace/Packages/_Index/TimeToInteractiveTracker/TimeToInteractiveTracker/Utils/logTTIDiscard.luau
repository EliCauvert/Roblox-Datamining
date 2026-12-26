-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local LoggingProtocolModule = require(TimeToInteractiveTracker.Parent.LoggingProtocol)
local Default = LoggingProtocolModule.default
local _ = require(TimeToInteractiveTracker.Stores.types)
local NavigationEventPrefixModule = require(TimeToInteractiveTracker.Utils.navigationEventPrefix)
local Data = {
	eventName = "LuaAppNavTTIDiscarded",
	description = "NavigateTo_ TTI samples dropped instead of sent, labeled by metricName and reason (superseded, backgrounded, joinAttempt, lateFrame). superseded, backgrounded and joinAttempt skip starts that never committed a navigation.",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 11, 10 }
}

return function(Text: string, Reason)
	-- upvalues: NavigationEventPrefixModule (copy), Default (copy), Data (copy)
	if string.sub(Text, 1, #NavigationEventPrefixModule) == NavigationEventPrefixModule then
		Default:logRobloxTelemetryCounter(Data, 1, { metricName = Text, reason = Reason })
	end
end