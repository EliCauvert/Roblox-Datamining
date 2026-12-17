local SharedFlagsModule = require(script:FindFirstAncestor("MomentsCreation").Parent.SharedFlags)

return function(Value: number, p1): number
	-- upvalues: SharedFlagsModule (copy)
	return (math.clamp(Value, 0, (math.max(0, p1 - SharedFlagsModule.FIntMomentsTTSStartTimeMinTailSeconds))))
end