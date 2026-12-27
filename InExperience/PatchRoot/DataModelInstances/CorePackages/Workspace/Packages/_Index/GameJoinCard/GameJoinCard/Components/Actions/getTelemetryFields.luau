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