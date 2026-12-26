-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local _ = require(script.Parent.types)

local function easeOutBounce(A: number): number --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	return if A < 0.36363636363636365 then A * 7.5625 * A elseif A < 0.7272727272727273 then (A - 0.5454545454545454) * 7.5625 * (A - 0.5454545454545454) + 0.75 elseif A < 0.9090909090909091 then (A - 0.8181818181818182) * 7.5625 * (A - 0.8181818181818182) + 0.9375 else (A - 0.9545454545454546) * 7.5625 * (A - 0.9545454545454546) + 0.984375
end

local function evaluateBezier(A: number, Scale, Scale1): number --[[ Line: 86 | Recovered 3 calls inlined by the compiler ]]
	local B = 1 - A
	local C = A * A
	
	return B * B * 3 * A * Scale + B * 3 * C * Scale1 + A * C
end

local function cubicBezier(p1: number, p2): number
	-- upvalues: evaluateBezier (copy)
	assert(typeof(p2) == "table", "Expected values to be a table")
	assert(#p2 == 4, "Expected values to have 4 elements")
	local Unpacked, Unpacked2, Unpacked3, Unpacked4 = table.unpack(p2)
	assert(Unpacked >= 0 and Unpacked <= 1, "x1 must be between 0 and 1")
	assert(Unpacked3 >= 0 and Unpacked3 <= 1, "x2 must be between 0 and 1")
	
	if p1 <= 0 then
		return 0
	end
	if p1 >= 1 then
		return 1
	end
	local A = 0
	local B = 1
	local Count = 0
	local C = nil
	
	for _ = 1, 10 do
		Count += 1
		C = (A + B) / 2
		local EvaluateBezierResult: number = evaluateBezier(C, Unpacked, Unpacked3)
		
		if math.abs(EvaluateBezierResult - p1) < 0.0001 then
			return evaluateBezier(C, Unpacked2, Unpacked4)
		end
		if EvaluateBezierResult < p1 then
			A = C
		else
			B = C
		end
	end
	local D = (A + B) / 2
	
	return evaluateBezier(D, Unpacked2, Unpacked4)
end

local Methods = {
	[Enum.EasingStyle.Linear] = function(p3, _)
		return p3
	end,
	[Enum.EasingStyle.Quad] = function(Scale, _)
		return Scale * Scale
	end,
	[Enum.EasingStyle.Cubic] = function(Scale, _)
		return Scale * Scale * Scale
	end,
	[Enum.EasingStyle.Quart] = function(Scale, _)
		return Scale * Scale * Scale * Scale
	end,
	[Enum.EasingStyle.Quint] = function(Scale, _)
		return Scale * Scale * Scale * Scale * Scale
	end,
	[Enum.EasingStyle.Exponential] = function(A: number, _): number
		return if A == 0 then 0 else math.pow(2, (A - 1) * 10)
	end,
	[Enum.EasingStyle.Sine] = function(Scale: number, _): number
		return 1 - math.cos(Scale * math.pi / 2)
	end,
	[Enum.EasingStyle.Back] = function(Scale: number, _): number
		return Scale * 2.70158 * Scale * Scale - Scale * 1.70158 * Scale
	end,
	[Enum.EasingStyle.Bounce] = function(A: number, _): number
		-- upvalues: easeOutBounce (copy)
		local B = 1 - A
		
		return 1 - easeOutBounce(B)
	end,
	[Enum.EasingStyle.Elastic] = function(A: number, _)
		return if A == 0 then 0 elseif A == 1 then 1 else -math.pow(2, A * 10 - 10) * math.sin((A * 10 - 10.75) * math.pi * 2 / 3)
	end,
	[Enum.EasingStyle.Circular] = function(Scale, _)
		return -(math.sqrt(1 - Scale * Scale) - 1)
	end
}

return function(Goal, p3)
	-- upvalues: Methods (copy), cubicBezier (copy)
	local Duration = if p3 and p3.duration then p3.duration else 1
	local EasingStyle = if p3 and p3.easingStyle then p3.easingStyle else Enum.EasingStyle.Linear
	local Method = if typeof(EasingStyle) == "EnumItem" or typeof(EasingStyle) == "string" then Methods[EasingStyle] else cubicBezier
	
	return {
		step = function(p4, p5)
			-- upvalues: Goal (copy), Duration (copy), Method (copy), EasingStyle (copy)
			local Value = if p4.initialValue == nil then p4.value or 0 else p4.initialValue
			local Elapsed = (p4.elapsed or 0) + p5
			
			if p4.goal and Goal ~= p4.goal then
				Value = p4.value
				Elapsed = 0
			end
			local NewValue = Value + (Goal - Value) * Method(math.min(Elapsed / Duration, 1), EasingStyle)
			local IsDurationBelow: boolean = Duration <= Elapsed or Value == Goal
			
			if IsDurationBelow then
				NewValue = Goal
				Value = Goal
				Elapsed = 0
			end
			return {
				initialValue = Value,
				goal = Goal,
				value = NewValue,
				elapsed = Elapsed,
				complete = IsDurationBelow
			}
		end,
		startingValue = if p3 then p3.startingValue else nil
	}
end