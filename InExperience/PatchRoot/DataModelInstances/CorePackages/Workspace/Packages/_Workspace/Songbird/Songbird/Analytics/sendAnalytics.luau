-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CryoModule = require(Songbird.Parent.Cryo)
local LoggingProtocolModule = require(Songbird.Parent.LoggingProtocol)
local _ = require(Songbird.types)
local GetFIntSongbirdTelemetryThrottleModule = require(Songbird.Flags.getFIntSongbirdTelemetryThrottle)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "NowPlayingPeekAnalytics",
	description = " Peek UI related analytics ",
	links = "https://roblox.atlassian.net/l/cp/VLpzDBz5",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GetFIntSongbirdTelemetryThrottleModule(),
	lastUpdated = { 24, 30, 9 }
}

return function(p1)
	-- upvalues: RbxAnalyticsService (copy), CryoModule (copy), Default (copy), Data (copy)
	Default:logRobloxTelemetryEvent(Data, nil, (CryoModule.Dictionary.join(p1, {
		placeid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId(),
		universeid = tostring(game.GameId)
	})))
	
	return nil
end