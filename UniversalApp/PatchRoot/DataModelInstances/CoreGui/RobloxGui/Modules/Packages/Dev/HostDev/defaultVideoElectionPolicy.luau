local DefaultHostFlagsModule = require(script.Parent.defaultHostFlags)

return function(p1, Enabled1, Enabled)
	-- upvalues: DefaultHostFlagsModule (copy)
	local P0 = p1 or DefaultHostFlagsModule()
	
	return table.freeze({
		tileScoring = nil,
		tileVisiblePercent = P0.FIntLuaAppGameTileVideoVisiblePercent,
		pairedTileVisiblePercent = P0.FIntLuaAppOneByTwoTileVideoVisiblePercent,
		isOverlayTakeoverSuppressingReelection = Enabled == true,
		isPairedConcurrentPlaybackEnabled = Enabled1 == true,
		isFeedElection = P0.FFlagLuaAppVideoAutoplayFeedElection2,
		isElectingOnNewCandidate = P0.FFlagLuaAppVideoAutoplayElectOnNewCandidate,
		winnerLineOffsetFromTopBarPx = P0.FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx,
		maxDistanceToWinnerLinePercent = P0.FIntLuaAppVideoAutoplayMaxDistanceToWinnerLinePercent,
		scrollUpdateIntervalMs = P0.FIntLuaAppVideoAutoplayScrollUpdateIntervalMs
	})
end