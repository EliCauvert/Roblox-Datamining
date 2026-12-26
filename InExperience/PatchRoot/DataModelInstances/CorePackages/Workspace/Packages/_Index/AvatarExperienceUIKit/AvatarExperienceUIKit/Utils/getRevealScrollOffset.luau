-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(A: number, B: number, C: number, D: number, E: number, Value: number)
	if D <= 0 then
		return nil
	else
		local ClampedValue = math.clamp(Value, 0, (math.max(0, (D - B) * 0.5)))
		local ClampedValue1 = math.clamp(if A - ClampedValue < C then A - ClampedValue elseif C + D < A + B + ClampedValue then A + B + ClampedValue - D else C, 0, (math.max(0, E - D)))
		
		return if math.abs(ClampedValue1 - C) < 1 then nil else ClampedValue1
	end
end