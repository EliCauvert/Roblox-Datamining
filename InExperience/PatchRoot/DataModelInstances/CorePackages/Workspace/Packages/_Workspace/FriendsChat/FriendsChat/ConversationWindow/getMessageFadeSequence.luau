-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, p2: number, Value: number): NumberSequence
	if p2 <= 0 then
		return NumberSequence.new(0)
	end
	local ClampedValue = math.clamp(Value, 0, 1)
	local ClampedValue1 = math.clamp(p1 / p2, 0, 1)
	
	if ClampedValue == 0 or ClampedValue1 == 0 then
		return NumberSequence.new(0)
	elseif ClampedValue1 == 1 then
		return NumberSequence.new(ClampedValue)
	elseif ClampedValue1 <= 0.001 then
		return NumberSequence.new({
			NumberSequenceKeypoint.new(0, ClampedValue),
			NumberSequenceKeypoint.new(ClampedValue1, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
	else
		return NumberSequence.new({
			NumberSequenceKeypoint.new(0, ClampedValue),
			NumberSequenceKeypoint.new(ClampedValue1 - 0.001, ClampedValue),
			NumberSequenceKeypoint.new(ClampedValue1, 0),
			NumberSequenceKeypoint.new(1, 0)
		})
	end
end