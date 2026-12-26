-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FIntFreeTrialTopBarChipSwipeThresholdModule = require(script:FindFirstAncestor("InExperienceShop").Flags.FIntFreeTrialTopBarChipSwipeThreshold)

return function(Value: number, Value1: number): boolean
	-- upvalues: FIntFreeTrialTopBarChipSwipeThresholdModule (copy)
	return FIntFreeTrialTopBarChipSwipeThresholdModule <= math.abs(Value) and math.abs(Value1) < math.abs(Value)
end