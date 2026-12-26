-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetFIntMomentsTTSStartTimeMinTailSecondsModule = require(script:FindFirstAncestor("MomentsCreation").Flags.GetFIntMomentsTTSStartTimeMinTailSeconds)

return function(Value: number, p1): number
	-- upvalues: GetFIntMomentsTTSStartTimeMinTailSecondsModule (copy)
	return (math.clamp(Value, 0, (math.max(0, p1 - GetFIntMomentsTTSStartTimeMinTailSecondsModule()))))
end