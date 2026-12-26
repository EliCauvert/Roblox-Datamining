-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagPlatformLeaderboardRccEnabled = require(script.Parent.SharedFlags).FFlagPlatformLeaderboardRccEnabled

return {
	["jest.config"] = script["jest.config"],
	PlatformLeaderboardTypes = require(script.PlatformLeaderboardTypes),
	PlatformLeaderboardFetcher = if FFlagPlatformLeaderboardRccEnabled then require(script.PlatformLeaderboardFetcher) else nil,
	PlatformLeaderboardConfigService = if FFlagPlatformLeaderboardRccEnabled then require(script.PlatformLeaderboardConfigService) else nil,
	PlatformLeaderboardCache = if FFlagPlatformLeaderboardRccEnabled then require(script.PlatformLeaderboardCache) else nil,
	PlatformLeaderboardController = if FFlagPlatformLeaderboardRccEnabled then require(script.PlatformLeaderboardController) else nil
}