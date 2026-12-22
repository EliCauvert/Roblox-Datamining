local Parent = script:FindFirstAncestor("GameTile").Parent
local GameTileOverflowMenuTelemetryModule = require(script.Parent.Generated.GameTileOverflowMenuTelemetry)
local SendGameTileOverflowMenuActionFunction = GameTileOverflowMenuTelemetryModule.sendGameTileOverflowMenuAction
local GameTileOverflowMenuActionValidators = GameTileOverflowMenuTelemetryModule.gameTileOverflowMenuActionValidators

return table.freeze({
	gameTileOverflowMenuAction = GameTileOverflowMenuTelemetryModule.gameTileOverflowMenuAction,
	sendGameTileOverflowMenuAction = function(p1, p2)
		-- upvalues: Parent (copy), GameTileOverflowMenuActionValidators (copy), SendGameTileOverflowMenuActionFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		
		if not p2 then
			DiscoveryEventErrorAnalyticsModule.reportError("GameTileOverflowMenuActionInvalidInterface", "event is missing context")
		end
		local DefaultResult, DefaultResult2 = GameTileOverflowMenuActionValidators.Default(p1)
		
		if not DefaultResult then
			DiscoveryEventErrorAnalyticsModule.reportError("GameTileOverflowMenuActionInvalidInterface", DefaultResult2)
		end
		SendGameTileOverflowMenuActionFunction(p2, p1)
	end
})