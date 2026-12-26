-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")

if require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlatformLeaderboardRccEnabled then
	local PlatformLeaderboardsRccModule = require(CorePackages.Workspace.Packages.PlatformLeaderboardsRcc)
	local v1 = assert(PlatformLeaderboardsRccModule.PlatformLeaderboardFetcher)
	local v2 = assert(PlatformLeaderboardsRccModule.PlatformLeaderboardConfigService)
	assert(PlatformLeaderboardsRccModule.PlatformLeaderboardController).new(v2.new(v1), v1):initialize()
end