-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)
local _ = require(script:FindFirstAncestor("GameJoinCard").Analytics.useGameJoinCardAnalytics)

return function(p1)
	local Telemetry = p1.telemetry
	local UniverseId = Telemetry.universeId
	
	return {
		friendId = p1.userId,
		universeId = if UniverseId == nil or UniverseId == "" then nil else UniverseId,
		absolutePosition = Telemetry.absolutePosition,
		joinGameCardId = Telemetry.joinGameCardId
	}
end