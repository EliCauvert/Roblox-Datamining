local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local MergeTTIEventMetadataModule = require(TimeToInteractiveTracker.Utilities.mergeTTIEventMetadata)
local GetMemoryMbModule = require(TimeToInteractiveTracker.Utilities.getMemoryMb)

return function(p1, EndTime)
	-- upvalues: GetMemoryMbModule (copy), MergeTTIEventMetadataModule (copy)
	local ScaledEndTime = (EndTime - p1.startTime) * 1000
	local MemoryMbModule = GetMemoryMbModule()
	
	return {
		statName = p1.statName,
		deltaMs = ScaledEndTime,
		metaData = MergeTTIEventMetadataModule(p1.metaData, {
			startTime = p1.startTime,
			endTime = EndTime,
			deltaMs = ScaledEndTime
		}),
		samplingRateOverride = p1.samplingRateOverride,
		milestones = p1.milestones,
		playSessionId = p1.playSessionId,
		universeId = p1.universeId,
		totalMemoryMB = MemoryMbModule.totalMemoryMB,
		luaHeapMB = MemoryMbModule.luaHeapMB
	}
end