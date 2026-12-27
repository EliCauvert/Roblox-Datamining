local FFlagSnapScrollInputImprovementsModule = require(script:FindFirstAncestor("SnapScroll").Flags.FFlagSnapScrollInputImprovements)
local SnapMathModule = {
	DEFAULT_RELEASE_CONFIG = table.freeze({ flickVelocity = 400, distanceFraction = 0.25 }),
	clampIndex = function(Value: number, MaxValue: number): number
		return if MaxValue < 1 then 1 else math.clamp(math.round(Value), 1, MaxValue)
	end,
	offsetForIndex = function(p1: number, p2)
		return (p1 - 1) * p2
	end
}

function SnapMathModule.resolveReleaseIndex(p1, p2, Value1: number, p3: number, p4: number, p5, p6: number, Enabled)
	-- upvalues: SnapMathModule (copy), FFlagSnapScrollInputImprovementsModule (copy)
	if p3 <= 0 or p4 < 1 then
		return 1
	end
	local P6 = p5 or SnapMathModule.DEFAULT_RELEASE_CONFIG
	local Value = p1 / p3
	local Rounded = math.round(Value)
	
	if math.abs(p1 - Rounded * p3) < 0.5 then
		Value = Rounded
	end
	local v1 = 0
	
	if P6.flickVelocity <= math.abs(Value1) then
		v1 = if Value1 > 0 then 1 else -1
	else
		local Value2 = p2 - p1
		
		if p3 * P6.distanceFraction <= math.abs(Value2) then
			v1 = if Value2 > 0 then 1 else -1
		end
	end
	local NewFloored: number = if v1 > 0 then math.floor(Value) + 2 elseif v1 < 0 then math.ceil(Value) else Rounded + 1
	
	if FFlagSnapScrollInputImprovementsModule and p6 and v1 ~= 0 then
		local ScaledValue = (p6 - 1 - Value) * v1
		
		if ScaledValue > 0 and (Enabled == true or ScaledValue <= 1) then
			NewFloored = p6 + v1
		end
	end
	return SnapMathModule.clampIndex(NewFloored, p4)
end

function SnapMathModule.stepSpring(p1, p2, p3, p4, p5: number)
	local v1 = 6.283185307179586 * p5
	local v2 = p1 - p3
	local Exponential = math.exp(-v1 * p4)
	local v3 = p2 + v1 * v2
	
	return p3 + (v2 + v3 * p4) * Exponential, (p2 - v3 * v1 * p4) * Exponential
end

function SnapMathModule.isSettled(p1, Value: number, p2): boolean
	return math.abs(p1 - p2) < 0.5 and math.abs(Value) < 1
end

return SnapMathModule