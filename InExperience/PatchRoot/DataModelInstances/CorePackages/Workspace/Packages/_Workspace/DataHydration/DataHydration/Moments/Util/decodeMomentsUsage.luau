-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Moments.MomentsStoreTypes)

local function toNumber(LimitSeconds, Largest) --[[ Line: 16 | Recovered 3 calls inlined by the compiler ]]
	return if type(LimitSeconds) == "number" then LimitSeconds else Largest
end

return function(p1)
	-- upvalues: toNumber (copy)
	local T = if type(p1) == "table" then p1 else {}
	local LimitSeconds = T.limitSeconds
	local Number = toNumber(LimitSeconds, -1)
	local UsedSeconds = T.usedSeconds
	local Number1 = toNumber(UsedSeconds, 0)
	local RemainingSeconds = nil
	
	if Number < 0 then
		RemainingSeconds = -1
	else
		local RemainingSeconds1 = T.remainingSeconds
		local Largest = math.max(0, Number - Number1)
		RemainingSeconds = toNumber(RemainingSeconds1, Largest)
	end
	return {
		limitSeconds = Number,
		usedSeconds = Number1,
		remainingSeconds = RemainingSeconds,
		resetsAt = if type(T.resetsAt) == "string" then T.resetsAt else nil
	}
end