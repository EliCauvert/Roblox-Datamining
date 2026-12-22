local HostFlagsModule = require(script:FindFirstAncestor("SduiVideoPlayback").Parent.PlatformFlags.hostFlags)

return function(Callback)
	-- upvalues: HostFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	local FIntLuaAppOneByTwoTileVideoVisiblePercent = HostFlagsModuleResult.FIntLuaAppOneByTwoTileVideoVisiblePercent
	
	return table.freeze({
		tileVisiblePercent = HostFlagsModuleResult.FIntLuaAppGameTileVideoVisiblePercent,
		pairedTileVisiblePercent = FIntLuaAppOneByTwoTileVideoVisiblePercent,
		tileScoring = if Callback then Callback(FIntLuaAppOneByTwoTileVideoVisiblePercent) else nil,
		isOverlayTakeoverSuppressingReelection = HostFlagsModuleResult.FFlagMobileGameJoinCardVideo2,
		isPairedConcurrentPlaybackEnabled = HostFlagsModuleResult.FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback,
		isFeedElection = HostFlagsModuleResult.FFlagLuaAppVideoAutoplayFeedElection2,
		isElectingOnNewCandidate = HostFlagsModuleResult.FFlagLuaAppVideoAutoplayElectOnNewCandidate,
		winnerLineOffsetFromTopBarPx = HostFlagsModuleResult.FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx,
		maxDistanceToWinnerLinePercent = HostFlagsModuleResult.FIntLuaAppVideoAutoplayMaxDistanceToWinnerLinePercent,
		scrollUpdateIntervalMs = HostFlagsModuleResult.FIntLuaAppVideoAutoplayScrollUpdateIntervalMs
	})
end