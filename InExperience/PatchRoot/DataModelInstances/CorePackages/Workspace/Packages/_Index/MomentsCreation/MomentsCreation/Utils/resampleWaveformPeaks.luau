-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, p2, MinValue: number, MaxValue: number)
	local ClampedValues = {}
	local CountP0 = #p1
	
	for i = 1, p2 do
		local ClampedValue: number = MinValue
		
		if CountP0 > 0 then
			local NewFlooredI = math.floor((i - 1) / p2 * CountP0) + 1
			local Value = 0
			
			for i1 = NewFlooredI, math.max(NewFlooredI, (math.floor(i / p2 * CountP0))) do
				Value = math.max(Value, p1[i1])
			end
			ClampedValue = math.clamp(Value, MinValue, MaxValue)
		end
		table.insert(ClampedValues, ClampedValue)
	end
	return ClampedValues
end