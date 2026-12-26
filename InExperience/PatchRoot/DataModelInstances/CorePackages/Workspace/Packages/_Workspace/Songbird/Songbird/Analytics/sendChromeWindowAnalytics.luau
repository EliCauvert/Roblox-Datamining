-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CryoModule = require(Songbird.Parent.Cryo)
local LoggingProtocolModule = require(Songbird.Parent.LoggingProtocol)
local _ = require(Songbird.types)
local GetFIntSongbirdTelemetryThrottleModule = require(Songbird.Flags.getFIntSongbirdTelemetryThrottle)
local Default = LoggingProtocolModule.default
local Data = {
	eventName = "NowPlayingChromeWindowAnalytics",
	description = " Now Playing Chrome Window UI related analytics ",
	links = "https://roblox.atlassian.net/wiki/x/I4Fcqw",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = GetFIntSongbirdTelemetryThrottleModule(),
	lastUpdated = { 24, 12, 10 }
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