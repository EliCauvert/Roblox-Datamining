-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local FFlagSnapScrollInputImprovementsModule = require(script:FindFirstAncestor("SnapScroll").Flags.FFlagSnapScrollInputImprovements)
local Module = {
	DEFAULT_RELEASE_CONFIG = table.freeze({ flickVelocity = 400, distanceFraction = 0.25 }),
	clampIndex = function(Value: number, MaxValue: number): number
		return if MaxValue < 1 then 1 else math.clamp(math.round(Value), 1, MaxValue)
	end,
	offsetForIndex = function(A: number, Scale)
		return (A - 1) * Scale
	end
}

function Module.resolveReleaseIndex(p1, p2, Value1: number, p3: number, p4: number, p5, p6: number, Enabled)
	-- upvalues: Module (copy), FFlagSnapScrollInputImprovementsModule (copy)
	if p3 <= 0 or p4 < 1 then
		return 1
	end
	local p7 = p5 or Module.DEFAULT_RELEASE_CONFIG
	local Value = p1 / p3
	local Rounded = math.round(Value)
	
	if math.abs(p1 - Rounded * p3) < 0.5 then
		Value = Rounded
	end
	local A = 0
	
	if p7.flickVelocity <= math.abs(Value1) then
		A = if Value1 > 0 then 1 else -1
	else
		local Value2 = p2 - p1
		
		if p3 * p7.distanceFraction <= math.abs(Value2) then
			A = if Value2 > 0 then 1 else -1
		end
	end
	local NewFloored: number = if A > 0 then math.floor(Value) + 2 elseif A < 0 then math.ceil(Value) else Rounded + 1
	
	if FFlagSnapScrollInputImprovementsModule and p6 and A ~= 0 then
		local ScaledValue = (p6 - 1 - Value) * A
		
		if ScaledValue > 0 and (Enabled == true or ScaledValue <= 1) then
			NewFloored = p6 + A
		end
	end
	return Module.clampIndex(NewFloored, p4)
end

function Module.stepSpring(p1, p2, p3, Scale, Scale1: number)
	local ScaledScale = math.tau * Scale1
	local v1 = p1 - p3
	local Exponential = math.exp(-ScaledScale * Scale)
	local NewScaledScale = p2 + ScaledScale * v1
	
	return p3 + (v1 + NewScaledScale * Scale) * Exponential, (p2 - NewScaledScale * ScaledScale * Scale) * Exponential
end

function Module.isSettled(p1, Value: number, p2): boolean
	return math.abs(p1 - p2) < 0.5 and math.abs(Value) < 1
end

return Module